package com.chungcu.model;

import java.io.Serializable;

public class Role implements Serializable {

    private static final long serialVersionUID = 1L;

    private int id;
    private String code;
    private String name;

    public Role() {
    }

    public Role(int id, String code, String name) {
        this.id = id;
        this.code = code;
        this.name = name;
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getCode() {
        return code;
    }

    public void setCode(String code) {
        this.code = code;
    }

    public String getName() {
        return name;
    }

    public void setName(String name) {
        this.name = name;
    }

    public boolean isAdmin() {
        return "ADMIN".equalsIgnoreCase(code);
    }

    public boolean isManagement() {
        return "MANAGEMENT".equalsIgnoreCase(code);
    }

    public boolean isStaff() {
        return "STAFF".equalsIgnoreCase(code);
    }

    public boolean isOwner() {
        return "OWNER".equalsIgnoreCase(code);
    }

    public boolean isTenantRep() {
        return "TENANT_REP".equalsIgnoreCase(code);
    }

    public boolean isResident() {
        return isOwner() || isTenantRep();
    }
}
