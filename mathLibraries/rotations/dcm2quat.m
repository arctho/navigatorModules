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
## @deftypefn {} {@var{retval} =} dcm2quat (@var{input1}, @var{input2})
##
## @seealso{}
## @end deftypefn

## Author: Archit Thopay <Archit Thopay@DESKTOP-S828TRP>
## Created: 2025-12-30
%% Quaternion from DCM - Changes rotation expressed as DCM into a quaternion
%% Inputs:
%%  C: Rotation Matrix
%% Outputs:
%%  quat: quaternion representing same rotation as input DCM

function quat = dcm2quat(C)

  trace_C = C(1,1) + C(2,2) + C(3,3);

  if trace_C > C(1,1) && trace_C > C(2,2) && trace_C > C(3,3)

    w = sqrt((1+C(1,1)+C(2,2)+C(3,3))/4);
    x = (C(2,3)-C(3,2))/(4*w);
    y = (C(3,1)-C(1,3))/(4*w);
    z = (C(1,2)-C(2,1))/(4*w);

  elseif C(1,1) > C(2,2) && C(1,1) > C(3,3)

    x = sqrt((1+C(1,1)-C(2,2)-C(3,3))/4);
    w = (C(2,3)-C(3,2))/(4*x);
    y = (C(1,2)+C(2,1))/(4*x);
    z = (C(3,1)+C(1,3))/(4*x);

  elseif C(2,2) > C(3,3)

    y = sqrt((1-C(1,1)+C(2,2)-C(3,3))/4);
    w = (C(3,1)-C(1,3))/(4*y);
    x = (C(1,2)+C(2,3))/(4*y);
    z = (C(2,3)+C(3,2))/(4*y);

  else

    z = sqrt((1-C(1,1)-C(2,2)+C(3,3))/4);
    w = (C(1,2)-C(2,1))/(4*z);
    x = (C(3,1)+C(1,3))/(4*z);
    y = (C(2,3)+C(3,2))/(4*z);

  endif

  quat = [w x y z];


endfunction
