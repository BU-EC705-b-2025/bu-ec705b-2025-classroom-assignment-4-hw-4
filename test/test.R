test = function(w_init, L, A, tau, sigma, update_ratio, tol, w_correct) {
  # Solve for wages using both methods
  w_fixed_point = solve_w_fixed_point(w_init, L, A, tau, sigma, update_ratio, tol)
  w_nonlinear = solve_w_nonlinear(w_init, L, A, tau, sigma)
  
  # Check correctness
  fixed_point_correct = isTRUE(all.equal(w_fixed_point, w_correct, tolerance = 2 * tol))
  nonlinear_correct = isTRUE(all.equal(w_nonlinear, w_correct, tolerance = 2 * tol))
  cat("Fixed point test: ", ifelse(fixed_point_correct, "Passed.", "Failed"), "\n")
  cat("Nonlinear test: ", ifelse(nonlinear_correct, "Passed.", "Failed"), "\n")
}

test(W_INIT, L, A, TAU, SIGMA, UPDATE_RATIO, TOL, W_CORRECT)
