%{
    Diego Davalos
    Approximating Derivative using forward difference,
        backward difference, and central difference
%}

% given f(x) we'll approximate the derivative of
f = @(x) x.*cos(x) - (sin(x)./x); 
% given point where the derivative will be approximated
x0 = pi/8; 
% given step sizes in array
h_steps = [0.2, 0.02, 0.002, 0.0002, 0.00002, 0.000002, 0.0000002];

% define arrays to store results
forward_results = zeros(length(h_steps),1);
backward_results = zeros(length(h_steps),1);
central_results = zeros(length(h_steps),1);

% For loop through each step size for each method
for i = 1:length(h_steps) % iterates for each step size in array
    h = h_steps(i); % current h value for the iteration
    
    % Forward difference: f'(x0) = (f(x0+h) - f(x0))/h
    forward_approx = (f(x0 + h) - f(x0)) / h;
    
    % Backward difference: f'(x0) = (f(x0) - f(x0-h))/h
    backward_approx = (f(x0) - f(x0 - h)) / h;
    
    % Central difference: f'(x0) = (f(x0+0.5h) - f(x0-0.5h))/h
    central_approx = (f(x0 + 0.5*h) - f(x0 - 0.5*h)) / h;
    
    % store each result into their respective arrays
    forward_results(i) = forward_approx;
    backward_results(i) = backward_approx;
    central_results(i) = central_approx;
end

% Exact derivative
syms j
f_exact = j*cos(j) - sin(j)/j;       % symbolic expression
Df_exact = diff(f_exact, j);       % symbolic derivative
val_exact = double(subs(Df_exact, j, x0)); % exact derivative value at pi/8

% relative approximate error compared to the exact derivative value
forward_errors = abs((forward_results - val_exact)/val_exact);
backward_errors = abs((backward_results - val_exact)/val_exact);
central_errors = abs((central_results - val_exact)/val_exact);

% table of step size, approx value, and relative approx error for each method
% adding ' to h_steps transposes it to a column vector
disp('Forward Difference Results:')
forward_table = table(h_steps', forward_results, forward_errors, ...
    'VariableNames', {'h', 'ForwardApprox', 'RelativeError'})

disp('Backward Difference Results:')
backward_table = table(h_steps', backward_results, backward_errors, ...
    'VariableNames', {'h', 'BackwardApprox', 'RelativeError'})

disp('Central Difference Results:')
central_table = table(h_steps', central_results, central_errors, ...
    'VariableNames', {'h', 'CentralApprox', 'RelativeError'})

disp('Exact Derivative Value at pi/8:')
disp(val_exact)