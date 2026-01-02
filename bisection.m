%{
    Diego Davalos, Ronald Velasco, Sheesh Dhawan, Zoe Wright
    Bisection Method function
        inputs: f -> the function we're finding the root of
                a -> interval's lower bound
                b -> interval's upper bound
                tol -> tolerance (relative error bound which stops iterations if crossed, effectively setting the percision of approximation)
                maxIter -> max num of iterations

        outputs: root -> approximated root of function f
                 err -> vector of relative errors calculated from each step
                 x -> vector of root approximation from each step
%}
function [root, err, x] = bisec(f, a, b, tol, maxIter)
    % initialization
    err = [];
    x = [];
    
    % f(a) & f(b) must have opposite signs to confirm that a root exists within the interval
    fa = f(a);
    fb = f(b);
    
    if (fa*fb>0)
        fprintf('a & b do not have opposite signs'); % method terminates
    end
    
    % Bisection Method Algorithm
    for i = 1:maxIter
    
        c = (a+b)/2; % find midpoint to use as root guess
        fc = f(c); % find f(c)
        x = [x c]; % stores root approximation from each step
        
        % find f(a)*f(c)
        if (fa*fc<0) % opposite signs, root within [a,c]
            b = c; % c is new upper limit
        elseif (fa*fc>0) % same signs, root within [c,b]
            a = c; % c is new lower limit
        else
            root = c; % stop! f(c) is the root
            return;
        end
        
        % find relative approximate error = abs((c_new - c_old)/c_new))
        c_old = c;
        c_new = (a+b)/2;
        err = [err abs((c_new - c_old)/c_new)];
        
        % check if approximation is already good enough by 
        % seeing if the relative error is less than the tolerance set
        if err(end) <= tol
            root = c;
            return;
        end
    end
    
    root = c; % Final root approximation
end

% Testing the methods on f(x) = sin(x) + 0.5 * log(x)
f = @(x) sin(x) + 0.5 * log(x); % Function definition
a = 0.0; % Lower bound for Bisection
b = 1.0; % Upper bound for Bisection
tol = 1e-6;
maxIter = 50;

% Bisection Method
[root_bisec, err_bisec, x_bisec] = bisec(f, a, b, tol, maxIter);
fprintf('Bisection Method Root: %f\n', root_bisec);
disp('Root Approximations (Bisection):');
disp(x_bisec);
disp('Relative Error (Bisection):');
disp(err_bisec);

% Built-in method for comparison
x0 = 1.5; % Initial guess for fzero
root_exact = fzero(f, x0);
fprintf('Exact Root (fzero): %f\n', root_exact);

% Organize the data into a table for comparison
iter = (1:length(x_bisec))'; % Iteration numbers
true_error = abs(x_bisec - root_exact); % Absolute true error compared to fzero root

% Table for output data
out = table(iter, x_bisec', err_bisec', true_error', 'VariableNames', {'Iteration', 'Approximate Root', 'Relative Error', 'True Error'});
disp(out);

disp("bisection")