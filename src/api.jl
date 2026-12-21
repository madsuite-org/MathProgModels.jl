# Minimal API. Variables are ordered by their blocks: x is the concatenation of the
# variable blocks in `variables(m)`, and the constraint rows are the concatenation of the
# constraint blocks in `constraints(m)`. Oracles take the full x and write in place.

# model
"`variables(m)`: the tuple of variable blocks of `m`."
function variables end
"`constraints(m)`: the tuple of constraint blocks of `m`."
function constraints end
"`objectives(m)`: the tuple of objective terms of `m`; the objective is their sum."
function objectives end
"`x0(m)`: the starting point."
function x0 end

# sizes
"`nvar(v)`: number of variables in block `v`; `nvar(m)`: total over the model."
function nvar end
"""
`ncon(c)`: number of constraints in block `c`. For linear, quadratic, and nonlinear blocks
this is also the number of rows; for a block of cone constraints it is the number of cones.
"""
function ncon end
"`cone_dims(c)`: sizes of the cones in a cone constraint block, one entry per cone."
function cone_dims end
"`nnzj(c)`: number of nonzeros in the Jacobian of constraint block `c`."
function nnzj end
"`nnzh(b)`: number of nonzeros in the lower triangle of the Hessian of block `b`."
function nnzh end

nvar(m::AbstractMathProgModel) = sum(nvar, variables(m); init = 0)

# bounds
"`bounds(b)`: the bounds of a variable or constraint block."
function bounds end
"`lower(bd)`: the lower bound vector."
function lower end
"`upper(bd)`: the upper bound vector."
function upper end

# oracles
"`obj(o, x)`: value of objective term `o`; `obj(m, x)`: the full objective."
function obj end
"`grad!(o, x, g)`: gradient of objective term `o`, written to `g`."
function grad! end
"""
`cons!(c, x, cx)`: values of linear, quadratic, or nonlinear constraint block `c`, written to `cx`.
`cons!(c, i, x, F)`: value of the `i`-th cone in cone constraint block `c`, written to `F`
(a matrix for matrix cones); vectorization is left to the solver.
"""
function cons! end
"`jac_structure!(c, rows, cols)`: sparsity of the Jacobian of constraint block `c`."
function jac_structure! end
"`jac_coord!(c, x, vals)`: Jacobian values of constraint block `c`."
function jac_coord! end
"`hess_structure!(b, rows, cols)`: sparsity of the Hessian of block `b` (lower triangle)."
function hess_structure! end
"""
`hess_coord!(o, x, vals; obj_weight)`: Hessian values of objective term `o`, scaled by `obj_weight`.
`hess_coord!(c, x, y, vals)`: Hessian values of `Σᵢ yᵢ cᵢ(x)` for constraint block `c`.
"""
function hess_coord! end

obj(m::AbstractMathProgModel, x) = sum(o -> obj(o, x), objectives(m); init = zero(eltype(x)))
