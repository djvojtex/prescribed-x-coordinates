/- Arithmetic checks for four squares. The group theory of elliptic curves is external.
Residues and point counts below are exact.
Companion to the note by Wojciech Piotrowicz, dj Vojtex, Poland. Lean 4.22.0.
-/
set_option maxHeartbeats 3200000
set_option maxRecDepth 8192
open Lean.Grind
namespace Coordinates.FourSquares
def squareMod (n r : Nat) : Bool :=
   (List.range n).any (fun x => (x*x)%n==r%n)
def possibleTwo (u v : Nat) : Bool :=
   (u%3==0 && v%3==0) ||
   !(squareMod 3 ((2*u^2+2*v^2)*(u^2+v^2)))
theorem excludeTwo :
   (List.range 3).all (fun u => (List.range 3).all (possibleTwo u))=true := by decide
theorem forbid (u v : Int) :
   (2*u^2-v^2)*(u^2-32*v^2) = -(u^2+v^2)^2 +
   3*(u^4-21*u^2*v^2+11*v^4) := by grind
theorem image {R : Type} [CommRing R] (t a h j k l : R)
    (r : h^2=a*(t-8)) (s : j^2=a*(t-1))
    (p : k^2=a*(t+1)) (q : l^2=a*(t+8)) :
    (t*h*j*k*l)^2 = (a^2)^2*t^2*(t^2-1)*(t^2-64) := by
   have e : (t*h*j*k*l)^2=t^2*h^2*j^2*k^2*l^2 := by grind
   rw [e,r,s,p,q]
   grind
theorem normalization (u v : Int) :
   (2*u^2)*(2*u^2-v^2)*(2*u^2-64*v^2) =
     (2*u)^2*((2*u^2-v^2)*(u^2-32*v^2)) := by grind
def squares16 : List Nat := [0,1,4,9]
theorem squares : (List.range 16).all (fun x => squares16.contains (x*x%16))=true := by decide
def possible (d x y : Nat) : Bool :=
   squares16.any (fun m => x%16==(y+d*m)%16) &&
   squares16.any (fun m => x%16==(d*m)%16)
def both (d : Nat) : Bool :=
   squares16.any (fun x => squares16.any (fun y =>
      (x%2==1 || y%2==1) && possible d x y))
theorem filter : [1,3,7,5,15,13,9,11].filter both = [1,7,15,9] := by decide
def count (p : Nat) : Nat := 1 + ((List.range p).map (fun x =>
    ((List.range p).filter (fun y =>
         (x^3 + 64*x)%p == (y^2+65*x^2)%p)).length)).sum
theorem reductionFive : count 5=8 := by decide
theorem reductionEleven : count 11=8 := by decide
theorem good : (64*63%5,64*63%11) = (2,6) := by decide
theorem boundary : (List.range 7).all (fun h => h%7==0 || h^2%7!=0)=true := by decide
theorem classes : ((0-1:Int),(1-0)*(1-64:Int),(64-1:Int)) = (-1,-7*3^2,7*3^2) := by decide
theorem rank (n : Nat) (h : 4*2^n ≤ 4) : n=0 := by
   cases n with
   | zero => rfl
   | succ k =>
      have t : 2^1 ≤ 2^k.succ := Nat.pow_le_pow_right (by decide) (Nat.succ_pos k)
      omega

theorem signedResidues :
   [1,3,7,21,-1,-3,-7,-21].map (fun d : Int => (d%16).toNat)=[1,3,7,5,15,13,9,11] := by decide
theorem noRootSeven (u v : Int) (h : u^2=7*v^2) :
    u % 7 = 0 ∧ v % 7 = 0 := by
   have div (n : Int) (h0 : n^2%7=0) : n%7=0 := by
      have hh : (n%7)*(n%7)%7=0 := by
        rw [← Int.mul_emod, show n*n=n^2 by grind]
        exact h0
      have e : n%7=0 ∨ n%7=1 ∨ n%7=2 ∨ n%7=3 ∨ n%7=4 ∨ n%7=5 ∨ n%7=6 := by omega
      rcases e with g|g|g|g|g|g|g
      · exact g
      all_goals rw [g] at hh
      all_goals contradiction
   have hu := div u (by omega)
   have m : u=7*(u/7) := by omega
   have hv : v^2=7*(u/7)^2 := by
      have r : u^2=(7*(u/7))^2 := congrArg (fun x : Int => x^2) m
      grind
   exact ⟨hu, div v (by omega)⟩
end Coordinates.FourSquares

#print axioms Coordinates.FourSquares.excludeTwo
#print axioms Coordinates.FourSquares.forbid
#print axioms Coordinates.FourSquares.image
#print axioms Coordinates.FourSquares.normalization
#print axioms Coordinates.FourSquares.squares
#print axioms Coordinates.FourSquares.filter
#print axioms Coordinates.FourSquares.reductionFive
#print axioms Coordinates.FourSquares.reductionEleven
#print axioms Coordinates.FourSquares.good
#print axioms Coordinates.FourSquares.boundary
#print axioms Coordinates.FourSquares.classes
#print axioms Coordinates.FourSquares.rank
#print axioms Coordinates.FourSquares.signedResidues
#print axioms Coordinates.FourSquares.noRootSeven
