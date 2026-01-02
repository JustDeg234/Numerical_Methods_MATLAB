%{
    Diego Davalos
    Approximating integration using Trapezoidal Rule
        inputs: f -> function to be integrated
                a -> lower bound
                b -> upper bound
                N -> number of intervals
        output: val -> approximate value of f(x) integrated over a to b
%}

function val = trapezoidalIntegral(f,a,b,N)

    % Edge Cases: if the number of intervals is not positive
    if N <= 0
        error('The number of intervals is not positive')
    end
    
    % delta x (width of each interval) = (upper bound - lower bound) / number of intervals
    x = (b - a) / N;
    
    % Handle function values at bounds first (no coefficients)
    bound_sum = f(b) + f(a);
    
    % Sum the middle terms with coefficient of 2 (2f(x_1) + 2f(x_2) + ... + 2f(x_n-1)
    middle_sum = 0; % initialization
    for i = 1 : N-1
        curr_val = (i * x) + a; % (i * x) locates the correct current x position
        middle_sum = (2 * f(curr_val)) + middle_sum;
    end

    % Scale the sum by half of the interval's width
    val = ((x/2) * (bound_sum + middle_sum)); 

end




