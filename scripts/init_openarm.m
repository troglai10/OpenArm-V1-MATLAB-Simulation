clear;
clc;
close all;

% Project path
root = fileparts(fileparts(mfilename('fullpath')));

% Import robot
robot = importrobot(fullfile(root, 'urdf', 'openarm_v1.urdf'));

% Get joint names
robot.DataFormat = 'struct';
config = homeConfiguration(robot);
jointNames = {config.JointName};

% Set configuration format
robot.DataFormat = 'row';
robot.Gravity = [0 0 -9.81];

% Initial configuration
q0 = homeConfiguration(robot);

% Display robot information
showdetails(robot);

% Visualize robot
figure;
show(robot, q0, 'Frames', 'off');
axis equal;
axis tight;
axis vis3d;
rotate3d on;
grid on;
view(3);
title('OpenArm V1');