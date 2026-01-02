%{
    Diego Davalos
    Approximating integration using n-point Gauss Quadrature Rule
        inputs: f -> function to be integrated
                a -> lower bound
                b -> upper bound
                N -> number of intervals (2 <= N <= 5)
        output: val -> approximate value of f(x) integrated over a to b
%}

function val = nGaussIntegral(f,a,b,N)

    % Given weights and values of n-point Gauss Qaudrature Rule from table
    switch N %switch case used to navigate through corresponding 
        case 2
            x = [-0.5773502692, 0.5773502692];
            w = [1, 1];
        case 3
            x = [-0.7745966692414833770359, 0, 0.7745966692414833770359];
            w = [0.5555555555555555555556, 0.8888888888888888888889, 0.555555555555555555556];
        case 4
            x = [-0.8611363116, -0.3399810436, 0.3399810436, 0.8611363116];
            w = [0.3478548451, 0.6521451549, 0.6521451549, 0.3478548451];
        case 5
            x = [-0.9061798459, -0.5384693101, 0, 0.5384693101, 0.9061798459];
            w = [0.2369268851, 0.4786286705, 0.5688888889, 0.4786286705, 0.2369268851];
    end

    % Transform nodes and weights to bounded interval
    t = ((b-a) / 2) * x + (a+b) / 2;
    t_w = w * (b-a)/2;

    % Integral approximation (sum)
    val = sum(t_w .* arrayfun(f, t));
end
    






