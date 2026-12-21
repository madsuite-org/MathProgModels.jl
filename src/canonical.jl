# Canonical problem classes. These are aliases for dispatch; a concrete model belongs to a
# class when its variable, constraint, and objective tuples fit the class's element types.

_model(T, S, V, C, O) =
    AbstractMathProgModel{T,S,<:Tuple{Vararg{V}},<:Tuple{Vararg{C}},<:Tuple{Vararg{O}}}

_cont(T, S)   = AbstractContinuousVariable{T,S}
_disc(T, S)   = Union{AbstractIntegerVariable{T,S},AbstractBinaryVariable{T,S}}
_conev(T, S)  = AbstractConeVariable{T,S}
_lin(T, S)    = AbstractLinearConstraint{T,S}
_quad(T, S)   = AbstractQuadraticConstraint{T,S}
_smooth(T, S) = Union{AbstractLinearConstraint{T,S},AbstractQuadraticConstraint{T,S},AbstractNonlinearConstraint{T,S}}
_cone(T, S)   = AbstractConeConstraint{T,S}
_compl(T, S)  = AbstractComplementarityConstraint{T,S}
_lino(T, S)   = AbstractLinearObjective{T,S}
_quado(T, S)  = Union{AbstractLinearObjective{T,S},AbstractQuadraticObjective{T,S}}
_smootho(T, S) = Union{AbstractLinearObjective{T,S},AbstractQuadraticObjective{T,S},AbstractNonlinearObjective{T,S}}

"Linear program: linear objective, linear constraints, continuous variables."
const AbstractLP{T,S} = _model(T, S, _cont(T, S), _lin(T, S), _lino(T, S))

"Quadratic program: quadratic objective, linear constraints."
const AbstractQP{T,S} = _model(T, S, _cont(T, S), _lin(T, S), _quado(T, S))

"Quadratically constrained quadratic program."
const AbstractQCQP{T,S} = _model(T, S, _cont(T, S), Union{_lin(T, S),_quad(T, S)}, _quado(T, S))

"Conic program: linear objective, linear and cone constraints, continuous or cone variables."
const AbstractConicProgram{T,S} =
    _model(T, S, Union{_cont(T, S),_conev(T, S)}, Union{_lin(T, S),_cone(T, S)}, _lino(T, S))

"Nonlinear program."
const AbstractNLP{T,S} = _model(T, S, _cont(T, S), _smooth(T, S), _smootho(T, S))

"Nonlinear least-squares problem."
const AbstractNLS{T,S} = _model(T, S, _cont(T, S), _smooth(T, S), AbstractLeastSquaresObjective{T,S})

"Linear program with complementarity constraints."
const AbstractLPCC{T,S} = _model(T, S, _cont(T, S), Union{_lin(T, S),_compl(T, S)}, _lino(T, S))

"Mathematical program with complementarity constraints."
const AbstractMPCC{T,S} = _model(T, S, _cont(T, S), Union{_smooth(T, S),_compl(T, S)}, _smootho(T, S))

"Mixed complementarity problem: complementarity constraints and no objective."
const AbstractMCP{T,S} = AbstractMathProgModel{T,S,<:Tuple{Vararg{_cont(T, S)}},
    <:Tuple{Vararg{Union{_lin(T, S),_compl(T, S)}}},Tuple{}}

"Mixed-integer linear program."
const AbstractMILP{T,S} = _model(T, S, Union{_cont(T, S),_disc(T, S)}, _lin(T, S), _lino(T, S))

"Mixed-integer quadratic program."
const AbstractMIQP{T,S} = _model(T, S, Union{_cont(T, S),_disc(T, S)}, _lin(T, S), _quado(T, S))

"Mixed-integer conic program."
const AbstractMICP{T,S} =
    _model(T, S, Union{_cont(T, S),_disc(T, S),_conev(T, S)}, Union{_lin(T, S),_cone(T, S)}, _lino(T, S))

"Mixed-integer nonlinear program."
const AbstractMINLP{T,S} = _model(T, S, Union{_cont(T, S),_disc(T, S)}, _smooth(T, S), _smootho(T, S))
