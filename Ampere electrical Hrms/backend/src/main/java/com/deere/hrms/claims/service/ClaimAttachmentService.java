package com.deere.hrms.claims.service;

import com.deere.hrms.claims.dto.ClaimDtos.AttachmentResponse;
import com.deere.hrms.claims.entity.ClaimAttachment;
import com.deere.hrms.claims.entity.ExpenseClaim;
import com.deere.hrms.claims.repository.ClaimAttachmentRepository;
import com.deere.hrms.claims.repository.ExpenseClaimRepository;
import com.deere.hrms.common.exception.BusinessException;
import com.deere.hrms.common.exception.ResourceNotFoundException;
import com.deere.hrms.common.security.EmployeeContext;
import com.deere.hrms.corehr.entity.Employee;
import com.deere.hrms.security.entity.User;
import com.deere.hrms.security.entity.UserRole;
import com.deere.hrms.security.repository.UserRepository;
import lombok.RequiredArgsConstructor;
import org.springframework.beans.factory.annotation.Value;
import org.springframework.http.HttpStatus;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;
import org.springframework.web.multipart.MultipartFile;

import java.io.IOException;
import java.io.UncheckedIOException;
import java.nio.file.Files;
import java.nio.file.Path;
import java.nio.file.Paths;
import java.nio.file.StandardOpenOption;
import java.util.List;
import java.util.Set;
import java.util.UUID;

/**
 * Bills and other proof attached to a claim. Only the claimant adds or removes files; the claimant and the
 * approvers (Admin and Super Admin) can open them. The type is decided from the file's content, never from
 * its name, and files are stored under generated names.
 */
@Service
@RequiredArgsConstructor
public class ClaimAttachmentService {

    public static final long MAX_BYTES = 5L * 1024 * 1024;
    public static final int MAX_FILES = 5;

    /** Claims whose bills the claimant can still take away: nothing has been finally approved yet. */
    private static final Set<String> OPEN_STATUSES = Set.of("SUBMITTED", "MANAGER_APPROVED");

    private final ClaimAttachmentRepository attachmentRepository;
    private final ExpenseClaimRepository claimRepository;
    private final EmployeeContext employeeContext;
    private final UserRepository userRepository;

    @Value("${app.uploads.dir:${user.home}/hrms-uploads}")
    private String uploadsDir;

    public record FileContent(String fileName, String contentType, byte[] bytes) {}

    @Transactional
    public AttachmentResponse upload(String email, Long claimId, MultipartFile file) {
        ExpenseClaim claim = claim(claimId);
        requireOwner(email, claim);
        if ("PAID".equals(claim.getStatus()) || "REJECTED".equals(claim.getStatus())) {
            throw new BusinessException("This claim is closed, so no more bills can be added", HttpStatus.CONFLICT);
        }
        if (file == null || file.isEmpty()) {
            throw new BusinessException("Choose a file to upload", HttpStatus.BAD_REQUEST);
        }
        if (file.getSize() > MAX_BYTES) {
            throw new BusinessException("Each file can be at most 5 MB", HttpStatus.BAD_REQUEST);
        }
        if (attachmentRepository.countByClaimId(claimId) >= MAX_FILES) {
            throw new BusinessException("A claim can have at most " + MAX_FILES + " files", HttpStatus.BAD_REQUEST);
        }

        byte[] bytes;
        try {
            bytes = file.getBytes();
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }
        String[] type = detectType(bytes);
        String stored = UUID.randomUUID() + "." + type[1];
        Path target = folder(claimId).resolve(stored);
        try {
            Files.createDirectories(target.getParent());
            Files.write(target, bytes, StandardOpenOption.CREATE_NEW);
        } catch (IOException e) {
            throw new UncheckedIOException(e);
        }

        try {
            ClaimAttachment saved = attachmentRepository.save(ClaimAttachment.builder()
                    .claimId(claimId).fileName(displayName(file.getOriginalFilename(), type[1]))
                    .contentType(type[0]).sizeBytes(bytes.length).storedName(stored).build());
            return toResponse(saved);
        } catch (RuntimeException e) {
            deleteQuietly(target);
            throw e;
        }
    }

    @Transactional(readOnly = true)
    public List<AttachmentResponse> list(String email, Long claimId) {
        requireViewer(email, claim(claimId));
        return attachmentRepository.findByClaimIdOrderByIdAsc(claimId).stream().map(this::toResponse).toList();
    }

    @Transactional(readOnly = true)
    public FileContent open(String email, Long attachmentId) {
        ClaimAttachment attachment = attachment(attachmentId);
        requireViewer(email, claim(attachment.getClaimId()));
        Path path = folder(attachment.getClaimId()).resolve(attachment.getStoredName());
        try {
            return new FileContent(attachment.getFileName(), attachment.getContentType(), Files.readAllBytes(path));
        } catch (IOException e) {
            throw new ResourceNotFoundException("File", attachmentId);
        }
    }

    @Transactional
    public void delete(String email, Long attachmentId) {
        ClaimAttachment attachment = attachment(attachmentId);
        ExpenseClaim claim = claim(attachment.getClaimId());
        requireOwner(email, claim);
        if (!OPEN_STATUSES.contains(claim.getStatus())) {
            throw new BusinessException("Bills cannot be removed once the claim is approved or closed",
                    HttpStatus.CONFLICT);
        }
        attachmentRepository.delete(attachment);
        deleteQuietly(folder(attachment.getClaimId()).resolve(attachment.getStoredName()));
    }

    // ---- Checks ----

    private void requireOwner(String email, ExpenseClaim claim) {
        Long own = employeeContext.findCurrentEmployee(email).map(Employee::getId).orElse(null);
        if (!claim.getEmployeeId().equals(own)) {
            throw new BusinessException("Only the person who raised the claim can change its bills",
                    HttpStatus.FORBIDDEN);
        }
    }

    private void requireViewer(String email, ExpenseClaim claim) {
        User user = userRepository.findByEmail(email)
                .orElseThrow(() -> new BusinessException("Account not found", HttpStatus.UNAUTHORIZED));
        if (user.getRole() != UserRole.EMPLOYEE) return;
        Long own = employeeContext.findCurrentEmployee(email).map(Employee::getId).orElse(null);
        if (!claim.getEmployeeId().equals(own)) {
            throw new BusinessException("You can only open the bills of your own claims", HttpStatus.FORBIDDEN);
        }
    }

    /** {content type, extension} from the first bytes: PDF, JPEG or PNG only. */
    private static String[] detectType(byte[] b) {
        if (b.length >= 5 && b[0] == '%' && b[1] == 'P' && b[2] == 'D' && b[3] == 'F' && b[4] == '-') {
            return new String[]{"application/pdf", "pdf"};
        }
        if (b.length >= 3 && (b[0] & 0xFF) == 0xFF && (b[1] & 0xFF) == 0xD8 && (b[2] & 0xFF) == 0xFF) {
            return new String[]{"image/jpeg", "jpg"};
        }
        if (b.length >= 8 && (b[0] & 0xFF) == 0x89 && b[1] == 'P' && b[2] == 'N' && b[3] == 'G'
                && b[4] == 0x0D && b[5] == 0x0A && b[6] == 0x1A && b[7] == 0x0A) {
            return new String[]{"image/png", "png"};
        }
        throw new BusinessException("Only PDF, JPG or PNG files can be attached", HttpStatus.BAD_REQUEST);
    }

    /** The user's file name, cut down to a plain, safe name for display. */
    private static String displayName(String original, String extension) {
        String name = original == null ? "" : original.replace('\\', '/');
        name = name.substring(name.lastIndexOf('/') + 1).replaceAll("\\p{Cntrl}", "").trim();
        if (name.isEmpty()) name = "bill." + extension;
        return name.length() > 200 ? name.substring(name.length() - 200) : name;
    }

    // ---- Helpers ----

    private Path folder(Long claimId) {
        return Paths.get(uploadsDir, "claims", String.valueOf(claimId)).toAbsolutePath().normalize();
    }

    private static void deleteQuietly(Path path) {
        try {
            Files.deleteIfExists(path);
        } catch (IOException ignored) {
            // A leftover file is harmless; the database row is what counts.
        }
    }

    private ExpenseClaim claim(Long id) {
        return claimRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("ExpenseClaim", id));
    }

    private ClaimAttachment attachment(Long id) {
        return attachmentRepository.findById(id).orElseThrow(() -> new ResourceNotFoundException("Attachment", id));
    }

    private AttachmentResponse toResponse(ClaimAttachment a) {
        return new AttachmentResponse(a.getId(), a.getClaimId(), a.getFileName(), a.getContentType(),
                a.getSizeBytes(), a.getCreatedAt());
    }
}
