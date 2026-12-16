/- Arithmetic descent for three cubes. Legendre is a hypothesis.
The argument over the quadratic field uses integer coordinates after clearing denominators.
Companion to the note by Wojciech Piotrowicz, dj Vojtex, Poland. Lean 4.22.0.
-/
set_option maxHeartbeats 3200000
set_option maxRecDepth 8192
open Lean.Grind
namespace Coordinates.ThreeCubes
def Legendre : Prop := ∀ u v w : Int,
   w ≠ 0 → u^3+v^3 = 2*w^3 → u=w ∧ v=w
def R (a b : Int) := a^3-9*a*b^2
def I (a b : Int) := a^2*b-b^3
theorem sqge (w : Int) : 0 ≤ w*w := by
   by_cases h : w ≥ 0
   · exact Int.mul_nonneg h h
   · have k : -w ≥ 0 := by omega
     have g := Int.mul_nonneg k k
     rw [Int.neg_mul_neg] at g
     exact g
theorem cubepair (b d : Int) (h : b^3+d^3=0) : b+d=0 := by
   apply Classical.byContradiction
   intro hn
   have h1 : (b+d)*((b+d)^2+3*(b-d)^2)=0 := by grind
   have h2 := Int.mul_eq_zero.mp h1
   have h3 := sqge (b+d)
   have h4 := sqge (b-d)
   have m : (b+d)^2 = (b+d)*(b+d) := by grind
   have n : (b-d)^2 = (b-d)*(b-d) := by grind
   have h5 : (b+d)*(b+d)=0 := by omega
   have h6 := Int.mul_eq_zero.mp h5
   omega
theorem chord (a b c d t : Int) :
    (a+b*t)^3 + (c+d*t)^3 =
    R a b + R c d + 3*t*(I a b+I c d) +
    (t^2+3)*((b^3+d^3)*t + 3*(a*b^2+c*d^2)) := by
   unfold R I
   grind
theorem chordH (a b c d z t e : Int)
    (r : R a b + R c d = 2*z^3) (i : I a b + I c d=0)
    (h : (b^3+d^3)*t + 3*(a*b^2+c*d^2)*e=0) :
    (a*e+b*t)^3+(c*e+d*t)^3=2*(z*e)^3 := by
   have aux : (a*e+b*t)^3+(c*e+d*t)^3 =
      e^3*(R a b + R c d)+3*t*e^2*(I a b+I c d)+
      (t^2+3*e^2)*((b^3+d^3)*t + 3*(a*b^2+c*d^2)*e) := by
      unfold R I
      grind
   rw [r,i,h] at aux
   grind
theorem line (L : Legendre) (a b c d z : Int) (nz : z≠0)
    (r : R a b + R c d = 2*z^3) (i : I a b + I c d=0)
    (u : b+d≠0) : a*d-b*c + z*(b-d)=0 := by
   let e := b^3+d^3
   let t := -(3*(a*b^2+c*d^2))
   have he : e≠0 := fun h => u (cubepair b d h)
   have eq := chordH a b c d z t e r i (by unfold t e; grind)
   have h1 := L _ _ _ (by exact Int.mul_ne_zero nz he) eq
   have h2 : (a*d-b*c+z*(b-d))*e=0 := by grind
   exact (Int.mul_eq_zero.mp h2).resolve_right he

theorem rotR (a b : Int) : R (-a-3*b) (a-b) = 8*R a b := by unfold R; grind
theorem rotI (a b : Int) : I (-a-3*b) (a-b) = 8*I a b := by unfold I; grind
theorem rotR2 (a b : Int) : R (-a+3*b) (-a-b) = 8*R a b := by unfold R; grind
theorem rotI2 (a b : Int) : I (-a+3*b) (-a-b) = 8*I a b := by unfold I; grind
theorem rotLine (L : Legendre) (a b c d z : Int) (nz : z≠0)
    (r : R a b + R c d = 2*z^3) (i : I a b + I c d=0)
    (u : a+c-(b+d)≠0) : 2*(a*d-b*c) + z*((a-c)-(b-d))=0 := by
   have h := line L (-a-3*b) (a-b) (-c-3*d) (c-d) (2*z) (by omega)
       (by rw [rotR,rotR]; grind) (by rw [rotI,rotI]; omega) (by omega)
   grind
theorem rotLine2 (L : Legendre) (a b c d z : Int) (nz : z≠0)
    (r : R a b + R c d = 2*z^3) (i : I a b + I c d=0)
    (u : a+c+(b+d)≠0) : 2*(a*d-b*c) - z*((a-c)+(b-d))=0 := by
   have h := line L (-a+3*b) (-a-b) (-c+3*d) (-c-d) (2*z) (by omega)
       (by rw [rotR2,rotR2]; grind) (by rw [rotI2,rotI2]; omega) (by omega)
   grind
theorem realSum (L : Legendre) (a b c d z : Int) (nz : z≠0)
    (r : R a b + R c d = 2*z^3) (i : I a b + I c d=0)
    (u : b+d=0) : R a b=z^3 ∧ I a b=0 := by
   have hd : d = -b := by omega
   subst d
   have ns : a+c ≠ 0 := by
      intro h
      have m : c = -a := by omega
      subst c
      unfold R at r
      have t : z*z*z=0 := by grind
      have q := Int.mul_eq_zero.mp t
      have q1 : z*z=0 := q.resolve_right nz
      exact nz ((Int.mul_eq_zero.mp q1).resolve_right nz)
   by_cases zero : b=0
   · subst b
     unfold R at r
     have g := L a c z nz (by grind)
     unfold R I
     grind
   have h := rotLine L a b c (-b) z nz r i (by omega)
   unfold R I at *
   have m : b*(a-c)*(a+c)=0 := by grind
   have eq : a-c=0 := (Int.mul_eq_zero.mp ((Int.mul_eq_zero.mp m).resolve_right ns)).resolve_left zero
   have ac : c=a := by omega
   subst c
   have h1 : b*(2*a+z)=0 := by grind
   have h2 := (Int.mul_eq_zero.mp h1).resolve_left zero
   have nza : a≠0 := by omega
   have h3 : a*(a^2-b^2)=0 := by grind
   have h4 := (Int.mul_eq_zero.mp h3).resolve_left nza
   grind

theorem extension (L : Legendre) (a b c d z : Int) (nz : z≠0)
    (r : R a b + R c d = 2*z^3) (i : I a b + I c d=0) :
    R a b=z^3 ∧ I a b=0 ∧ R c d=z^3 ∧ I c d=0 := by
   by_cases h : b+d=0
   · have q := realSum L a b c d z nz r i h
     omega
   by_cases h1 : a+c-(b+d)=0
   · have q := realSum L (-a-3*b) (a-b) (-c-3*d) (c-d) (2*z) (by omega)
       (by rw [rotR,rotR]; grind) (by rw [rotI,rotI]; omega) (by omega)
     rw [rotR,rotI] at q
     have p : (2*z)^3=8*z^3 := by grind
     omega
   by_cases h2 : a+c+(b+d)=0
   · have q := realSum L (-a+3*b) (-a-b) (-c+3*d) (-c-d) (2*z) (by omega)
       (by rw [rotR2,rotR2]; grind) (by rw [rotI2,rotI2]; omega) (by omega)
     rw [rotR2,rotI2] at q
     have p : (2*z)^3=8*z^3 := by grind
     omega
   have e := line L a b c d z nz r i h
   have e1 := rotLine L a b c d z nz r i h1
   have e2 := rotLine2 L a b c d z nz r i h2
   have v : z*(a-c)=0 := by grind
   have w : z*(b-d)=0 := by grind
   have p := (Int.mul_eq_zero.mp v).resolve_left nz
   have q := (Int.mul_eq_zero.mp w).resolve_left nz
   have u : a=c := by omega
   have t : b=d := by omega
   subst c
   subst d
   omega
theorem impossible (L : Legendre) (a b c d z u v : Int) (nz : z≠0)
    (ra : R a b = z^3-u) (ia : 3*I a b = -v)
    (rc : R c d = z^3+u) (ic : 3*I c d = v) (unit : u≠0 ∨ v≠0) : False := by
   have h := extension L a b c d z nz (by omega) (by omega)
   omega
theorem signs (h : Nat) : ((-1 : Int)^(2*h+1), (0:Int)^(2*h+1),(1:Int)^(2*h+1))=(-1,0,1) := by
   have neg : (-1:Int)^(2*h)=1 := by
      induction h with
      | zero => rfl
      | succ h ih =>
        rw [show 2*h.succ = (2*h+1)+1 by omega, Int.pow_succ, Int.pow_succ, ih]
        decide
   rw [Int.pow_succ, neg, Int.pow_succ (0:Int), Int.one_pow]
   simp
end Coordinates.ThreeCubes

#print axioms Coordinates.ThreeCubes.sqge
#print axioms Coordinates.ThreeCubes.cubepair
#print axioms Coordinates.ThreeCubes.chord
#print axioms Coordinates.ThreeCubes.chordH
#print axioms Coordinates.ThreeCubes.line
#print axioms Coordinates.ThreeCubes.rotR
#print axioms Coordinates.ThreeCubes.rotI
#print axioms Coordinates.ThreeCubes.rotR2
#print axioms Coordinates.ThreeCubes.rotI2
#print axioms Coordinates.ThreeCubes.rotLine
#print axioms Coordinates.ThreeCubes.rotLine2
#print axioms Coordinates.ThreeCubes.realSum
#print axioms Coordinates.ThreeCubes.extension
#print axioms Coordinates.ThreeCubes.impossible
#print axioms Coordinates.ThreeCubes.signs
