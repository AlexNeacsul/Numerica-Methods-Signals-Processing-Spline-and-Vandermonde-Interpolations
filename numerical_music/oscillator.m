function x = oscillator(freq, fs, dur, A, D, S, R)
    % Vector de timp
    t = 0:1/fs:dur;
    % Elimin ultimul element pentru a evita un punct in plus
    t(end) = [];
    
    % Generare semnal sinusoidal
    sine_wave = sin(2 * pi * freq * t);
    
    % Numarul total de esantioane
    total_samples = length(t);
    
    % Calculez numarul de esantioane
    attack_samples  = floor(A * fs);
    decay_samples   = floor(D * fs);
    release_samples = floor(R * fs);
    
    % Nu depasesc lungimea totala
    sustain_samples = total_samples - attack_samples - decay_samples - release_samples;
    sustain_samples = max(sustain_samples, 0);
    
    % Generare envelope pentru fiecare faza
    attack_env  = linspace(0, 1, attack_samples);
    decay_env   = linspace(1, S, decay_samples);
    sustain_env = ones(1, sustain_samples) * S;
    release_env = linspace(S, 0, release_samples);
    
    % Concatenare
    envelope = [attack_env, decay_env, sustain_env, release_env];
    
    x = sine_wave .* envelope;
    x = x';
end
