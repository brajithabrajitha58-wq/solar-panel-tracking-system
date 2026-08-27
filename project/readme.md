# Solar Panel Tracking System using Verilog

## Overview

This project implements a digital solar-panel tracking system using Verilog HDL.

The system uses four light-dependent resistor (LDR) sensor values:

- Left LDR
- Right LDR
- Upper LDR
- Lower LDR

The sensor values are compared to determine the direction in which the solar
panel should move.

## Working Principle

The tracker calculates two errors:

Horizontal error:

    Left LDR - Right LDR

Vertical error:

    Upper LDR - Lower LDR

A threshold is used to prevent unnecessary motor movement when the difference
between sensors is small.

### Motor control

| Condition | Motor |
|---|---|
| Left light > Right light | Move Left |
| Right light > Left light | Move Right |
| Upper light > Lower light | Move Up |
| Lower light > Upper light | Move Down |
| Sensor difference within threshold | Stop |

## Files

```text
solar-panel-tracking-system/
├── README.md
├── src/
│   └── solar_tracker.v
└── tb/
    └── solar_tracker_tb.v

