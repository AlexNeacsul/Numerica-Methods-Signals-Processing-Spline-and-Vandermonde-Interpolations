function signal = high_pass(x, fs, cutoff_freq)
  x = x(:);
  N = length(x);
  X = fft(x);

  % Centrez in 0 vectorul de frecvente
  f = (-N/2:N/2 - 1) * fs / N;

  % Fac masca sa fie simetrica
  mask = double(abs(f) > cutoff_freq);

  % Aplic masca
  X_shifted = fftshift(X);
  X_filt = X_shifted .* mask(:);
  X_filt = ifftshift(X_filt);

  % Inversez pentru a obtine semnalul filtrat si normalizez
  signal = ifft(X_filt);
  signal = signal / max(abs(signal));
end
