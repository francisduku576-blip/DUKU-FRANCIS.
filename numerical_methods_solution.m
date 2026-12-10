function numerical_methods_solution()
    fprintf('Numerical Methods Solutions:\n\n');

    %% Newton-Raphson Method
    f1 = @(x) x^3 - 4*x - 9; % Define the function
    df1 = @(x) 3*x^2 - 4;    % Derivative
    x0_newton = 2;            % Initial guess
    tol_newton = 1e-6;        % Tolerance
    max_iter_newton = 10;     % Maximum iterations

    % Execute Newton-Raphson method
    [root1, time1] = newtonRaphson(f1, df1, x0_newton, tol_newton, max_iter_newton);
    fprintf('Newton-Raphson Root: %.6f (Time: %.6f seconds)\n', root1, time1);

    %% Bisection Method
    f2 = @(x) x^3 + 3*x - 5; % Define the function
    a_bisect = 1;             % Lower bound
    b_bisect = 2;             % Upper bound
    max_iter_bisect = 3;      % Maximum iterations

    % Execute Bisection method
    [root2, time2] = bisection(f2, a_bisect, b_bisect, max_iter_bisect);
    fprintf('Bisection Root: %.6f (Time: %.6f seconds)\n', root2, time2);

    %% Fixed Point Iteration Method
    f_fp = @(x) (2^x + 2) / 5; % Define the function for fixed point iteration
    x0_fp = 0;               % Initial guess
    tol_fp = 0.0001;         % Tolerance
    max_iter_fp = 10;        % Maximum iterations

    % Execute Fixed Point Iteration method
    [root3, time3] = fixedPointIteration(f_fp, x0_fp, tol_fp, max_iter_fp);
    fprintf('Fixed Point Root: %.6f (Time: %.6f seconds)\n', root3, time3);

    %% Simpson's Rule for Numerical Integration
    f_simp = @(x) sin(3*x) / sqrt(x^2 + x + 1); % Function for integration
    a_simp = 0;              % Lower limit