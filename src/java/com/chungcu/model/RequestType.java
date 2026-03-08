package com.chungcu.model;

import java.io.Serializable;

public class RequestType implements Serializable {

    private static final long serialVersionUID = 1L;

    private int id;
    private String code;
    private String name;

    public RequestType() {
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
}
