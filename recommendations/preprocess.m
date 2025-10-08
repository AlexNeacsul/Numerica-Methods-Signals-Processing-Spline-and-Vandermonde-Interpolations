function reduced_mat = preprocess(mat, min_reviews)
  % Verific cate recenzii sunt pe fiecare rand
  review_counts = sum(mat ~= 0, 2);

  % Verific care sunt randurile valide
  valid_rows = review_counts >= min_reviews;

  % Salvez doar randurile valide
  reduced_mat = mat(valid_rows, :);
end
