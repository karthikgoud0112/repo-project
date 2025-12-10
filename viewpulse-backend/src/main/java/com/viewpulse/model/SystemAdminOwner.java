package com.viewpulse.model;

import jakarta.persistence.*;
import java.time.LocalDateTime;

@Entity
@Table(name = "system_admin_owners")
public class SystemAdminOwner {
    
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    private Long id;
    
    @Column(name = "system_admin_id", nullable = false)
    private Long systemAdminId; // CHANGED to Long
    
    @Column(name = "owner_id", nullable = false, unique = true)
    private Long ownerId; // CHANGED to Long
    
    @Column(name = "assigned_at")
    private LocalDateTime assignedAt;
    
    // Constructors
    public SystemAdminOwner() {
        this.assignedAt = LocalDateTime.now();
    }
    
    public SystemAdminOwner(Long systemAdminId, Long ownerId) { // CHANGED to Long
        this.systemAdminId = systemAdminId;
        this.ownerId = ownerId;
        this.assignedAt = LocalDateTime.now();
    }
    
    // Getters and Setters
    public Long getId() {
        return id;
    }
    
    public void setId(Long id) {
        this.id = id;
    }
    
    public Long getSystemAdminId() { // CHANGED to Long
        return systemAdminId;
    }
    
    public void setSystemAdminId(Long systemAdminId) { // CHANGED to Long
        this.systemAdminId = systemAdminId;
    }
    
    public Long getOwnerId() { // CHANGED to Long
        return ownerId;
    }
    
    public void setOwnerId(Long ownerId) { // CHANGED to Long
        this.ownerId = ownerId;
    }
    
    public LocalDateTime getAssignedAt() {
        return assignedAt;
    }
    
    public void setAssignedAt(LocalDateTime assignedAt) {
        this.assignedAt = assignedAt;
    }
}