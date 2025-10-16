% MATLAB script to plot a sine wave
% Clear workspace and close all figures
clear all;
close all;
clc;

% Define the x-axis values
x = linspace(0, 4*pi, 1000);  % 1000 points from 0 to 4π

% Calculate the sine wave values
y = sin(x);

% Create the plot
figure;
plot(x, y, 'b-', 'LineWidth', 2);
title('Sine Wave');
xlabel('x (radians)');
ylabel('sin(x)');
grid on;

% Add some styling
hold on;
plot(x, zeros(size(x)), 'k--', 'LineWidth', 0.5);  % Add x-axis line
hold off;