/-
Copyright 2026 The Formal Conjectures Authors.

Licensed under the Apache License, Version 2.0 (the "License");
you may not use this file except in compliance with the License.
You may obtain a copy of the License at

    https://www.apache.org/licenses/LICENSE-2.0

Unless required by applicable law or agreed to in writing, software
distributed under the License is distributed on an "AS IS" BASIS,
WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
See the License for the specific language governing permissions and
limitations under the License.
-/
import Prereqs.ForMathlib.Algebra.GCDMonoid.Finset
import Prereqs.ForMathlib.Algebra.Group.Action.Pointwise.Set.Basic
import Prereqs.ForMathlib.Algebra.Group.Indicator
import Prereqs.ForMathlib.Algebra.Order.Group.Pointwise.Interval
import Prereqs.ForMathlib.Algebra.Polynomial.Algebra
import Prereqs.ForMathlib.Algebra.Polynomial.Basic
import Prereqs.ForMathlib.Algebra.Polynomial.HasseDeriv
import Prereqs.ForMathlib.AlgebraicGeometry.ProjectiveSpace
import Prereqs.ForMathlib.AlgebraicGeometry.VectorBundle
import Prereqs.ForMathlib.Analysis.Asymptotics.Basic
import Prereqs.ForMathlib.Analysis.HasGaps
import Prereqs.ForMathlib.Analysis.SpecialFunctions.Log.Basic
import Prereqs.ForMathlib.Analysis.SpecialFunctions.NthRoot
import Prereqs.ForMathlib.Combinatorics.AP.Basic
import Prereqs.ForMathlib.Combinatorics.Additive.Basis
import Prereqs.ForMathlib.Combinatorics.Additive.Convolution
import Prereqs.ForMathlib.Combinatorics.Basic
import Prereqs.ForMathlib.Combinatorics.Ramsey
import Prereqs.ForMathlib.Combinatorics.SimpleGraph.Balanced
import Prereqs.ForMathlib.Combinatorics.SimpleGraph.Coloring
import Prereqs.ForMathlib.Combinatorics.SimpleGraph.DiamExtra
import Prereqs.ForMathlib.Combinatorics.SimpleGraph.GraphConjectures.Definitions
import Prereqs.ForMathlib.Combinatorics.SimpleGraph.GraphConjectures.Domination
import Prereqs.ForMathlib.Combinatorics.SimpleGraph.GraphConjectures.Invariants
import Prereqs.ForMathlib.Computability.Encoding
import Prereqs.ForMathlib.Computability.TuringMachine.BusyBeavers
import Prereqs.ForMathlib.Computability.TuringMachine.Notation
import Prereqs.ForMathlib.Computability.TuringMachine.PostTuringMachine
import Prereqs.ForMathlib.Data.Finset.Empty
import Prereqs.ForMathlib.Data.Finset.OrdConnected
import Prereqs.ForMathlib.Data.Nat.Factorization.Basic
import Prereqs.ForMathlib.Data.Nat.Full
import Prereqs.ForMathlib.Data.Nat.Init
import Prereqs.ForMathlib.Data.Nat.MaxPrimeFac
import Prereqs.ForMathlib.Data.Nat.Prime.Composite
import Prereqs.ForMathlib.Data.Nat.Prime.Defs
import Prereqs.ForMathlib.Data.Nat.Prime.Finset
import Prereqs.ForMathlib.Data.Nat.Squarefree
import Prereqs.ForMathlib.Data.Real.Cardinality
import Prereqs.ForMathlib.Data.Real.Constants
import Prereqs.ForMathlib.Data.Set.Bdd
import Prereqs.ForMathlib.Data.Set.Density
import Prereqs.ForMathlib.Data.Set.Triplewise
import Prereqs.ForMathlib.Data.ZMod.PerfectDifferenceSet
import Prereqs.ForMathlib.Geometry.Euclidean
import Prereqs.ForMathlib.Geometry.Metric
import Prereqs.ForMathlib.Geometry.«2d»
import Prereqs.ForMathlib.Geometry.«3d»
import Prereqs.ForMathlib.LinearAlgebra.GeneralLinearGroup
import Prereqs.ForMathlib.LinearAlgebra.SpecialLinearGroup
import Prereqs.ForMathlib.Logic.Equiv.Fin.Rotate
import Prereqs.ForMathlib.NumberTheory.AdditivelyComplete
import Prereqs.ForMathlib.NumberTheory.CoveringSystem
import Prereqs.ForMathlib.NumberTheory.DirichletCharacter.Basic
import Prereqs.ForMathlib.NumberTheory.Lacunary
import Prereqs.ForMathlib.NumberTheory.LegendreSymbol.Basic
import Prereqs.ForMathlib.NumberTheory.PrimeGap
import Prereqs.ForMathlib.NumberTheory.WallSunSunPrimes
import Prereqs.ForMathlib.Order.Filter.Cofinite
import Prereqs.ForMathlib.Order.Filter.atTopBot.Finset
import Prereqs.ForMathlib.Order.Interval.Finset.Basic
import Prereqs.ForMathlib.Order.Interval.Finset.Nat
import Prereqs.ForMathlib.SetTheory.Cardinal.Arithmetic
import Prereqs.ForMathlib.SetTheory.Cardinal.Continuum
import Prereqs.ForMathlib.SetTheory.Cardinal.SimpleGraph
import Prereqs.ForMathlib.Test.Computability.TuringMachine
import Prereqs.ForMathlib.Topology.Algebra.InfiniteSum.Group
import Prereqs.ForMathlib.Topology.Algebra.InfiniteSum.Order
import Prereqs.Util.Answer
import Prereqs.Util.Answer.Syntax
import Prereqs.Util.Attributes
import Prereqs.Util.Attributes.AMS
import Prereqs.Util.Attributes.AttributesTest
import Prereqs.Util.Linters.AMSLinter
import Prereqs.Util.Linters.AMSLinterTest
import Prereqs.Util.Linters.CategoryLinter
import Prereqs.Util.Linters.CategoryLinterTest
import Prereqs.Util.Linters.CopyrightLinter
import Prereqs.Util.ProblemImports
