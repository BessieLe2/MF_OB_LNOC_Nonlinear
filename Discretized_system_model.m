%% 系统参数
m_s = 242;      % Float mass [kg]
m_a = 83.5;     % Added mass [kg]
m = m_s + m_a;  % Total mass [kg]

k_h = 3866;     % Stiffness [N/m]
D_r = 0;        % 
k_nl = 48;      % Nonlinear damping coefficient [kg/m]

% 辅助矩阵参数
Ar = [0 0 -17.9;
      1 0 -17.7;
      0 1 -4.41];

Br = [38.6; 379; 89];
Cr = [0 0 1]';

% 状态空间矩阵
A = [0 1 zeros(1,3);
     -k_h/m -D_r/m -Cr'/m;
     zeros(3,1) Br Ar];

B = [0; 1/m; zeros(3,1)];

Cz = [1 0 zeros(1,3)];
Cv = [0 1 zeros(1,3)];

%% 初始条件
x0 = zeros(5,1);  % 假设5维状态

%% 时间设置
dt = 0.01;        % 离散时间步长 [s]
T  = 10;          % 仿真总时间 [s]
time = 0:dt:T;

%% 外部激励和输入
u = zeros(size(time));       % 控制力 [N]
w = zeros(size(time));       % 波浪力 [N]

%% 状态更新（Euler离散化）
x = x0;
X = zeros(length(x0), length(time));
for k = 1:length(time)
    v = Cv*x;
    x = x + dt*(A*x + B*(w(k) + u(k)) - k_nl*abs(v)*v);
    X(:,k) = x;
end

%% 输出
z = Cz*X;
v = Cv*X;

%% 绘图
figure;
subplot(2,1,1); plot(time, z); xlabel('Time [s]'); ylabel('Heave [m]'); title('Heave Displacement');
subplot(2,1,2); plot(time, v); xlabel('Time [s]'); ylabel('Velocity [m/s]'); title('Heave Velocity');
