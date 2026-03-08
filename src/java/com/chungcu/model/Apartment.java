package com.chungcu.model;

import java.io.Serializable;
import java.math.BigDecimal;
import java.util.ArrayList;
import java.util.List;

public class Apartment implements Serializable {

    private static final long serialVersionUID = 1L;

    private int id;
    private Block block;
    private int floor;
    private String number;
    private BigDecimal area;
    private User owner;
    private User tenantRep;
    private boolean rented;
    private List<Resident> residents = new ArrayList<>();

    public Apartment() {
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public Block getBlock() {
        return block;
    }

    public void setBlock(Block block) {
        this.block = block;
    }

    public int getFloor() {
        return floor;
    }

    public void setFloor(int floor) {
        this.floor = floor;
    }

    public String getNumber() {
        return number;
    }

    public void setNumber(String number) {
        this.number = number;
    }

    public BigDecimal getArea() {
        return area;
    }

    public void setArea(BigDecimal area) {
        this.area = area;
    }

    public User getOwner() {
        return owner;
    }

    public void setOwner(User owner) {
        this.owner = owner;
    }

    public User getTenantRep() {
        return tenantRep;
    }

    public void setTenantRep(User tenantRep) {
        this.tenantRep = tenantRep;
    }

    public boolean isRented() {
        return rented;
    }

    public void setRented(boolean rented) {
        this.rented = rented;
    }

    public List<Resident> getResidents() {
        return residents;
    }

    public void setResidents(List<Resident> residents) {
        this.residents = residents != null ? residents : new ArrayList<>();
    }

    public String getDisplayName() {
        if (block != null) {
            return block.getCode() + floor + number;
        }
        return floor + "-" + number;
    }
}
