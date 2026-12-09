package com.deere.hrms.assets.service;

import com.deere.hrms.assets.dto.AssetDtos.*;
import com.deere.hrms.assets.entity.InventoryItem;
import com.deere.hrms.assets.entity.InventoryTransaction;
import com.deere.hrms.assets.repository.InventoryItemRepository;
import com.deere.hrms.assets.repository.InventoryTransactionRepository;
import com.deere.hrms.common.exception.BusinessException;
import com.deere.hrms.common.exception.DuplicateResourceException;
import com.deere.hrms.common.exception.ResourceNotFoundException;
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

import java.math.BigDecimal;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Set;
import java.util.function.Function;
import java.util.stream.Collectors;

/**
 * Consumable stock counted by quantity. The balance only changes through a recorded movement, so the
 * history always explains the number on hand.
 */
@Service
@RequiredArgsConstructor
public class InventoryService {

    private final InventoryItemRepository itemRepository;
    private final InventoryTransactionRepository transactionRepository;
    private final EmployeeRepository employeeRepository;
    private final LocationService locationService;
    private final UserRepository userRepository;

    // ---- Items ----

    @Transactional
    public InventoryItemResponse create(InventoryItemRequest req) {
        validateLocation(req.locationId());
        boolean autoCode = req.itemCode() == null || req.itemCode().isBlank();
        String code = autoCode ? "TMP-" + java.util.UUID.randomUUID() : req.itemCode().trim().toUpperCase();
        if (!autoCode && itemRepository.existsByItemCodeIgnoreCase(code)) {
            throw new DuplicateResourceException("Item code already exists: " + code);
        }
        InventoryItem item = itemRepository.save(InventoryItem.builder()
                .itemCode(code).name(req.name().trim()).category(blankToNull(req.category()))
                .unit(req.unit().trim()).reorderLevel(req.reorderLevel()).locationId(req.locationId())
                .notes(blankToNull(req.notes())).build());
        if (autoCode) {
            item.setItemCode(String.format("INV-%04d", item.getId()));
            item = itemRepository.save(item);
        }
        return toResponse(item);
    }

    @Transactional
    public InventoryItemResponse update(Long id, InventoryItemRequest req) {
        InventoryItem item = lock(id);
        validateLocation(req.locationId());
        item.setName(req.name().trim());
        item.setCategory(blankToNull(req.category()));
        item.setUnit(req.unit().trim());
        item.setReorderLevel(req.reorderLevel());
        item.setLocationId(req.locationId());
        item.setNotes(blankToNull(req.notes()));
        if (req.active() != null) item.setActive(req.active());
        return toResponse(itemRepository.save(item));
    }

    @Transactional(readOnly = true)
    public List<InventoryItemResponse> list(String search, String category, boolean lowOnly, boolean includeInactive) {
        Map<Long, String> locations = new HashMap<>();
        return itemRepository.search(search == null ? "" : search.trim(), category == null ? "" : category,
                        lowOnly, includeInactive).stream()
                .map(i -> toResponse(i, locations)).toList();
    }

    // ---- Movements ----

    @Transactional
    public InventoryItemResponse stockIn(Long id, StockInRequest req) {
        InventoryItem item = lockActive(id);
        move(item, InventoryTransaction.STOCK_IN, req.quantity(), null, req.reference(), req.notes());
        return toResponse(item);
    }

    @Transactional
    public InventoryItemResponse issue(Long id, IssueRequest req) {
        InventoryItem item = lockActive(id);
        Employee employee = activeEmployee(req.employeeId());
        if (item.getQuantityOnHand().compareTo(req.quantity()) < 0) {
            throw new BusinessException("Only " + item.getQuantityOnHand().stripTrailingZeros().toPlainString()
                    + " " + item.getUnit() + " in stock", HttpStatus.CONFLICT);
        }
        move(item, InventoryTransaction.ISSUE, req.quantity().negate(), employee.getId(), null, req.notes());
        return toResponse(item);
    }

    /** Unused stock coming back from an employee. They cannot return more than they were given. */
    @Transactional
    public InventoryItemResponse returnStock(Long id, IssueRequest req) {
        InventoryItem item = lockActive(id);
        Employee employee = employeeRepository.findById(req.employeeId())
                .orElseThrow(() -> new ResourceNotFoundException("Employee", req.employeeId()));
        BigDecimal held = transactionRepository.netIssued(id, employee.getId());
        if (req.quantity().compareTo(held) > 0) {
            throw new BusinessException(employee.getFullName() + " holds only "
                    + held.stripTrailingZeros().toPlainString() + " " + item.getUnit() + " of this item",
                    HttpStatus.CONFLICT);
        }
        move(item, InventoryTransaction.RETURN, req.quantity(), employee.getId(), null, req.notes());
        return toResponse(item);
    }

    /** Sets the stock to a counted quantity (stock-take); the difference is recorded with the reason. */
    @Transactional
    public InventoryItemResponse adjust(Long id, AdjustRequest req) {
        InventoryItem item = lockActive(id);
        BigDecimal change = req.newQuantity().subtract(item.getQuantityOnHand());
        if (change.signum() == 0) {
            throw new BusinessException("The counted quantity is the same as the stock on record",
                    HttpStatus.BAD_REQUEST);
        }
        move(item, InventoryTransaction.ADJUSTMENT, change, null, null, req.notes());
        return toResponse(item);
    }

    private void move(InventoryItem item, String type, BigDecimal change, Long employeeId, String reference,
                      String notes) {
        BigDecimal balance = item.getQuantityOnHand().add(change);
        item.setQuantityOnHand(balance);
        itemRepository.save(item);
        transactionRepository.save(InventoryTransaction.builder()
                .itemId(item.getId()).type(type).quantityChange(change).balanceAfter(balance)
                .employeeId(employeeId).reference(blankToNull(reference)).notes(blankToNull(notes)).build());
    }

    // ---- History ----

    @Transactional(readOnly = true)
    public List<InventoryTransactionResponse> history(Long itemId) {
        if (!itemRepository.existsById(itemId)) throw new ResourceNotFoundException("InventoryItem", itemId);
        return toTransactions(transactionRepository.findByItemIdOrderByIdDesc(itemId));
    }

    /** What an employee has been issued or has returned, across all items. */
    @Transactional(readOnly = true)
    public List<InventoryTransactionResponse> employeeHistory(Long employeeId) {
        return toTransactions(transactionRepository.findHandovers(employeeId));
    }

    // ---- Helpers ----

    private InventoryItem lock(Long id) {
        return itemRepository.findByIdForUpdate(id)
                .orElseThrow(() -> new ResourceNotFoundException("InventoryItem", id));
    }

    private InventoryItem lockActive(Long id) {
        InventoryItem item = lock(id);
        if (!item.isActive()) {
            throw new BusinessException("This item is inactive. Activate it before recording stock",
                    HttpStatus.CONFLICT);
        }
        return item;
    }

    private Employee activeEmployee(Long employeeId) {
        Employee employee = employeeRepository.findById(employeeId)
                .orElseThrow(() -> new ResourceNotFoundException("Employee", employeeId));
        if (employee.getStatus() != EmployeeStatus.ACTIVE && employee.getStatus() != EmployeeStatus.ON_LEAVE) {
            throw new BusinessException("Stock can only be issued to active employees", HttpStatus.BAD_REQUEST);
        }
        return employee;
    }

    private void validateLocation(Long locationId) {
        if (locationId != null && locationService.locationName(locationId) == null) {
            throw new BusinessException("Unknown location", HttpStatus.BAD_REQUEST);
        }
    }

    private InventoryItemResponse toResponse(InventoryItem item) {
        return toResponse(item, new HashMap<>());
    }

    private InventoryItemResponse toResponse(InventoryItem i, Map<Long, String> locations) {
        String location = i.getLocationId() == null ? null
                : locations.computeIfAbsent(i.getLocationId(), locationService::locationName);
        boolean low = i.isActive() && i.getReorderLevel() != null
                && i.getQuantityOnHand().compareTo(i.getReorderLevel()) <= 0;
        return new InventoryItemResponse(i.getId(), i.getItemCode(), i.getName(), i.getCategory(), i.getUnit(),
                i.getQuantityOnHand(), i.getReorderLevel(), low, i.getLocationId(), location, i.isActive(),
                i.getNotes());
    }

    private List<InventoryTransactionResponse> toTransactions(List<InventoryTransaction> transactions) {
        Map<Long, Employee> employees = employeeRepository.findAllById(transactions.stream()
                        .map(InventoryTransaction::getEmployeeId).filter(java.util.Objects::nonNull)
                        .collect(Collectors.toSet()))
                .stream().collect(Collectors.toMap(Employee::getId, Function.identity()));
        Map<Long, InventoryItem> items = itemRepository.findAllById(transactions.stream()
                        .map(InventoryTransaction::getItemId).collect(Collectors.toSet()))
                .stream().collect(Collectors.toMap(InventoryItem::getId, Function.identity()));
        Map<String, String> people = new HashMap<>();
        return transactions.stream().map(t -> {
            Employee e = t.getEmployeeId() == null ? null : employees.get(t.getEmployeeId());
            InventoryItem item = items.get(t.getItemId());
            return new InventoryTransactionResponse(t.getId(), t.getItemId(),
                    item == null ? null : item.getItemCode(), item == null ? null : item.getName(),
                    item == null ? null : item.getUnit(), t.getType(), t.getQuantityChange(), t.getBalanceAfter(),
                    t.getEmployeeId(), e == null ? null : e.getEmployeeCode(), e == null ? null : e.getFullName(),
                    t.getReference(), t.getNotes(), personName(t.getCreatedBy(), people), t.getCreatedAt());
        }).toList();
    }

    private String personName(String login, Map<String, String> cache) {
        if (login == null) return null;
        return cache.computeIfAbsent(login, l -> userRepository.findByEmail(l)
                .map(User::getFullName).filter(n -> n != null && !n.isBlank()).orElse(l));
    }

    private static String blankToNull(String value) {
        return value == null || value.isBlank() ? null : value.trim();
    }
}
