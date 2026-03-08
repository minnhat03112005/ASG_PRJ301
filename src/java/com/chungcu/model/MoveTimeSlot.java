package com.chungcu.model;

import java.io.Serializable;
import java.sql.Time;

public class MoveTimeSlot implements Serializable {

    private static final long serialVersionUID = 1L;

    private int id;
    private String slotName;
    private Time startTime;
    private Time endTime;

    public MoveTimeSlot() {
    }

    public int getId() {
        return id;
    }

    public void setId(int id) {
        this.id = id;
    }

    public String getSlotName() {
        return slotName;
    }

    public void setSlotName(String slotName) {
        this.slotName = slotName;
    }

    public Time getStartTime() {
        return startTime;
    }

    public void setStartTime(Time startTime) {
        this.startTime = startTime;
    }

    public Time getEndTime() {
        return endTime;
    }

    public void setEndTime(Time endTime) {
        this.endTime = endTime;
    }
}
