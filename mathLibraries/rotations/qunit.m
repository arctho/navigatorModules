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
## @deftypefn {} {@var{retval} =} qunit (@var{input1}, @var{input2})
##
## @seealso{}
## @end deftypefn

## Author: Archit Thopay <Archit Thopay@DESKTOP-S828TRP>
## Created: 2025-12-30
%% Unit Quaternion: Normalizes quaternion input
%% Inputs:
%%  qIn: unnormalized quaternion input
%% Outputs:
%%  qOut: normalized quaternion output


function qOut = qunit(qIn)

  qNorm = qIn/sqrt(qIn(1)^2 + qIn(2)^2 + qIn(3)^2 + qIn(4)^2);

  qOut = [qNorm(1) qNorm(2) qNorm(3) qNorm(4)];

endfunction
