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
## @deftypefn {} {@var{retval} =} dcmRotX (@var{input1}, @var{input2})
##
## @seealso{}
## @end deftypefn

## Author: Archit Thopay <Archit Thopay@DESKTOP-S828TRP>
## Created: 2025-12-30
%% DCM from X Rotation - Generates direction cosine matrix from a rotation about the x-axis
%% Inputs:
%%  phi: rotation about x-axis in radians
%% Outputs:
%%  dcmX: DCM containing x-rotation

function dcmX = dcmRotX(phi)

  dcmX = [1   0           0;
          0   cos(phi)    -sin(phi)
          0   sin(phi)    cos(phi)];

endfunction
