clc;
clear;
close all;

m = 1000;   % mass
b = 50;     % damping

s = tf('s');
G = 1/(m*s + b);

step(G)
title('Open Loop Rocket Thrust Response')

C = pid(50,10,20);   % P, I, D values (random start)

T = feedback(C*G,1);

figure
step(T)
title('Closed Loop Rocket Thrust Response with PID')

stepinfo(T)
stepinfo(G)