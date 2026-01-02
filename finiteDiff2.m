%{
    Diego Davalos
    Finite Difference method of solving second order differential equations
    y"(x) + a(x) * y'(x) + b(x) * y(x) = c(x) with y(x0) = y0, y(xf) = yf
        input:  ax       ->  function a of x
                bx       ->  function b of x
                cx       ->  function c of x
                x0       ->  x-coordinate of the starting point
                xf       ->  x-coordinate of the end point
                y0       ->  y-coordinate of the starting point
                yf       ->  y-coordinate of the end point
                N        ->  number of steps
        output: x        ->  vector of x values used in the Finite Difference Method
                y        ->  vector of y values estimated in FInite Difference Method
%}
function[x,y] = finiteDiff2(ax, bx, cx, x0, xf, y0, yf, N)
    % Width h (step size)
    h = (xf -x0) / N;
    % integer spaced x array
    x = linspace(x0, xf, N+1); 
    % Initialize tridiagonal matrix
    A = zeros(N-1, N-1);
    % right-hand-side matrix
    d = zeros(N-1, 1);
    % Fill matrix and right-hand-side
    for i = 2:N
        A(i-1, i-1) = -2/h^2 + bx(x(i));
        if i > 2
            A(i-1, i-2) = 1/h^2 - ax(x(i)) / (2*h);
        end
        if i < N
            A(i-1, i) = 1/h^2 + ax(x(i)) / (2*h);
        end
        d(i-1) = cx(x(i));
    end
    % boundary conditions (y0 and yf)
    d(1) = d(1) - (1/h^2 - ax(x(2)) / (2*h)) * y0;
    d(end) = d(end) - (1/h^2 + ax(x(N)) / (2*h)) * yf;

    % Matrix division for inner y
    y_inner = A \ d;

    % boundary and inner combined
    y = [y0; y_inner; yf];
end