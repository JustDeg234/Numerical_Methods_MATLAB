%{
    Diego Davalos, Ronald Velasco, Sheesh Dhawan, Zoe Wright
    Secant Method function
        inputs: f -> the function we're finding the root of
                df -> derivative of function f
                x0, x1 -> initial guesses for root
                tol -> tolerance (relative error bound which stops iterations if crossed, effectively setting the percision of approximation)
                maxIter -> max num of iterations

        outputs: root -> approximated root of function f
                 fx -> vector of function values calculated at each approximating value x
                 x -> vector of root approximation from each step
%}
function [root, fx, x] = secant(f, x0, x1, tol, maxIter)
    % initialization
    fx = []; % Vector to store function values at each approximation
    x = []; % Vector to store root at each approximation
    x = [x x0]; % Stores initial guess x sub n-1
    x = [x x1]; % Stores second initial guess x sub n

    for i=1:maxIter
        % function value and its derivative at current root approximation
        fval0 = f(x0);
        fval1 = f(x1);
        fx = [fx fval1]; % dynamically store fval1 in fx vector

        % Compute Secant formula to find new root approximation x1
        x2 = x1 - fval1/((fval1-fval0)/(x1-x0));
        x = [x x2]; % dynamically store x1 approximation in x vector

        % Absolute Relative Approximate Error
        err = abs((x2-x1)/x2);

        % Error compared with the prespecified relative error tolerance
        if (err <= tol) 
            root = x2; % Root found if error is within tolerance set
            return; % end method
        end
        
        % Updates for next iteration
        x0 = x1; 
        x1 = x2;
    end

    root = x1; % Final approximated root
end

% Testing the methods on f(x) = sin(x) + 0.5 * log(x)
f = @(x) sin(x) + 0.5 * log(x); % Function definition

x0 = 0.5; % Initial root guess
x1 = 2.0; % Second initial guess
tol = 1e-6;
maxIter = 50;

% Secant Method
[root_secant, fx_secant, x_secant] = secant(f, x0, x1, tol, maxIter);
fprintf('Secant Method Root: %f\n', root_secant);
disp('Root Approximations (Secant):');
disp(x_secant);
disp('Function Values (Secant):');
disp(fx_secant);

% Built-in method for comparison
root_exact = fzero(f, x0);
fprintf('Exact Root (fzero): %f\n', root_exact);

% Table for output data
out = table(iter, x_bisec', err_bisec', true_error', 'VariableNames', {'Iteration', 'Approximate Root', 'Relative Error', 'True Error'});
disp(out);

disp("secant")