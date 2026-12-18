module

public import OAI.NumberTheory.Beal.Klein.HeightExclusion
public import OAI.NumberTheory.Beal.Klein.Physical
public import OAI.NumberTheory.Beal.Klein.Geometry
public import OAI.NumberTheory.Beal.Klein.Initial
public import OAI.NumberTheory.Beal.Klein.Sieve
public import OAI.NumberTheory.Beal.Klein.Conclude
public import OAI.NumberTheory.Beal.Klein.Verify

@[expose] public section

/-!
# (3,4,7) after the height bound

-/

namespace OAI.NumberTheory.Beal.Klein

/-- No primitive solution to U⁴ + V³ = Z⁷ in nonzero signed integers
with height ≤ 2²⁴⁰. -/
theorem finite347 : HeightExclusion := by
  have := physicalTheory
  have := geometryTheory
  intro u v z eqn hu hv hz gcd ub vb zb
  exact Elimination.conclude Sieve.boxGoal (Initial.candidateGoal Sieve.siftGoal)
    Elimination.verified ⟨u, v, z, eqn, hu, hv, hz, gcd, ub, vb, zb⟩

end OAI.NumberTheory.Beal.Klein
