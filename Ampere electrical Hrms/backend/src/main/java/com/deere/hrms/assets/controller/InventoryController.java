package com.deere.hrms.assets.controller;

import com.deere.hrms.assets.dto.AssetDtos.*;
import com.deere.hrms.assets.service.InventoryService;
import com.deere.hrms.common.response.ApiResponse;
import io.swagger.v3.oas.annotations.tags.Tag;
import jakarta.validation.Valid;
import lombok.RequiredArgsConstructor;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.security.access.prepost.PreAuthorize;
import org.springframework.web.bind.annotation.*;

import java.util.List;

@Tag(name = "Inventory", description = "Consumable stock: stock in, issue, return, correction")
@RestController
@RequestMapping("/v1/inventory")
@RequiredArgsConstructor
public class InventoryController {

    private final InventoryService service;

    @PreAuthorize("hasAuthority('ASSET_READ')")
    @GetMapping("/items")
    public ResponseEntity<ApiResponse<List<InventoryItemResponse>>> list(
            @RequestParam(defaultValue = "") String search, @RequestParam(defaultValue = "") String category,
            @RequestParam(defaultValue = "false") boolean lowOnly,
            @RequestParam(defaultValue = "false") boolean includeInactive) {
        return ResponseEntity.ok(ApiResponse.ok(service.list(search, category, lowOnly, includeInactive), "Items"));
    }

    @PreAuthorize("hasAuthority('ASSET_WRITE')")
    @PostMapping("/items")
    public ResponseEntity<ApiResponse<InventoryItemResponse>> create(@Valid @RequestBody InventoryItemRequest req) {
        return ResponseEntity.status(HttpStatus.CREATED).body(ApiResponse.created(service.create(req), "Item added"));
    }

    @PreAuthorize("hasAuthority('ASSET_WRITE')")
    @PutMapping("/items/{id}")
    public ResponseEntity<ApiResponse<InventoryItemResponse>> update(@PathVariable Long id,
            @Valid @RequestBody InventoryItemRequest req) {
        return ResponseEntity.ok(ApiResponse.ok(service.update(id, req), "Item updated"));
    }

    @PreAuthorize("hasAuthority('ASSET_WRITE')")
    @PostMapping("/items/{id}/stock-in")
    public ResponseEntity<ApiResponse<InventoryItemResponse>> stockIn(@PathVariable Long id,
            @Valid @RequestBody StockInRequest req) {
        return ResponseEntity.ok(ApiResponse.ok(service.stockIn(id, req), "Stock added"));
    }

    @PreAuthorize("hasAuthority('ASSET_WRITE')")
    @PostMapping("/items/{id}/issue")
    public ResponseEntity<ApiResponse<InventoryItemResponse>> issue(@PathVariable Long id,
            @Valid @RequestBody IssueRequest req) {
        return ResponseEntity.ok(ApiResponse.ok(service.issue(id, req), "Stock issued"));
    }

    @PreAuthorize("hasAuthority('ASSET_WRITE')")
    @PostMapping("/items/{id}/return")
    public ResponseEntity<ApiResponse<InventoryItemResponse>> returnStock(@PathVariable Long id,
            @Valid @RequestBody IssueRequest req) {
        return ResponseEntity.ok(ApiResponse.ok(service.returnStock(id, req), "Stock returned"));
    }

    @PreAuthorize("hasAuthority('ASSET_WRITE')")
    @PostMapping("/items/{id}/adjust")
    public ResponseEntity<ApiResponse<InventoryItemResponse>> adjust(@PathVariable Long id,
            @Valid @RequestBody AdjustRequest req) {
        return ResponseEntity.ok(ApiResponse.ok(service.adjust(id, req), "Stock corrected"));
    }

    @PreAuthorize("hasAuthority('ASSET_READ')")
    @GetMapping("/items/{id}/history")
    public ResponseEntity<ApiResponse<List<InventoryTransactionResponse>>> history(@PathVariable Long id) {
        return ResponseEntity.ok(ApiResponse.ok(service.history(id), "Stock history"));
    }

    @PreAuthorize("hasAuthority('ASSET_READ')")
    @GetMapping("/employee/{employeeId}/history")
    public ResponseEntity<ApiResponse<List<InventoryTransactionResponse>>> employeeHistory(
            @PathVariable Long employeeId) {
        return ResponseEntity.ok(ApiResponse.ok(service.employeeHistory(employeeId), "Employee stock history"));
    }
}
