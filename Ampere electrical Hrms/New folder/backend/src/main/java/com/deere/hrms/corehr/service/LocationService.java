package com.deere.hrms.corehr.service;

import com.deere.hrms.common.exception.BusinessException;
import com.deere.hrms.common.exception.DuplicateResourceException;
import com.deere.hrms.common.exception.ResourceNotFoundException;
import com.deere.hrms.corehr.dto.LocationRequest;
import com.deere.hrms.corehr.dto.LocationResponse;
import com.deere.hrms.corehr.dto.SubLocationRequest;
import com.deere.hrms.corehr.dto.SubLocationResponse;
import com.deere.hrms.corehr.entity.Employee;
import com.deere.hrms.corehr.entity.Location;
import com.deere.hrms.corehr.entity.SubLocation;
import com.deere.hrms.corehr.repository.LocationRepository;
import com.deere.hrms.corehr.repository.SubLocationRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Map;
import java.util.Objects;
import java.util.stream.Collectors;

@Service
@RequiredArgsConstructor
public class LocationService {

    private final LocationRepository locationRepository;
    private final SubLocationRepository subLocationRepository;

    /** Validated location choice for an employee. */
    public record Selection(Long locationId, Long subLocationId, String locationName) {
        static final Selection NONE = new Selection(null, null, null);
    }

    @Transactional
    public LocationResponse create(LocationRequest request) {
        String name = request.name().trim();
        var existing = locationRepository.findByOrgIdAndNameIgnoreCase(request.orgId(), name);
        if (existing.isPresent()) {
            throw new DuplicateResourceException(existing.get().isActive()
                    ? "Location already exists: " + name
                    : "Location '" + existing.get().getName() + "' already exists but is inactive; reactivate it instead");
        }
        Location location = locationRepository.save(
                Location.builder().orgId(request.orgId()).name(name).active(true).build());
        return toResponse(location, List.of());
    }

    @Transactional
    public SubLocationResponse addSubLocation(Long locationId, SubLocationRequest request) {
        Location location = getLocation(locationId);
        if (!location.isActive()) {
            throw new BusinessException("Cannot add a sub location to an inactive location", HttpStatus.BAD_REQUEST);
        }
        String name = request.name().trim();
        requireCompleteCoordinates(request);
        var existing = subLocationRepository.findByLocationIdAndNameIgnoreCase(locationId, name);
        if (existing.isPresent()) {
            SubLocation sub = existing.get();
            if (sub.isActive()) {
                throw new DuplicateResourceException(
                        "Sub location already exists under " + location.getName() + ": " + name);
            }
            // Re-adding a deactivated sub location brings it back.
            sub.setActive(true);
            sub.setName(name);
            sub.setLatitude(request.latitude());
            sub.setLongitude(request.longitude());
            return toResponse(subLocationRepository.save(sub));
        }
        return toResponse(subLocationRepository.save(SubLocation.builder()
                .locationId(locationId).name(name)
                .latitude(request.latitude()).longitude(request.longitude())
                .active(true).build()));
    }

    @Transactional
    public SubLocationResponse updateSubLocation(Long id, SubLocationRequest request) {
        SubLocation sub = subLocationRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Sub location", id));
        String name = request.name().trim();
        requireCompleteCoordinates(request);
        if (!sub.getName().equalsIgnoreCase(name)
                && subLocationRepository.existsByLocationIdAndNameIgnoreCase(sub.getLocationId(), name)) {
            throw new DuplicateResourceException("Sub location already exists: " + name);
        }
        sub.setName(name);
        sub.setLatitude(request.latitude());
        sub.setLongitude(request.longitude());
        return toResponse(subLocationRepository.save(sub));
    }

    private void requireCompleteCoordinates(SubLocationRequest request) {
        if ((request.latitude() == null) != (request.longitude() == null)) {
            throw new BusinessException("Latitude and longitude must be provided together", HttpStatus.BAD_REQUEST);
        }
    }

    @Transactional(readOnly = true)
    public List<LocationResponse> listByOrg(Long orgId) {
        List<Location> locations = locationRepository.findByOrgIdOrderByNameAsc(orgId);
        if (locations.isEmpty()) {
            return List.of();
        }
        Map<Long, List<SubLocationResponse>> subsByLocation = subLocationRepository
                .findByLocationIdInOrderByNameAsc(locations.stream().map(Location::getId).toList())
                .stream().map(this::toResponse)
                .collect(Collectors.groupingBy(SubLocationResponse::locationId));
        return locations.stream()
                .map(l -> toResponse(l, subsByLocation.getOrDefault(l.getId(), List.of())))
                .toList();
    }

    /** Deactivating a location also deactivates its sub locations. */
    @Transactional
    public void deactivate(Long id) {
        Location location = getLocation(id);
        location.setActive(false);
        locationRepository.save(location);
        List<SubLocation> subs = subLocationRepository.findByLocationIdOrderByNameAsc(id);
        subs.forEach(s -> s.setActive(false));
        subLocationRepository.saveAll(subs);
    }

    /** Reactivating a location also restores its sub locations, mirroring {@link #deactivate}. */
    @Transactional
    public void reactivate(Long id) {
        Location location = getLocation(id);
        location.setActive(true);
        locationRepository.save(location);
        List<SubLocation> subs = subLocationRepository.findByLocationIdOrderByNameAsc(id);
        subs.forEach(s -> s.setActive(true));
        subLocationRepository.saveAll(subs);
    }

    @Transactional
    public void deactivateSubLocation(Long id) {
        SubLocation sub = subLocationRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Sub location", id));
        sub.setActive(false);
        subLocationRepository.save(sub);
    }

    @Transactional(readOnly = true)
    public String locationName(Long id) {
        return id == null ? null : locationRepository.findById(id).map(Location::getName).orElse(null);
    }

    @Transactional(readOnly = true)
    public String subLocationName(Long id) {
        return id == null ? null : subLocationRepository.findById(id).map(SubLocation::getName).orElse(null);
    }

    /**
     * Validates an employee's location choice: the sub location must belong to the location, and both
     * must be active unless they are already the employee's current selection.
     */
    @Transactional(readOnly = true)
    public Selection resolve(Long orgId, Long locationId, Long subLocationId, Employee existing) {
        if (locationId == null) {
            if (subLocationId != null) {
                throw new BusinessException("Select a location before choosing a sub location", HttpStatus.BAD_REQUEST);
            }
            return Selection.NONE;
        }
        Location location = getLocation(locationId);
        if (!Objects.equals(location.getOrgId(), orgId)) {
            throw new BusinessException("Location does not belong to this organization", HttpStatus.BAD_REQUEST);
        }
        if (!location.isActive() && (existing == null || !locationId.equals(existing.getLocationId()))) {
            throw new BusinessException("Location is inactive: " + location.getName(), HttpStatus.BAD_REQUEST);
        }
        if (subLocationId != null) {
            SubLocation sub = subLocationRepository.findById(subLocationId)
                    .orElseThrow(() -> new ResourceNotFoundException("Sub location", subLocationId));
            if (!sub.getLocationId().equals(locationId)) {
                throw new BusinessException(
                        "Sub location '" + sub.getName() + "' does not belong to location '" + location.getName() + "'",
                        HttpStatus.BAD_REQUEST);
            }
            if (!sub.isActive() && (existing == null || !subLocationId.equals(existing.getSubLocationId()))) {
                throw new BusinessException("Sub location is inactive: " + sub.getName(), HttpStatus.BAD_REQUEST);
            }
        }
        return new Selection(locationId, subLocationId, location.getName());
    }

    private Location getLocation(Long id) {
        return locationRepository.findById(id)
                .orElseThrow(() -> new ResourceNotFoundException("Location", id));
    }

    private LocationResponse toResponse(Location l, List<SubLocationResponse> subs) {
        return new LocationResponse(l.getId(), l.getOrgId(), l.getName(), l.isActive(), subs);
    }

    private SubLocationResponse toResponse(SubLocation s) {
        return new SubLocationResponse(s.getId(), s.getLocationId(), s.getName(), s.isActive(),
                s.getLatitude(), s.getLongitude());
    }
}
