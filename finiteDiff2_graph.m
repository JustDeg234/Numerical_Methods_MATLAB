%{
    Diego Davalos
    x^2*y" + 4xy' - b(x) * 2y + 2log(x) = 0 for x >= 1, y(1) = -0.5, y(2) = log(2)
    Approximating the value of y(x) using Finite Difference Method for number of steps
    N = 10, 20, 50, 100
    
    Exact solution to the Differential Equation and graph
%}
% Find coefficients by arranging DE to general form
ax = @(x) 4 ./ x;
bx = @(x) -2 ./ x.^2;
cx = @(x) -2 * log10(x) ./ x.^2;

% Boundary x values
x0 = 1; 
xf = 2;
% Boundary y values
y0 = -0.5; 
yf = log10(2);

% Number of steps
N_array = [10, 20, 50, 100];

% Plot results
figure;
hold on;

% Step Size Iteration
for N = N_array
    [x, y] = finiteDiff2(ax, bx, cx, x0, xf, y0, yf, N); % Finite Difference Method
    plot(x, y, '-o', 'DisplayName', sprintf('N = %d', N)); % Graph Plot
end

% Labels and Legend
xlabel('x');
ylabel('y');
title('Finite Difference Method for 2nd Order Differential Equation');
legend('show');
grid on;
hold off;
