%{
    Diego Davalos
    y' + 2y = 2 - e^-4x, y(0) = 1
    Approximating the value of y(5) using Euler's method for number of steps
    N = 20, 40, 50, 70
    
    Exact solution to the Differential Equation and graph
%}

% y' = 2 - e^-4x - 2y
f = @(x, y) 2 - exp(-4*x) - 2*y;

% Inputs
x_start = 0;   % left bound
x_end = 5;     % right bound
y_start = 1;   % initial y value
N_values = [20, 40, 50, 70]; % different number of steps

% Exact solution
exact = @(x) 1 + 0.5*exp(-4*x) - 0.5*exp(-2*x);
x_exact = linspace(x_start, x_end, 1000); % high resolution of 1000
y_exact = exact(x_exact);

% Figure Initialization
figure;
hold on;

% Step Size Iteration
for N = N_values
    [x, y] = euler_ode1(f, x_start, x_end, y_start, N); % Euler's method
    
    plot(x, y, '-o', 'DisplayName', sprintf('N = %d', N)); % Graph plot
end

% Exact Solution Plot
plot(x_exact, y_exact, 'k-', 'LineWidth', 2, 'DisplayName', 'exact');

% Labels and Legend
xlabel('x');
ylabel('y');
title('Euler''s Method compared to Exact Solution');
legend show;
grid on;
hold off;