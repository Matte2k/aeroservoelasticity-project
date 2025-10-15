% FLUTTER Goland wing
clear; close all; clc; 

%% LOAD DATA

% nc file name and path
file_nc = fullfile('wing.nc');

% forces and moments in the first clamped node (wing root)
force  =  ncread(file_nc, 'elem.joint.0.F');
moment =  ncread(file_nc, 'elem.joint.0.M');
time   =  ncread(file_nc, 'time');

% displacement and rotation of the last tip node
node_tip(:,:) =  ncread(file_nc, 'node.struct.8.X');
rot_tip  =  ncread(file_nc, 'node.struct.8.Phi');

% eigenalysis output
eig_time = ncread(file_nc, 'eig.0.time');
eig_alpha = ncread(file_nc, 'eig.0.alpha'); 
eig_dcoef = ncread(file_nc, 'eig.0.dCoef'); 

lambda = (eig_alpha(1,:) + 1i*eig_alpha(2,:))./eig_alpha(3,:);
value = imag(lambda)/2/pi;
%%% NOT WORKING CORRECTLY


%% PLOT

% wing tip displacement
figure(Name='wing tip disp');
grid minor; axis padded;
plot(time, node_tip(3,:), 'LineWidth', 2)
xlabel('time [sec]')
ylabel('tip vertical displacement [m]')




