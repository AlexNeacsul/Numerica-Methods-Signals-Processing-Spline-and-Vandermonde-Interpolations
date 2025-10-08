function recoms = recommendations(path, liked_theme, num_recoms, min_reviews, num_features)
  % TODO: Get the best `num_recoms` recommandations similar with 'liked_theme'.

  % Citesc matricea
  mat = read_mat(path);

  % Preprocesez matricea
  mat = preprocess(mat, min_reviews);

  [~, ~, V] = svds(mat, num_features);

  N = size(V, 1);
  S = zeros(N, 1);

  for i = 1:N
    if i == liked_theme
      S(i) = -Inf;
    else
      S(i) = cosine_similarity(V(liked_theme, :)', V(i, :)');
    end
  end

  % Sortez similaritatile
  [~, sorted_indices] = sort(S, 'descend');
  recoms = sorted_indices(1:num_recoms)';
end
