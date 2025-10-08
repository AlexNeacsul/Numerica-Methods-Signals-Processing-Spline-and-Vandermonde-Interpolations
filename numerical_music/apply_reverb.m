function signal = apply_reverb(signal, impulse_response)
  % Transform din stereo in mono
  mono = stereo_to_mono(impulse_response);

  % Aplic efectul de reverb
  signal = fftconv(signal, mono);

  % Normalizez
  if max(abs(signal)) > 0
      signal = signal / max(abs(signal));
  end

  signal = signal(:);
end
