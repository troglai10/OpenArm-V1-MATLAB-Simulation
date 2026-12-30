q = q0;

q(1) = deg2rad(0);   
q(8) = deg2rad(0);  

TML = getTransform(robot, q, 'openarm_left_hand_tcp');
TMR = getTransform(robot, q, 'openarm_right_hand_tcp');

pL = TML(1:3, 4);
pR = TMR(1:3, 4);

rL = TML(1:3, 1:3);
rR = TMR(1:3, 1:3);

% Visualize robot
figure;
show(robot, q, 'Frames', 'off');
hold on;
plot3(pL(1), pL(2), pL(3), 'ro', 'MarkerSize', 10, 'MarkerFaceColor', 'r');
plot3(pR(1), pR(2), pR(3), 'bo', 'MarkerSize', 10, 'MarkerFaceColor', 'b');
axis equal;
axis tight;
axis vis3d;
rotate3d on;
grid on;
view(3);
title('Forward Kinematics');