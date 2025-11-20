# QuadratureProject
This repository contains a complete MATLAB project for automatic numerical integration. The project implements fixed-step and adaptive quadrature methods based on the composite trapezoidal rule.

# 📋Features
- ***Fixed-step automatic integrator*** Implemented using the composite trapezoidal rule with automatic refinement to meet a user-specified tolerance.

- ***Adaptive integrator with global error control*** Based on recursive subdivision of intervals, using a stack to store subinterval data, including previously computed function evaluations.

- ***Error verification*** For each test problem, the numerical result is compared with a highly accurate reference computed using MATLAB’s built-in integral function.

- ***Efficiency comparison*** Evaluation of the performance of all implemented algorithms with respect to accuracy and number of function evaluations.

- ***Degree of precision check*** Validation that the implemented formulas achieve the expected theoretical order.

- ***Benchmark tests*** Execution on all provided test integrals, with tabulated results and observations.

- ***Interval-refinement safeguard*** A control mechanism prevents excessive subdivision during the adaptive integration process.

- ***Use of struct for data management*** Adaptive integrator redesigned to store interval metadata inside structured variables.

- ***Gauss–Chebyshev quadrature integrator*** Implementation of an additional automatic integrator based on Gauss–Chebyshev formulas.
