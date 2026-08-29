# Round-Robin Arbiter - Verilog HDL

## 📌 Overview

This project implements a parameterized **Round-Robin Arbiter** using Verilog HDL.

A Round-Robin Arbiter is used to fairly allocate a shared hardware resource among multiple requesters.

Unlike a fixed-priority arbiter, the priority rotates after every successful grant, preventing starvation and providing fair access to all requesters.

---

## 🎯 Objectives

- Design a Round-Robin Arbitration mechanism.
- Implement the design using synthesizable Verilog RTL.
- Support multiple requesters using parameterization.
- Provide one-hot grant output.
- Prevent requester starvation.
- Verify the design using a Verilog testbench.

---

## 🏗️ Architecture

```text
             +----------------------+
             |                      |
REQ -------->|                      |
             |  Round-Robin Arbiter |------> GRANT
CLK -------->|                      |
RST_N ------>|                      |
             |                      |
             +----------------------+
                       |
                       |
                  Priority
                   Pointer
