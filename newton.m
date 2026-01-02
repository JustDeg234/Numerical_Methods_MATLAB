%{
    Diego Davalos, Ronald Velasco, Sheesh Dhawan, Zoe Wright
    Newton-Raphson Method function
        inputs: f -> the function we're finding the root of
                df -> derivative of function f
                x0 -> initial root guess
                tol -> tolerance (relative error bound which stops iterations if crossed, effectively setting the percision of approximation)
                maxIter -> max num of iterations

        outputs: root -> approximated root of function f
                 fx -> vector of function values calculated from each step
                 x -> vector of root approximation from each step
%}
function [root, fx, x] = newraph(f, df, x0, tol, maxIter)
    % initialization
    fx = []; % Vector to store function values at each approximation
    x = []; % Vector to store root at each approximation
    x = [x x0]; % Store initial guess

    for i=1:maxIter
        % function value and its derivative at current root approximation
        fval = f(x0);
        dfval = df(x0);
        fx = [fx fval]; % dynamically store fval in fx vector

        % Compute Newton-Raphson formula to find new root approximation x1
        x1 = x0 - fval/dfval;
        x = [x x1]; % dynamically store x1 approximation in x vector

        % Absolute Relative Approximate Error
        err = abs((x1-x0)/x1);

        % Error compared with the prespecified relative error tolerance
        if (err <= tol) 
            root = x1; % Root found if error is within tolerance set
            return; % end method
        end

        x0 = x1; % updates for next iteration
    end

    root = x0; % Final approximated root
end

% Testing the methods on f(x) = sin(x) + 0.5 * log(x)
f = @(x) sin(x) + 0.5 * log(x); % Function definition
df = @(x) cos(x) + 0.5 / x;     % Derivative of function

x0 = 0.5; % Initial root guess
tol = 1e-6;
maxIter = 50;

% Newton-Raphson Method
[root_newraph, fx_newraph, x_newraph] = newraph(f, df, x0, tol, maxIter);
fprintf('Newton-Raphson Method Root: %f\n', root_newraph);
disp('Root Approximations (Newton-Raphson):');
disp(x_newraph);
disp('Function Values (Newton-Raphson):');
disp(fx_newraph);

% Built-in method for comparison
x_0 = 0.5; % Initial guess for fzero
root_exact = fzero(f, x_0);
fprintf('Exact Root (fzero): %f\n', root_exact);


% Table for output data
out = table(iter, x_bisec', err_bisec', true_error', 'VariableNames', {'Iteration', 'Approximate Root', 'Relative Error', 'True Error'});
disp(out);

disp("newton")