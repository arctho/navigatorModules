## Copyright (C) 2025 Archit Thopay
##
## This program is free software: you can redistribute it and/or modify
## it under the terms of the GNU General Public License as published by
## the Free Software Foundation, either version 3 of the License, or
## (at your option) any later version.
##
## This program is distributed in the hope that it will be useful,
## but WITHOUT ANY WARRANTY; without even the implied warranty of
## MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.  See the
## GNU General Public License for more details.
##
## You should have received a copy of the GNU General Public License
## along with this program.  If not, see <https://www.gnu.org/licenses/>.

## -*- texinfo -*-
## @deftypefn {} {@var{retval} =} sineWavePosVelAtt (@var{input1}, @var{input2})
##
## @seealso{}
## @end deftypefn

## Author: Archit Thopay <Archit Thopay@DESKTOP-S828TRP>
## Created: 2025-12-30
%% Trajectory Generator - Sine Waves for Position, Velocity, and Attitude

clc, clear all, close all

%% Parameters

% Time
tMax = 300;
dt   = 1/1000;
t    = [0:dt:tMax];

% Position Sine Waves
A_rX = 10;  A_rY = 20;    A_rZ = 30;
f_rX = 0.1; f_rY = 0.05;  f_rZ = 0.2;

% Velocity Sine Waves
A_vX = 1;  A_vY = 2;      A_vZ = 3;
f_vX = 0.1; f_vY = 0.05;  f_vZ = 0.2;

%  Euler Angle Sine Waves - converted to radians
A_psi = 10*pi/180;   A_theta = 20*pi/180;     A_phi = 30*pi/180;
f_psi = 0.1;  f_theta = 0.05;   f_phi = 0.2;


for k = 1:length(t)

  %% Position Generation
  rX(k) = A_rX*sin(2*pi*f_rX*t(k));
  rY(k) = A_rY*sin(2*pi*f_rY*t(k));
  rZ(k) = A_rZ*sin(2*pi*f_rZ*t(k));

  % Velocity Generation
  vX(k) = A_vX*2*pi*f_vX*cos(2*pi*f_vX*t(k));
  vY(k) = A_vY*2*pi*f_vY*cos(2*pi*f_vY*t(k));
  vZ(k) = A_vZ*2*pi*f_vZ*cos(2*pi*f_vZ*t(k));

  % Euler Angle Generation - in radians
  psi(k)    = A_psi*sin(2*pi*f_psi*t(k));
  theta(k)  = A_theta*sin(2*pi*f_theta*t(k));
  phi(k)    = A_phi*sin(2*pi*f_phi*t(k));

  % Convert Euler Angles to Direction Cosine Matrix
  C = ypr2dcm([psi(k) theta(k) phi(k)]);

  % Convert the DCM to a Quaternion
  q(k,:) = dcm2quat(C);




end


