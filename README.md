# VHDL Microwave Control System

A VHDL implementation of a microwave control system composed of a finite-state controller and a programmable timer.

## Project Overview

The system controls the microwave magnetron during the heating process.

The controller manages:

- The microwave start command
- The door state
- The magnetron
- The timer activation
- The ready/end-of-heating signal

The project is divided into three parts:

1. **Controller**
2. **Timer**
3. **Structural Architecture**


## System Architecture

```text
                 ┌─────────────────────┐
   Marche ──────►│                     │
   EPorte ──────►│     Controller      │──────► Magnet
   H ───────────►│                     │──────► Sig
                 │                     │
                 │              S_ET ──┼──────┐
                 └─────────────────────┘      │
                                              ▼
                                    ┌─────────────────┐
                                    │      Timer      │
                                    │                 │
                              H ───►│                 │
                                    │            S_T ─┼──► Controller
                                    └─────────────────┘
```

## 1. Controller

File:

```text
src/controleur.vhd
```

The controller is implemented as a finite state machine with two states:

- `Standby`
- `Working`

### Inputs

| Signal | Description |
|---|---|
| `clk` | Clock |
| `start` | Microwave start command |
| `EP` | Door state |
| `TA` | Timer state |

### Outputs

| Signal | Description |
|---|---|
| `Mag` | Magnetron control |
| `ET` | Timer enable |
| `ESig` | Ready/signaling output |

The state transitions are controlled by the start command, door state, and timer status.

## 2. Timer

File:

```text
src/timer.vhd
```

The timer counts clock cycles while it is enabled.

It uses a generic parameter:

```vhdl
N : integer := 1000
```

`N` represents the number of clock cycles to count.

### Inputs and Output

| Signal | Description |
|---|---|
| `clk` | Clock |
| `En` | Timer enable |
| `ST` | High when the timer has finished |

An internal integer signal named `count` is initialized to zero.

When `En = '0'`, the timer sets `ST` high and resets `count`.

When `En = '1'`, the timer counts clock cycles with `ST` low. Once the count reaches the configured limit, `ST` becomes high and the counter is reset.

## 3. Structural Architecture

File:

```text
src/structurelle.vhd
```

The structural architecture connects the controller and timer.

The internal signals are:

```text
S_ET
S_T
```

Their roles are:

- `S_ET`: controller output used to enable the timer
- `S_T`: timer completion signal returned to the controller

The timer is instantiated with:

```vhdl
generic map (1000)
```

## Project Structure

```text
VHDL-Microwave-Control-System/
│
├── src/
│   ├── controleur.vhd
│   ├── timer.vhd
│   └── structurelle.vhd
│
├── simulation/
│
├── README.md
└── .gitignore
```

## Tools

The VHDL files can be simulated using:

- ModelSim / Questa
- Vivado
- GHDL

## Learning Objectives

This project demonstrates:

- VHDL entity and architecture design
- Finite State Machines (FSM)
- Synchronous sequential processes
- Rising-edge clock detection
- Generic parameters
- Clock-cycle counting
- Component instantiation
- Structural VHDL design
- Subsystem integration