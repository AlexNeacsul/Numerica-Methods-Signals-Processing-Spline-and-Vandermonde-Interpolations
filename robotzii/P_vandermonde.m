function y_interp = P_vandermonde (coef, x_interp)
	% P_vandermonde(x) = a0 + a1 * x + a2 * x^2 + ... + an * x^n
	% coef = [a0, a1, a2, ..., an]'
	% y_interp(i) = P_vandermonde(x_interp(i)), i = 0 : length(x_interp) - 1
	
	% TODO: Calcualte y_interp using the Vandermonde coefficients
    % Vectorul de puteri ale polinomului
    powers = (0:length(coef)-1);
    % Ridic fiecare element la toate puterile
    X = x_interp(:) .^ powers;
    % Inmultesc cu coeficientii
    y_interp = X * coef(:); 
end
