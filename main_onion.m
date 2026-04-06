clc
clearvars
close all

addpath('functions')
addpath('Utilities')

%% Parameter

lambda=0.515; % Wavelength
k=2*pi/lambda; % Wave number

NA=0.50;
Mag=37.5;
Pixelsize=6.5/Mag;
n_Medium=1.33;

Length_MN=24;% the number of LEDs
Bright_Radius=58.7;% the Radius of LED ring
fDL=Bright_Radius./tan(asin(NA));% the distance of LED and object 

Calib=1; % if Calibrate LED postion
gpu = 0;% if using gpu

%% Step Load measured intensity data and initial spectrum postion
load('IRaw_onion.mat');

% Since your I_Raw is 400x400, we must pick a smaller calibration box.
% 200x200 is a good size for a 400x400 image.
Cablib_Nx = 200;  
Cablib_Ny = 200;

% Set the center point to 200, 200 (The middle of your 400x400 image)
Cablib_pointX = 200;  
Cablib_pointY = 200;

eval Step0_IDT_Init

%% Step Implete the calibation of LED postion

 if Calib==1
    eval Step1_IDT_Calib
 end
 
%% Implete the IDT
dz=0.8;
Depth_Set=-8:dz:8;

Alpha=1e2;
Beta=1e2;

eval Step2_IDT_Poss

%% show RI Slice

figure
for ii=1:length(Depth_Set)
    subplot(121)
    imshow(imag(squeeze(RI(:,:,ii))),[]);
    subplot(122)
    imshow(real(squeeze(RI(:,:,ii))),[]);
    pause(0.5);
end