%% Smartphone Sensor Data Logger
% Compatible with mobilesensor.internal.mobiledev

clear
clc
close all

%% Parameters
duration = input('Logging duration (seconds): ');

%% Connect
m = mobiledev;

%% Clear previous logs
discardlogs(m);

disp('Start logging using MATLAB Mobile.')
disp('Move the phone during the experiment.')
pause(duration)
disp('Downloading logs...')

%% Retrieve data

[tAcc,Acc] = accellog(m);
[tGyro,Gyro] = angvellog(m);
[tMag,Mag] = magfieldlog(m);
[tOri,Ori] = orientlog(m);

try
    [tPos,Pos] = poslog(m);
catch
    tPos = [];
    Pos = [];
end

%% Convert to tables

AccelerationTable = table( ...
    tAcc,...
    Acc(:,1),Acc(:,2),Acc(:,3),...
    'VariableNames',{'Time','Ax','Ay','Az'});

GyroscopeTable = table( ...
    tGyro,...
    Gyro(:,1),Gyro(:,2),Gyro(:,3),...
    'VariableNames',{'Time','Gx','Gy','Gz'});

MagnetometerTable = table( ...
    tMag,...
    Mag(:,1),Mag(:,2),Mag(:,3),...
    'VariableNames',{'Time','Mx','My','Mz'});

OrientationTable = table( ...
    tOri,...
    Ori(:,1),Ori(:,2),Ori(:,3),...
    'VariableNames',{'Time','Azimuth','Pitch','Roll'});

%% Summary

Summary = table(...
    height(AccelerationTable),...
    height(GyroscopeTable),...
    height(MagnetometerTable),...
    height(OrientationTable),...
    'VariableNames',...
    {'AccelerationSamples',...
     'GyroscopeSamples',...
     'MagnetometerSamples',...
     'OrientationSamples'});

disp(Summary)

%% Save

writetable(AccelerationTable,'Acceleration.csv')
writetable(GyroscopeTable,'Gyroscope.csv')
writetable(MagnetometerTable,'Magnetometer.csv')
writetable(OrientationTable,'Orientation.csv')
writetable(Summary,'Summary.csv')

save('SensorData.mat',...
    'AccelerationTable',...
    'GyroscopeTable',...
    'MagnetometerTable',...
    'OrientationTable',...
    'Summary');

%% Plots

figure
plot(tAcc,Acc)
title('Acceleration')
xlabel('Time')
ylabel('m/s^2')
legend X Y Z

figure
plot(tGyro,Gyro)
title('Angular Velocity')
xlabel('Time')
ylabel('rad/s')
legend X Y Z

figure
plot(tMag,Mag)
title('Magnetic Field')
xlabel('Time')
ylabel('\muT')
legend X Y Z

figure
plot(tOri,Ori)
title('Orientation')
xlabel('Time')
ylabel('Degrees')
legend Azimuth Pitch Roll
