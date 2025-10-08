function coef = spline_c2 (x, y)
	% Remember that the indexes in Matlab start from 1, not 0
    n = length(x) - 1;

	% si(x)   = ai + bi(x - xi) + ci(x - xi)^2 + di(x - xi)^3
	% si'(x)  =      bi         + 2ci(x - xi)  + 3di(x - xi)^2
	% si''(x) =                   2ci          + 6di(x - xi)
    N = 4 * n;
    A = zeros(N, N);
    b = zeros(N, 1);
    row = 1;
	% TOOD 1: si(xi) = yi, i = 0 : n - 1
    for i = 1:n
        xi = x(i);
        A(row, 4 * (i - 1) + 1) = 1;
        row = row + 1;
    end
	% TODO 2: s_n-1(xn) = yn
    for i = 1:n
        dx = x(i + 1) - x(i);
        A(row, 4 * (i - 1) + (1:4)) = [1, dx, dx^2, dx^3];
        b(row) = y(i + 1);
        row = row + 1;
    end
	% TODO 3: si(x_i+1) = s_i+1(x_i+1), i = 0 : n - 1
    for i = 1:n - 1
        dx = x(i + 1) - x(i);
        A(row, 4 * (i - 1) + (2:4)) = [1, 2*dx, 3*dx^2];
        A(row, 4 * i + 2) = -1;
        row = row + 1;
    end

	% TODO 4: si'(x_i+1) = s_i+1'(x_i+1), i = 0 : n - 1
    for i = 1:n - 1
        dx = x(i + 1) - x(i);
        A(row, 4 * (i - 1) + 3:4 * (i - 1) + 4) = [2, 6 * dx];
        A(row, 4 * i + 3) = -2;
        row = row + 1;
    end
	% TODO 5: si''(x_i+1) = s_i+1''(x_i+1), i = 0 : n - 1
    A(row, 3) = 2;
    row = row + 1;
	% TODO 6: s0''(x0) = 0
    dx = x(n + 1) - x(n);
    A(row, 4 * (n - 1) + 3:4 * (n - 1) + 4) = [2, 6 * dx];
	% TODO 7: s_n-1''(x_n) = 0
    for i = 1:n
        b(i) = y(i);
    end
	% Solve the system of equations
    coef = A \ b;
end
