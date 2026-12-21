module MathProgModels

"""
    AbstractBounds{T,S}

Abstract type for the bounds attached to a variable block or a constraint block
(for example no bounds, lower bounds only, upper bounds only, or lower and upper bounds).
"""
abstract type AbstractBounds{T,S} end

"""
    AbstractNoBounds{T,S} <: AbstractBounds{T,S}

Abstract type for unbounded entries.
"""
abstract type AbstractNoBounds{T,S} <: AbstractBounds{T,S} end

"""
    AbstractLowerBounds{T,S} <: AbstractBounds{T,S}

Abstract type for lower bounds only: `l ≤ z`.
"""
abstract type AbstractLowerBounds{T,S} <: AbstractBounds{T,S} end

"""
    AbstractUpperBounds{T,S} <: AbstractBounds{T,S}

Abstract type for upper bounds only: `z ≤ u`.
"""
abstract type AbstractUpperBounds{T,S} <: AbstractBounds{T,S} end

"""
    AbstractTwoSidedBounds{T,S} <: AbstractBounds{T,S}

Abstract type for lower and upper bounds: `l ≤ z ≤ u`.
"""
abstract type AbstractTwoSidedBounds{T,S} <: AbstractBounds{T,S} end

"""
    AbstractFixedBounds{T,S} <: AbstractBounds{T,S}

Abstract type for fixed values: `z = v`.
"""
abstract type AbstractFixedBounds{T,S} <: AbstractBounds{T,S} end

"""
    AbstractVariable{T,S}

Abstract type for a block of variables: a set of variables together with the domain they lie in
(for example continuous with bounds, integer, binary, or a cone).
"""
abstract type AbstractVariable{T,S} end

"""
    AbstractContinuousVariable{T,S,BD<:AbstractBounds} <: AbstractVariable{T,S}

Abstract type for a block of continuous variables with bounds of kind `BD`.
"""
abstract type AbstractContinuousVariable{T,S,BD<:AbstractBounds} <: AbstractVariable{T,S} end

"""
    AbstractIntegerVariable{T,S,BD<:AbstractBounds} <: AbstractVariable{T,S}

Abstract type for a block of integer variables with bounds of kind `BD`.
"""
abstract type AbstractIntegerVariable{T,S,BD<:AbstractBounds} <: AbstractVariable{T,S} end

"""
    AbstractBinaryVariable{T,S} <: AbstractVariable{T,S}

Abstract type for a block of binary variables.
"""
abstract type AbstractBinaryVariable{T,S} <: AbstractVariable{T,S} end

"""
    AbstractConeVariable{T,S} <: AbstractVariable{T,S}

Abstract type for a block of variables constrained to lie in a cone.
"""
abstract type AbstractConeVariable{T,S} <: AbstractVariable{T,S} end

"""
    AbstractConstraint{T,S}

Abstract type for a block of constraints.
"""
abstract type AbstractConstraint{T,S} end

"""
    AbstractLinearConstraint{T,S,BD<:AbstractBounds} <: AbstractConstraint{T,S}

Abstract type for a block of linear constraints `A x` with bounds of kind `BD`.
"""
abstract type AbstractLinearConstraint{T,S,BD<:AbstractBounds} <: AbstractConstraint{T,S} end

"""
    AbstractQuadraticConstraint{T,S,BD<:AbstractBounds} <: AbstractConstraint{T,S}

Abstract type for a block of quadratic constraints with bounds of kind `BD`.
"""
abstract type AbstractQuadraticConstraint{T,S,BD<:AbstractBounds} <: AbstractConstraint{T,S} end

"""
    AbstractNonlinearConstraint{T,S,BD<:AbstractBounds} <: AbstractConstraint{T,S}

Abstract type for a block of nonlinear constraints `c(x)` with bounds of kind `BD`.
"""
abstract type AbstractNonlinearConstraint{T,S,BD<:AbstractBounds} <: AbstractConstraint{T,S} end

"""
    AbstractConeConstraint{T,S} <: AbstractConstraint{T,S}

Abstract type for a block of constraints requiring a function of `x` to lie in a cone.
"""
abstract type AbstractConeConstraint{T,S} <: AbstractConstraint{T,S} end

"""
    AbstractComplementarityConstraint{T,S} <: AbstractConstraint{T,S}

Abstract type for a block of complementarity constraints `0 ≤ F(x) ⟂ G(x) ≥ 0`.
"""
abstract type AbstractComplementarityConstraint{T,S} <: AbstractConstraint{T,S} end

"""
    AbstractObjective{T,S}

Abstract type for a term of the objective. The objective of a model is the sum of its terms.
"""
abstract type AbstractObjective{T,S} end

"""
    AbstractLinearObjective{T,S} <: AbstractObjective{T,S}

Abstract type for a linear objective term `cᵀx`.
"""
abstract type AbstractLinearObjective{T,S} <: AbstractObjective{T,S} end

"""
    AbstractQuadraticObjective{T,S} <: AbstractObjective{T,S}

Abstract type for a quadratic objective term `½ xᵀQx`.
"""
abstract type AbstractQuadraticObjective{T,S} <: AbstractObjective{T,S} end

"""
    AbstractNonlinearObjective{T,S} <: AbstractObjective{T,S}

Abstract type for a nonlinear objective term `f(x)`.
"""
abstract type AbstractNonlinearObjective{T,S} <: AbstractObjective{T,S} end

"""
    AbstractLeastSquaresObjective{T,S} <: AbstractObjective{T,S}

Abstract type for a least-squares objective term `½ ‖F(x)‖²`.
"""
abstract type AbstractLeastSquaresObjective{T,S} <: AbstractObjective{T,S} end

"""
    AbstractMathProgModel{T,S,V,C,O}

Abstract type for mathematical programming models.

- `T`: element type.
- `S`: vector type.
- `V`: tuple type of the variable blocks.
- `C`: tuple type of the constraint blocks.
- `O`: tuple type of the objective terms; the objective is their sum. An empty tuple means no objective
  (for example a complementarity problem).
"""
abstract type AbstractMathProgModel{T,S,V<:Tuple{Vararg{AbstractVariable}},C<:Tuple{Vararg{AbstractConstraint}},O<:Tuple{Vararg{AbstractObjective}}} end

include("canonical.jl")
include("api.jl")

export AbstractMathProgModel, AbstractVariable, AbstractBounds,
    AbstractNoBounds, AbstractLowerBounds, AbstractUpperBounds, AbstractTwoSidedBounds, AbstractFixedBounds,
    AbstractContinuousVariable, AbstractIntegerVariable, AbstractBinaryVariable,
    AbstractConeVariable,
    AbstractConstraint, AbstractLinearConstraint, AbstractQuadraticConstraint, AbstractNonlinearConstraint,
    AbstractConeConstraint, AbstractComplementarityConstraint,
    AbstractObjective, AbstractLinearObjective, AbstractQuadraticObjective, AbstractNonlinearObjective,
    AbstractLeastSquaresObjective,
    AbstractLP, AbstractQP, AbstractQCQP, AbstractConicProgram, AbstractNLP, AbstractNLS,
    AbstractLPCC, AbstractMPCC, AbstractMCP, AbstractMILP, AbstractMIQP, AbstractMICP, AbstractMINLP,
    variables, constraints, objectives, x0, nvar, ncon, cone_dims, nnzj, nnzh, bounds, lower, upper,
    obj, grad!, cons!, jac_structure!, jac_coord!, hess_structure!, hess_coord!

end
