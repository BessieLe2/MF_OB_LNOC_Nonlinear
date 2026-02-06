clear all
clc
close all

%% System parameter
m_s = 242;      % Float mass [kg]
m_a = 83.5;     % Added mass [kg]
m = m_s + m_a;  % Total mass [kg]

k_h = 3866;     % Stiffness [N/m]
D_r = 0;        % 
k_nl = 48;      % Nonlinear damping coefficient [kg/m]

n=5;
n_r=3;
Ar = [0 0 -17.9;
      1 0 -17.7;
      0 1 -4.41];
Br = [38.6; 379; 89];
Cr = [0 0 1]';

% State matrix
A = [0 1 zeros(1,n_r);
     -k_h/m -D_r/m -Cr'/m;
     zeros(n_r,1) Br Ar];

B = [0; 1/m; zeros(n_r,1)];

Cz = [1 0 zeros(1,n_r)];
Cv = [0 1 zeros(1,n_r)];

%% Initial Condition
x0 = zeros(n,1);  
dt = 0.1;        
T  = 10;          
time = 0:dt:T;
