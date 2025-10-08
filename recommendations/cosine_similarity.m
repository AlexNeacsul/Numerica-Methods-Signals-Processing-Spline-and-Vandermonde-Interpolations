function similarity = cosine_similarity(A, B)
  % TODO: Compute the cosine similarity between two column vectors.
  % Daca macar o norma e zeroa atunci similiaritatea e 0
  if norm(A) == 0 || norm(B) == 0
      similarity = 0;
  else
      similarity = (A' * B) / (norm(A) * norm(B));
  end
end
