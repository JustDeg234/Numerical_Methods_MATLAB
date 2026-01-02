%{
    Diego Davalos
    f(x) = x/(x^4 +1)
    Approximation of the integral of f(x) using the Trapezoidal Rule, Simpson 1/3
    Rule, and Gauss Quadrature Rule for N = 2, 3, 4, 5.
    
    Exact value of the integral of f(x) and relative true error for each
    method
%}
% Function to be integrated alongside bounds
f = @(x) x ./ (x.^4 + 1);
a = -2;
b = 2;

% Initialize result arrays
trapezoid_results = NaN(4,1);
simpson_results = NaN(4,1);
ngauss_results = NaN(4,1);
trapezoid_error = NaN(4,1);
simpson_error = NaN(4,1);
ngauss_error = NaN(4,1);

% Compare with exact integral value
exact = integral(f,a,b);

% Loop to approximate the integral with varying interval numbers
for N = 2:5
    trapezoid_results(N-1) = trapezoidalIntegral(f,a,b,N);
    trapezoid_error(N-1) = abs(trapezoid_results(N-1) - exact) / exact;

    if mod(N, 2) == 0
        simpson_results(N-1) = simpsonIntegral(f,a,b,N);
        simpson_error(N-1) = abs(simpson_results(N-1) - exact) / exact;

    end

    ngauss_results(N-1) = nGaussIntegral(f,a,b,N);
    ngauss_error(N-1) = abs(ngauss_results(N-1) - exact) / exact;

end



N_column = [2, 3, 4, 5];

% Display results in a table
disp('Results for approximating integral of f(x)=x/(x^4+1) from -2 to 2:')
T = table(N_column', trapezoid_results, trapezoid_error, simpson_results, simpson_error, ngauss_results, ngauss_error,...
          'VariableNames', {'N','Trapezoid_Approx','Trapezoid_Error','Simpson_Approx','Simpson_Error','Gauss_Approx','Gauss_Error'});
disp(T)

% Display the exact integral value
fprintf('Exact Integral Value: %.16f\n', exact);