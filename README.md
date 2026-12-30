# OPENARM V1 - FORWARD KINEMATICS AND SIMULATION

## Overview

This project implements forward kinematics and 3D simulation of the OpenArm V1 dual-arm robot using MATLAB, Simulink, and Simscape Multibody.

## Features

- Dual-arm robot model with 14 degrees of freedom (DOF)
- URDF-based robot modeling
- Independent joint motion control
- Forward kinematics for both end effectors
- Real-time visualization of TCP coordinates
- Position validation using Transform Sensors

## Software Requirements

- MATLAB
- Simulink
- Robotics System Toolbox
- Simscape
- Simscape Multibody
- Python 3

## How to Run

1. Prepare the URDF and mesh paths if necessary
2. Run `scripts/init_openarm.m`
3. Open `models/openarm_final.slx`
4. Configure the joint angles using Sine Wave blocks
5. Run the simulation

## Project Scope

The project focuses on forward kinematics and prescribed joint motion.

## References

- Original OpenArm description repository
- MathWorks Robotics System Toolbox documentation
- MathWorks Simscape Multibody documentation
