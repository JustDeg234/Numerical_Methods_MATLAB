%{
    Diego Davalos
    Approximating integration using Simpsons 1/3 Rule
        inputs: f -> function to be integrated
                a -> lower bound
                b -> upper bound
                N -> number of intervals
        output: val -> approximate value of f(x) integrated over a to b
%}

function val = simpsonIntegral(f,a,b,N)

    % Edge Cases: if the number of intervals are not even
    if mod(N, 2) ~= 0
        error('The number of intervals are not even')
    end
    
    % delta x (width of each interval) = (upper bound - lower bound) / number of intervals
    x = (b - a) / N;
    
    % Handle function values at bounds first (no coefficients)
    bound_sum = f(b) + f(a);
    
    % Sum the middle terms: 
    %   x_odd => coefficient is 4
    %   x_even => coefficient is 2
    middle_sum = 0; % initialization
    for i = 1 : N-1
        curr_val = (i * x) + a; % (i * x) locates the correct current x position
        if mod(i, 2) ~= 0 % x_odd
            middle_sum = 4 * f(curr_val) + middle_sum;
        else % x_even
            middle_sum = 2 * f(curr_val) + middle_sum;
        end
    end

    % Scale the sum by a third of the interval's width
    val = ((x/3) * (bound_sum + middle_sum)); 

end






