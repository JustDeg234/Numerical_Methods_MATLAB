%{
    Diego Davalos
    Euler's method of solving first order differential equation y'=f(x,y)
        input:  f -> function f(x,y)
                x_start  ->  x-coordinate of starting point (x0)
                x_end    ->  value to be estimated using Euler's
                y_start  ->  y-coordinate of starting point (y0)
                N        ->  number of steps
        output: x        ->  vector of x values used in the Euler's method
                y        ->  vector of y values estimated in Euler's method
%}
function[x,y] = euler_ode1(f, x_start, x_end, y_start, N)
    % Step Size
    h = (x_end - x_start) / N;

    % Initialize arrays for x and y outputs
    x = linspace(x_start, x_end, N+1); % integer spaced x array
    y = zeros(1, N+1); % integer spaced y array filled with zeros

    % Set initial output value
    y(1) = y_start;

    % Euler's Method formula
    for i = 1:N
        y(i+1) = y(i) + h * f(x(i), y(i));
    end
end