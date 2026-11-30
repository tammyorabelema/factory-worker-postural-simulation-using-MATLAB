%Factory Worker Posture Monitoring- Simple Simulation
clc;
clear;
close all;

%simulate 5 minutes of factory work
time=0:1:300;

%simulate posture angles (in degrees)
neck=10+8*rand(size(time));
trunk=8+10*rand(size(time));
shoulder=15+ 15*rand(size(time));

%setting posture threshold for these limits
neck_limit= 20;
trunk_limit=20;
shoulder_limit=30;

%Find measurements above the thresholds
neck_flag = neck > neck_limit;
trunk_flag= trunk> trunk_limit;
shoulder_flag= shoulder > Shoulder_limit;

%calculating percentage of time above thresholds
neck_exposure=mean(neck_flag)*100;
trunk_exposure=mean(trunk_flag)*100;
shoulder_exposure=mean(shoulder_flag)*100;

%Result Display
fprintf('RESULTS\N');
fprintf('Neck Exposure: %.1f%%\n', neck_exposure);
fprintf('Trunk Exposure:%.1f%%\n', trunk_exposure);
fprintf('Shoulder Exposure:%.1f%%\n', shoulder_exposure);

%Ploting the posture angles
figure;

subplot(3,1,1);
plot(time, neck);
hold on;
yline(neck_limit, 'r--');
title('Neck Flexion');
ylabel('Angle (degrees)');
grid on;

subplot(3,1,2);
plot(time, trunk);
hold on:
yline(trunk_limit, 'r--');
title('Trunk Flexion');
ylabel('Angle (degrees)');
grid on;

subplot(3,1,3);
plot(time, shoulder);
hold on:
yline(shoulder_limit, 'r--');
title('Shoulder Flexion');
ylabel('Angle (degrees)');
grid on;