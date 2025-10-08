function coef = vandermonde(x, y)
    % x = [x0, x1, ..., xn]'
    % y = [y0, y1, ..., yn]'
    % coef = [a0, a1, a2, ..., an]'

    % TODO: Calculate the Vandermonde coefficients
    % Vectorul de puteri
    powers = 0:length(x)-1;
    % Ridic elementele la toate puterile
    V = x(:) .^ powers;
    % Rezolv sistemul
    coef = V \ y(:);

endfunction
