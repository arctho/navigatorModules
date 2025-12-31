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
## @deftypefn {} {@var{retval} =} dcmRotZ (@var{input1}, @var{input2})
##
## @seealso{}
## @end deftypefn

## Author: Archit Thopay <Archit Thopay@DESKTOP-S828TRP>
## Created: 2025-12-30
%% DCM from Z Rotation - Generates direction cosine matrix from a rotation about the z-axis
%% Inputs:
%%  psi: rotation about z-axis in radians
%% Outputs:
%%  dcmZ: DCM containing z-rotation

function dcmZ = dcmRotZ(psi)

  dcmZ = [cos(psi)    -sin(psi)     0;
          sin(psi)    cos(psi)      0;
          0           0             1];

endfunction
