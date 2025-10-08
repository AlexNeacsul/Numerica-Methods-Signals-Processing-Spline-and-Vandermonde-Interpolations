function [S f t] = spectrogram(signal, fs, window_size)
    % Obin dimensiunea semnalului
    N = length(signal);
    
    % Calculez numarul de ferestre
    num_windows = floor(N / window_size);
    
    % Dimensiunea FFT (de două ori dimensiunea ferestrei)
    fft_size = 2 * window_size;
    
    % Inițializez matricea spectrograma
    S = zeros(fft_size / 2, num_windows);
    
    w = hanning(window_size);
    
    % Parcurg fiecare fereastra
    for i = 1:num_windows
        start_index = (i - 1) * window_size + 1;
        end_index = start_index + window_size - 1;
        
        % Extrag fereastra curenta
        windowed_signal = signal(start_index:end_index) .* w;
        
        % Calculez FFT-ul
        fft_result = fft(windowed_signal, fft_size);
        
        % Pastreaza doar partea pozitiva
        S(:, i) = abs(fft_result(1:fft_size / 2));
    end
    
    % Vectorul de frecvente
    f = (0:fft_size / 2 - 1)' * fs / fft_size;
    
    % Vectorul de timp
    t = ((0:num_windows - 1) * window_size)' / fs;
end
