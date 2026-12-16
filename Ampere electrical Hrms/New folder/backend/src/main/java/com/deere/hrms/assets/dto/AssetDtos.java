package com.deere.hrms.assets.dto;

import jakarta.validation.constraints.DecimalMin;
import jakarta.validation.constraints.Digits;
import jakarta.validation.constraints.NotBlank;
import jakarta.validation.constraints.NotNull;
import jakarta.validation.constraints.Pattern;
import jakarta.validation.constraints.Positive;
import jakarta.validation.constraints.Size;

import java.math.BigDecimal;
import java.time.Instant;
import java.time.LocalDate;

public final class AssetDtos {

    private AssetDtos() {}

    // ---- Assets ----

    public record AssetRequest(
            @Size(max = 50) String assetTag,
            @NotBlank(message = "Category is required") @Size(max = 30) String category,
            @NotBlank(message = "Name is required") @Size(max = 150) String name,
            @Size(max = 100) String brand,
            @Size(max = 100) String model,
            @Size(max = 100) String serialNumber,
            LocalDate purchaseDate,
            @DecimalMin(value = "0", message = "Cost cannot be negative")
            @Digits(integer = 12, fraction = 2, message = "Cost must have at most 12 digits and 2 decimals")
            BigDecimal purchaseCost,
            LocalDate warrantyUntil,
            Long locationId,
            @Pattern(regexp = "NEW|GOOD|FAIR|DAMAGED", message = "Condition must be NEW, GOOD, FAIR or DAMAGED")
            String condition,
            @Size(max = 500) String notes
    ) {}

    public record AssignRequest(
            @NotNull(message = "Choose an employee") Long employeeId,
            LocalDate expectedReturnOn,
            @Size(max = 500) String notes
    ) {}

    public record ReturnRequest(
            @NotBlank(message = "Condition is required")
            @Pattern(regexp = "GOOD|FAIR|DAMAGED", message = "Condition must be GOOD, FAIR or DAMAGED")
            String condition,
            @Size(max = 500) String notes
    ) {}

    /** Moves an unassigned asset between AVAILABLE, IN_REPAIR, LOST and RETIRED. */
    public record StatusRequest(
            @NotBlank(message = "Status is required")
            @Pattern(regexp = "AVAILABLE|IN_REPAIR|LOST|RETIRED", message = "Invalid status")
            String status,
            @Size(max = 500) String notes
    ) {}

    public record AssetResponse(
            Long id,
            String assetTag,
            String category,
            String name,
            String brand,
            String model,
            String serialNumber,
            LocalDate purchaseDate,
            BigDecimal purchaseCost,
            LocalDate warrantyUntil,
            boolean warrantyExpired,
            Long locationId,
            String locationName,
            String condition,
            String status,
            Long assignedEmployeeId,
            String assignedEmployeeCode,
            String assignedEmployeeName,
            LocalDate assignedOn,
            LocalDate expectedReturnOn,
            boolean overdue,
            String notes
    ) {}

    public record EventResponse(
            Long id,
            Long assetId,
            String assetTag,
            String assetName,
            String type,
            Long employeeId,
            String employeeCode,
            String employeeName,
            LocalDate eventDate,
            String condition,
            LocalDate expectedReturnOn,
            String notes,
            String performedBy,
            Instant recordedAt
    ) {}

    public record AssetSummary(
            long total,
            long available,
            long assigned,
            long inRepair,
            long lost,
            long retired,
            long overdue,
            long warrantyExpiringSoon,
            long lowStockItems
    ) {}

    // ---- Inventory ----

    public record InventoryItemRequest(
            @Size(max = 50) String itemCode,
            @NotBlank(message = "Name is required") @Size(max = 150) String name,
            @Size(max = 50) String category,
            @NotBlank(message = "Unit is required") @Size(max = 20) String unit,
            @DecimalMin(value = "0", message = "Reorder level cannot be negative")
            @Digits(integer = 12, fraction = 2, message = "Reorder level must have at most 2 decimals")
            BigDecimal reorderLevel,
            Long locationId,
            Boolean active,
            @Size(max = 500) String notes
    ) {}

    public record StockInRequest(
            @NotNull(message = "Quantity is required") @Positive(message = "Quantity must be more than zero")
            @Digits(integer = 12, fraction = 2, message = "Quantity must have at most 2 decimals")
            BigDecimal quantity,
            @Size(max = 100) String reference,
            @Size(max = 500) String notes
    ) {}

    public record IssueRequest(
            @NotNull(message = "Quantity is required") @Positive(message = "Quantity must be more than zero")
            @Digits(integer = 12, fraction = 2, message = "Quantity must have at most 2 decimals")
            BigDecimal quantity,
            @NotNull(message = "Choose an employee") Long employeeId,
            @Size(max = 500) String notes
    ) {}

    public record AdjustRequest(
            @NotNull(message = "Counted quantity is required")
            @DecimalMin(value = "0", message = "Quantity cannot be negative")
            @Digits(integer = 12, fraction = 2, message = "Quantity must have at most 2 decimals")
            BigDecimal newQuantity,
            @NotBlank(message = "Give a reason for the correction") @Size(max = 500) String notes
    ) {}

    public record InventoryItemResponse(
            Long id,
            String itemCode,
            String name,
            String category,
            String unit,
            BigDecimal quantityOnHand,
            BigDecimal reorderLevel,
            boolean lowStock,
            Long locationId,
            String locationName,
            boolean active,
            String notes
    ) {}

    public record InventoryTransactionResponse(
            Long id,
            Long itemId,
            String itemCode,
            String itemName,
            String unit,
            String type,
            BigDecimal quantityChange,
            BigDecimal balanceAfter,
            Long employeeId,
            String employeeCode,
            String employeeName,
            String reference,
            String notes,
            String performedBy,
            Instant recordedAt
    ) {}
}
