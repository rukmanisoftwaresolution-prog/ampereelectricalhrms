package com.deere.hrms.assets.service;

import com.deere.hrms.assets.dto.AssetDtos.*;
import com.deere.hrms.assets.entity.Asset;
import com.deere.hrms.assets.entity.AssetEvent;
import com.deere.hrms.assets.repository.AssetEventRepository;
import com.deere.hrms.assets.repository.AssetRepository;
import com.deere.hrms.assets.repository.InventoryItemRepository;
import com.deere.hrms.common.exception.BusinessException;
import com.deere.hrms.common.exception.DuplicateResourceException;
import com.deere.hrms.common.exception.ResourceNotFoundException;
import com.deere.hrms.common.security.EmployeeContext;
import com.deere.hrms.corehr.entity.Employee;
import com.deere.hrms.corehr.entity.EmployeeStatus;
import com.deere.hrms.corehr.repository.EmployeeRepository;
import com.deere.hrms.corehr.service.LocationService;
import com.deere.hrms.security.entity.User;
import com.deere.hrms.security.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.time.LocalDate;
import java.util.Collection;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.UUID;
import java.util.function.Function;
import java.util.stream.Collectors;

/**
 * Tracked assets (tools, laptops, vehicles...): who has each one, and a permanent history of everything
 * that happened to it.
 */
@Service
@RequiredArgsConstructor
public class AssetService {

    private static final Set<String> NOT_WITH_EMPLOYEE = Set.of(
            Asset.AVAILABLE, Asset.IN_REPAIR, Asset.LOST, Asset.RETIRED);

    private final AssetRepository assetRepository;
    private final AssetEventRepository eventRepository;
    private final InventoryItemRepository inventoryItemRepository;
    private final EmployeeRepository employeeRepository;
    private final EmployeeContext employeeContext;
    private final LocationService locationService;
    private final UserRepository userRepository;

    // ---- Create and edit ----

    @Transactional
    public AssetResponse create(AssetRequest req) {
        validateDetails(req, null);
        boolean autoTag = req.assetTag() == null || req.assetTag().isBlank();
        String tag = autoTag ? "TMP-" + UUID.randomUUID() : req.assetTag().trim().toUpperCase();
        if (!autoTag && assetRepository.existsByAssetTagIgnoreCase(tag)) {
            throw new DuplicateResourceException("Asset tag already exists: " + tag);
        }
        Asset asset = assetRepository.save(Asset.builder()
                .assetTag(tag).category(req.category().trim()).name(req.name().trim())
                .brand(blankToNull(req.brand())).model(blankToNull(req.model()))
                .serialNumber(blankToNull(req.serialNumber()))
                .purchaseDate(req.purchaseDate()).purchaseCost(req.purchaseCost())
                .warrantyUntil(req.warrantyUntil()).locationId(req.locationId())
                .condition(req.condition() == null ? "GOOD" : req.condition())
                .notes(blankToNull(req.notes())).build());
        if (autoTag) {
            String candidate = String.format("AST-%05d", asset.getId());
            // Checked before it is set, so the asset does not find itself; only clashes with typed-in tags.
            asset.setAssetTag(assetRepository.existsByAssetTagIgnoreCase(candidate)
                    ? candidate + "-" + System.nanoTime() % 1000 : candidate);
            asset = assetRepository.save(asset);
        }
        record(asset, AssetEvent.CREATED, null, null, null, "Added to the asset register");
        return toResponse(asset);
    }

    @Transactional
    public AssetResponse update(Long id, AssetRequest req) {
        Asset asset = get(id);
        if (Asset.RETIRED.equals(asset.getStatus())) {
            throw new BusinessException("A retired asset cannot be edited", HttpStatus.CONFLICT);
        }
        validateDetails(req, id);
        asset.setCategory(req.category().trim());
        asset.setName(req.name().trim());
        asset.setBrand(blankToNull(req.brand()));
        asset.setModel(blankToNull(req.model()));
        asset.setSerialNumber(blankToNull(req.serialNumber()));
        asset.setPurchaseDate(req.purchaseDate());
        asset.setPurchaseCost(req.purchaseCost());
        asset.setWarrantyUntil(req.warrantyUntil());
        asset.setLocationId(req.locationId());
        if (req.condition() != null) asset.setCondition(req.condition());
        asset.setNotes(blankToNull(req.notes()));
        return toResponse(assetRepository.save(asset));
    }

    private void validateDetails(AssetRequest req, Long existingId) {
        if (req.purchaseDate() != null && req.warrantyUntil() != null
                && req.warrantyUntil().isBefore(req.purchaseDate())) {
            throw new BusinessException("Warranty cannot end before the purchase date", HttpStatus.BAD_REQUEST);
        }
        if (req.locationId() != null && locationService.locationName(req.locationId()) == null) {
            throw new BusinessException("Unknown location", HttpStatus.BAD_REQUEST);
        }
        String serial = blankToNull(req.serialNumber());
        if (serial != null) {
            boolean taken = existingId == null
                    ? assetRepository.existsBySerialNumberIgnoreCase(serial)
                    : assetRepository.existsBySerialNumberIgnoreCaseAndIdNot(serial, existingId);
            if (taken) {
                throw new DuplicateResourceException("Serial number already exists: " + serial);
            }
        }
    }

    // ---- Assign, return, change status ----

    @Transactional
    public AssetResponse assign(Long id, AssignRequest req) {
        Asset asset = lock(id);
        if (!Asset.AVAILABLE.equals(asset.getStatus())) {
            throw new BusinessException(notAvailableMessage(asset), HttpStatus.CONFLICT);
        }
        if ("DAMAGED".equals(asset.getCondition())) {
            throw new BusinessException("This asset is damaged. Repair it before giving it to someone",
                    HttpStatus.CONFLICT);
        }
        Employee employee = employeeRepository.findById(req.employeeId())
                .orElseThrow(() -> new ResourceNotFoundException("Employee", req.employeeId()));
        if (employee.getStatus() != EmployeeStatus.ACTIVE && employee.getStatus() != EmployeeStatus.ON_LEAVE) {
            throw new BusinessException("Assets can only be given to active employees", HttpStatus.BAD_REQUEST);
        }
        LocalDate today = LocalDate.now();
        if (req.expectedReturnOn() != null && req.expectedReturnOn().isBefore(today)) {
            throw new BusinessException("Expected return date cannot be in the past", HttpStatus.BAD_REQUEST);
        }
        asset.setStatus(Asset.ASSIGNED);
        asset.setAssignedEmployeeId(employee.getId());
        asset.setAssignedOn(today);
        asset.setExpectedReturnOn(req.expectedReturnOn());
        assetRepository.save(asset);
        record(asset, AssetEvent.ASSIGNED, employee.getId(), asset.getCondition(), req.expectedReturnOn(), req.notes());
        return toResponse(asset);
    }

    @Transactional
    public AssetResponse returnAsset(Long id, ReturnRequest req) {
        Asset asset = lock(id);
        if (!Asset.ASSIGNED.equals(asset.getStatus())) {
            throw new BusinessException("This asset is not assigned to anyone", HttpStatus.CONFLICT);
        }
        Long holder = asset.getAssignedEmployeeId();
        boolean damaged = "DAMAGED".equals(req.condition());
        asset.setCondition(req.condition());
        asset.setStatus(damaged ? Asset.IN_REPAIR : Asset.AVAILABLE);
        clearAssignment(asset);
        assetRepository.save(asset);
        record(asset, AssetEvent.RETURNED, holder, req.condition(), null, req.notes());
        if (damaged) {
            record(asset, AssetEvent.SENT_TO_REPAIR, null, req.condition(), null, "Returned damaged");
        }
        return toResponse(asset);
    }

    @Transactional
    public AssetResponse changeStatus(Long id, StatusRequest req) {
        Asset asset = lock(id);
        String from = asset.getStatus();
        String to = req.status();
        boolean allowed = switch (from) {
            case Asset.AVAILABLE -> Set.of(Asset.IN_REPAIR, Asset.LOST, Asset.RETIRED).contains(to);
            case Asset.IN_REPAIR -> Set.of(Asset.AVAILABLE, Asset.LOST, Asset.RETIRED).contains(to);
            case Asset.LOST -> Asset.AVAILABLE.equals(to);
            case Asset.ASSIGNED -> Asset.LOST.equals(to);
            default -> false;
        };
        if (!allowed) {
            String hint = Asset.ASSIGNED.equals(from) ? " Take it back first, or mark it lost." : "";
            throw new BusinessException("A " + label(from) + " asset cannot be changed to " + label(to) + "." + hint,
                    HttpStatus.CONFLICT);
        }
        Long holder = asset.getAssignedEmployeeId();
        String type = switch (to) {
            case Asset.IN_REPAIR -> AssetEvent.SENT_TO_REPAIR;
            case Asset.LOST -> AssetEvent.LOST;
            case Asset.RETIRED -> AssetEvent.RETIRED;
            default -> Asset.LOST.equals(from) ? AssetEvent.FOUND : AssetEvent.REPAIRED;
        };
        if (Asset.IN_REPAIR.equals(from) && Asset.AVAILABLE.equals(to)) {
            asset.setCondition("GOOD");
        }
        asset.setStatus(to);
        clearAssignment(asset);
        assetRepository.save(asset);
        record(asset, type, holder, asset.getCondition(), null, req.notes());
        return toResponse(asset);
    }

    private static void clearAssignment(Asset asset) {
        asset.setAssignedEmployeeId(null);
        asset.setAssignedOn(null);
        asset.setExpectedReturnOn(null);
    }

    private String notAvailableMessage(Asset asset) {
        if (Asset.ASSIGNED.equals(asset.getStatus())) {
            String holder = employeeRepository.findById(asset.getAssignedEmployeeId())
                    .map(e -> e.getFullName() + " (" + e.getEmployeeCode() + ")").orElse("someone");
            return "This asset is already assigned to " + holder + ". Take it back first";
        }
        return "This asset is " + label(asset.getStatus()) + " and cannot be assigned";
    }

    private static String label(String status) {
        return status.toLowerCase().replace('_', ' ');
    }

    // ---- Reading ----

    @Transactional(readOnly = true)
    public List<AssetResponse> list(String search, String status, String category) {
        List<Asset> assets = assetRepository.search(
                search == null ? "" : search.trim(), status == null ? "" : status, category == null ? "" : category);
        return toResponses(assets);
    }

    @Transactional(readOnly = true)
    public AssetResponse find(Long id) {
        return toResponse(get(id));
    }

    @Transactional(readOnly = true)
    public List<AssetResponse> heldBy(Long employeeId) {
        return toResponses(assetRepository.findByAssignedEmployeeIdOrderByAssignedOnDesc(employeeId));
    }

    /** The assets the logged-in user currently has. */
    @Transactional(readOnly = true)
    public List<AssetResponse> mine(String email) {
        return employeeContext.findCurrentEmployee(email).map(e -> heldBy(e.getId())).orElse(List.of());
    }

    @Transactional(readOnly = true)
    public List<EventResponse> history(Long assetId) {
        get(assetId);
        return toEvents(eventRepository.findByAssetIdOrderByIdDesc(assetId));
    }

    /** Everything an employee was given, returned or lost, across all assets. */
    @Transactional(readOnly = true)
    public List<EventResponse> employeeHistory(Long employeeId) {
        return toEvents(eventRepository.findByEmployeeIdAndTypeInOrderByIdDesc(
                employeeId, List.of(AssetEvent.ASSIGNED, AssetEvent.RETURNED, AssetEvent.LOST)));
    }

    @Transactional(readOnly = true)
    public AssetSummary summary() {
        LocalDate today = LocalDate.now();
        return new AssetSummary(
                assetRepository.count(),
                assetRepository.countByStatus(Asset.AVAILABLE),
                assetRepository.countByStatus(Asset.ASSIGNED),
                assetRepository.countByStatus(Asset.IN_REPAIR),
                assetRepository.countByStatus(Asset.LOST),
                assetRepository.countByStatus(Asset.RETIRED),
                assetRepository.countByStatusAndExpectedReturnOnBefore(Asset.ASSIGNED, today),
                assetRepository.countByWarrantyUntilBetweenAndStatusNot(today, today.plusDays(30), Asset.RETIRED),
                inventoryItemRepository.countLowStock());
    }

    // ---- Helpers ----

    private Asset get(Long id) {
        return assetRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("Asset", id));
    }

    private Asset lock(Long id) {
        return assetRepository.findByIdForUpdate(id).orElseThrow(() -> new ResourceNotFoundException("Asset", id));
    }

    private void record(Asset asset, String type, Long employeeId, String condition, LocalDate expectedReturn,
                        String notes) {
        eventRepository.save(AssetEvent.builder()
                .assetId(asset.getId()).type(type).employeeId(employeeId).eventDate(LocalDate.now())
                .condition(condition).expectedReturnOn(expectedReturn).notes(blankToNull(notes)).build());
    }

    private AssetResponse toResponse(Asset asset) {
        return toResponses(List.of(asset)).get(0);
    }

    private List<AssetResponse> toResponses(List<Asset> assets) {
        Map<Long, Employee> employees = employeesById(assets.stream()
                .map(Asset::getAssignedEmployeeId).filter(java.util.Objects::nonNull).toList());
        Map<Long, String> locations = new HashMap<>();
        LocalDate today = LocalDate.now();
        return assets.stream().map(a -> {
            Employee holder = a.getAssignedEmployeeId() == null ? null : employees.get(a.getAssignedEmployeeId());
            String location = a.getLocationId() == null ? null
                    : locations.computeIfAbsent(a.getLocationId(), locationService::locationName);
            return new AssetResponse(a.getId(), a.getAssetTag(), a.getCategory(), a.getName(), a.getBrand(),
                    a.getModel(), a.getSerialNumber(), a.getPurchaseDate(), a.getPurchaseCost(), a.getWarrantyUntil(),
                    a.getWarrantyUntil() != null && a.getWarrantyUntil().isBefore(today), a.getLocationId(), location,
                    a.getCondition(), a.getStatus(), a.getAssignedEmployeeId(),
                    holder == null ? null : holder.getEmployeeCode(), holder == null ? null : holder.getFullName(),
                    a.getAssignedOn(), a.getExpectedReturnOn(),
                    Asset.ASSIGNED.equals(a.getStatus()) && a.getExpectedReturnOn() != null
                            && a.getExpectedReturnOn().isBefore(today),
                    a.getNotes());
        }).toList();
    }

    private List<EventResponse> toEvents(List<AssetEvent> events) {
        Map<Long, Employee> employees = employeesById(events.stream()
                .map(AssetEvent::getEmployeeId).filter(java.util.Objects::nonNull).toList());
        Map<Long, Asset> assets = assetRepository.findAllById(
                events.stream().map(AssetEvent::getAssetId).collect(Collectors.toSet()))
                .stream().collect(Collectors.toMap(Asset::getId, Function.identity()));
        Map<String, String> people = new HashMap<>();
        return events.stream().map(e -> {
            Employee emp = e.getEmployeeId() == null ? null : employees.get(e.getEmployeeId());
            Asset asset = assets.get(e.getAssetId());
            return new EventResponse(e.getId(), e.getAssetId(), asset == null ? null : asset.getAssetTag(),
                    asset == null ? null : asset.getName(), e.getType(), e.getEmployeeId(),
                    emp == null ? null : emp.getEmployeeCode(), emp == null ? null : emp.getFullName(),
                    e.getEventDate(), e.getCondition(), e.getExpectedReturnOn(), e.getNotes(),
                    personName(e.getCreatedBy(), people), e.getCreatedAt());
        }).toList();
    }

    private Map<Long, Employee> employeesById(Collection<Long> ids) {
        if (ids.isEmpty()) return Map.of();
        return employeeRepository.findAllById(Set.copyOf(ids)).stream()
                .collect(Collectors.toMap(Employee::getId, Function.identity()));
    }

    /** The name of the user who recorded something, falling back to the stored login. */
    private String personName(String login, Map<String, String> cache) {
        if (login == null) return null;
        return cache.computeIfAbsent(login, l -> userRepository.findByEmail(l)
                .map(User::getFullName).filter(n -> n != null && !n.isBlank()).orElse(l));
    }

    private static String blankToNull(String value) {
        return value == null || value.isBlank() ? null : value.trim();
    }
}
