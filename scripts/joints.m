% Initial configuration
q = q0;

% Find joint indices
iL1 = find(strcmp(jointNames, 'openarm_left_joint1'));
iR1 = find(strcmp(jointNames, 'openarm_right_joint1'));
iL2 = find(strcmp(jointNames, 'openarm_left_joint2'));
iR2 = find(strcmp(jointNames, 'openarm_right_joint2'));

% Change joint angles
q(iL1) = deg2rad(30);
q(iR1) = deg2rad(-30);
q(iL2) = deg2rad(0);
q(iR2) = deg2rad(0);

% Visualize new configuration
figure;
show(robot, q, 'Frames', 'off');
axis equal;
axis tight;
axis vis3d;
rotate3d on;
grid on;
view(3);
title('Test');

% body = getBody(robot, 'openarm_right_link7');
% 
% rad2deg(body.Joint.PositionLimits)
