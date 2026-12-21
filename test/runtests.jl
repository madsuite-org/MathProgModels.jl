using MathProgModels, Test

# Minimal concrete types, defined here only to test class membership.
const T, S = Float64, Vector{Float64}
struct Cont   <: AbstractContinuousVariable{T,S,AbstractTwoSidedBounds{T,S}} end
struct Int_   <: AbstractIntegerVariable{T,S,AbstractTwoSidedBounds{T,S}} end
struct Lin    <: AbstractLinearConstraint{T,S,AbstractTwoSidedBounds{T,S}} end
struct Quad   <: AbstractQuadraticConstraint{T,S,AbstractUpperBounds{T,S}} end
struct Nonl   <: AbstractNonlinearConstraint{T,S,AbstractTwoSidedBounds{T,S}} end
struct Cone   <: AbstractConeConstraint{T,S} end
struct Compl  <: AbstractComplementarityConstraint{T,S} end
struct LinO   <: AbstractLinearObjective{T,S} end
struct QuadO  <: AbstractQuadraticObjective{T,S} end
struct NonlO  <: AbstractNonlinearObjective{T,S} end
struct LSO    <: AbstractLeastSquaresObjective{T,S} end

M(V, C, O) = AbstractMathProgModel{T,S,V,C,O}

@testset "canonical classes" begin
    lp    = M(Tuple{Cont}, Tuple{Lin}, Tuple{LinO})
    qp    = M(Tuple{Cont}, Tuple{Lin}, Tuple{LinO,QuadO})
    qcqp  = M(Tuple{Cont}, Tuple{Lin,Quad}, Tuple{QuadO})
    socp  = M(Tuple{Cont}, Tuple{Lin,Cone}, Tuple{LinO})
    nlp   = M(Tuple{Cont}, Tuple{Lin,Nonl}, Tuple{NonlO})
    nls   = M(Tuple{Cont}, Tuple{Nonl}, Tuple{LSO})
    mpcc  = M(Tuple{Cont}, Tuple{Nonl,Compl}, Tuple{NonlO})
    mcp   = M(Tuple{Cont}, Tuple{Compl}, Tuple{})
    milp  = M(Tuple{Cont,Int_}, Tuple{Lin}, Tuple{LinO})
    minlp = M(Tuple{Cont,Int_}, Tuple{Nonl}, Tuple{NonlO})

    @test lp <: AbstractLP && lp <: AbstractQP && lp <: AbstractNLP && lp <: AbstractMILP
    @test qp <: AbstractQP && !(qp <: AbstractLP)
    @test qcqp <: AbstractQCQP && !(qcqp <: AbstractQP)
    @test socp <: AbstractConicProgram && !(socp <: AbstractNLP)
    @test nlp <: AbstractNLP && !(nlp <: AbstractQCQP)
    @test nls <: AbstractNLS && !(nls <: AbstractNLP)
    @test mpcc <: AbstractMPCC && !(mpcc <: AbstractNLP) && !(mpcc <: AbstractLPCC)
    lpcc  = M(Tuple{Cont}, Tuple{Lin,Compl}, Tuple{LinO})
    @test lpcc <: AbstractLPCC && lpcc <: AbstractMPCC && !(lpcc <: AbstractLP)
    @test lp <: AbstractLPCC
    @test mcp <: AbstractMCP && mcp <: AbstractMPCC && !(mpcc <: AbstractMCP)
    @test milp <: AbstractMILP && !(milp <: AbstractLP)
    @test minlp <: AbstractMINLP && !(minlp <: AbstractNLP) && !(minlp <: AbstractMILP)
end

@testset "T and S parameters" begin
    lp = M(Tuple{Cont}, Tuple{Lin}, Tuple{LinO})
    @test lp <: AbstractLP{Float64,Vector{Float64}}
    @test !(lp <: AbstractLP{Float32,Vector{Float32}})
    @test !(lp <: AbstractLP{Float64,Vector{Float32}})
    f(::Type{<:AbstractNLP{T,S}}) where {T,S} = (T, S)
    @test f(lp) == (Float64, Vector{Float64})
end

# A tiny concrete LP to exercise the API: min x1 + 2x2 s.t. 0 ≤ x1 + x2 ≤ 1, 0 ≤ x ≤ 1.
struct Box <: AbstractTwoSidedBounds{T,S}; l::S; u::S end
struct XV <: AbstractContinuousVariable{T,S,Box}; bd::Box end
struct Row <: AbstractLinearConstraint{T,S,Box}; bd::Box end
struct C <: AbstractLinearObjective{T,S}; c::S end
struct ToyLP <: AbstractMathProgModel{T,S,Tuple{XV},Tuple{Row},Tuple{C}}
    v::Tuple{XV}; c::Tuple{Row}; o::Tuple{C}
end
MathProgModels.variables(m::ToyLP) = m.v
MathProgModels.constraints(m::ToyLP) = m.c
MathProgModels.objectives(m::ToyLP) = m.o
MathProgModels.nvar(v::XV) = length(v.bd.l)
MathProgModels.ncon(r::Row) = length(r.bd.l)
MathProgModels.obj(o::C, x) = o.c' * x

@testset "API" begin
    m = ToyLP((XV(Box([0.0, 0.0], [1.0, 1.0])),), (Row(Box([0.0], [1.0])),), (C([1.0, 2.0]),))
    @test m isa AbstractLP{Float64,Vector{Float64}}
    @test nvar(m) == 2 && ncon(only(constraints(m))) == 1
    @test obj(m, [1.0, 1.0]) == 3.0
end
