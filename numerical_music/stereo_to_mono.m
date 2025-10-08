function mono = stereo_to_mono(stereo)
  % Media valorilor
  mono = mean(stereo, 2);

  % Normalize
  mono = mono / max(abs(mono));
end
