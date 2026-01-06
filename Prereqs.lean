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
import FCPrereqs.ForMathlib.Algebra.GCDMonoid.Finset
import FCPrereqs.ForMathlib.Algebra.Group.Action.Pointwise.Set.Basic
import FCPrereqs.ForMathlib.Algebra.Group.Indicator
import FCPrereqs.ForMathlib.Algebra.Order.Group.Pointwise.Interval
import FCPrereqs.ForMathlib.Algebra.Polynomial.Algebra
import FCPrereqs.ForMathlib.Algebra.Polynomial.Basic
import FCPrereqs.ForMathlib.Algebra.Polynomial.HasseDeriv
import FCPrereqs.ForMathlib.AlgebraicGeometry.ProjectiveSpace
import FCPrereqs.ForMathlib.AlgebraicGeometry.VectorBundle
import FCPrereqs.ForMathlib.Analysis.Asymptotics.Basic
import FCPrereqs.ForMathlib.Analysis.HasGaps
import FCPrereqs.ForMathlib.Analysis.SpecialFunctions.Log.Basic
import FCPrereqs.ForMathlib.Analysis.SpecialFunctions.NthRoot
import FCPrereqs.ForMathlib.Combinatorics.AP.Basic
import FCPrereqs.ForMathlib.Combinatorics.Additive.Basis
import FCPrereqs.ForMathlib.Combinatorics.Additive.Convolution
import FCPrereqs.ForMathlib.Combinatorics.Basic
import FCPrereqs.ForMathlib.Combinatorics.Ramsey
import FCPrereqs.ForMathlib.Combinatorics.SimpleGraph.Balanced
import FCPrereqs.ForMathlib.Combinatorics.SimpleGraph.Coloring
import FCPrereqs.ForMathlib.Combinatorics.SimpleGraph.DiamExtra
import FCPrereqs.ForMathlib.Combinatorics.SimpleGraph.GraphConjectures.Definitions
import FCPrereqs.ForMathlib.Combinatorics.SimpleGraph.GraphConjectures.Domination
import FCPrereqs.ForMathlib.Combinatorics.SimpleGraph.GraphConjectures.Invariants
import FCPrereqs.ForMathlib.Computability.Encoding
import FCPrereqs.ForMathlib.Computability.TuringMachine.BusyBeavers
import FCPrereqs.ForMathlib.Computability.TuringMachine.Notation
import FCPrereqs.ForMathlib.Computability.TuringMachine.PostTuringMachine
import FCPrereqs.ForMathlib.Data.Finset.Empty
import FCPrereqs.ForMathlib.Data.Finset.OrdConnected
import FCPrereqs.ForMathlib.Data.Nat.Factorization.Basic
import FCPrereqs.ForMathlib.Data.Nat.Full
import FCPrereqs.ForMathlib.Data.Nat.Init
import FCPrereqs.ForMathlib.Data.Nat.MaxPrimeFac
import FCPrereqs.ForMathlib.Data.Nat.Prime.Composite
import FCPrereqs.ForMathlib.Data.Nat.Prime.Defs
import FCPrereqs.ForMathlib.Data.Nat.Prime.Finset
import FCPrereqs.ForMathlib.Data.Nat.Squarefree
import FCPrereqs.ForMathlib.Data.Real.Cardinality
import FCPrereqs.ForMathlib.Data.Real.Constants
import FCPrereqs.ForMathlib.Data.Set.Bdd
import FCPrereqs.ForMathlib.Data.Set.Density
import FCPrereqs.ForMathlib.Data.Set.Triplewise
import FCPrereqs.ForMathlib.Data.ZMod.PerfectDifferenceSet
import FCPrereqs.ForMathlib.Geometry.Euclidean
import FCPrereqs.ForMathlib.Geometry.Metric
import FCPrereqs.ForMathlib.Geometry.«2d»
import FCPrereqs.ForMathlib.Geometry.«3d»
import FCPrereqs.ForMathlib.LinearAlgebra.GeneralLinearGroup
import FCPrereqs.ForMathlib.LinearAlgebra.SpecialLinearGroup
import FCPrereqs.ForMathlib.Logic.Equiv.Fin.Rotate
import FCPrereqs.ForMathlib.NumberTheory.AdditivelyComplete
import FCPrereqs.ForMathlib.NumberTheory.CoveringSystem
import FCPrereqs.ForMathlib.NumberTheory.DirichletCharacter.Basic
import FCPrereqs.ForMathlib.NumberTheory.Lacunary
import FCPrereqs.ForMathlib.NumberTheory.LegendreSymbol.Basic
import FCPrereqs.ForMathlib.NumberTheory.PrimeGap
import FCPrereqs.ForMathlib.NumberTheory.WallSunSunPrimes
import FCPrereqs.ForMathlib.Order.Filter.Cofinite
import FCPrereqs.ForMathlib.Order.Filter.atTopBot.Finset
import FCPrereqs.ForMathlib.Order.Interval.Finset.Basic
import FCPrereqs.ForMathlib.Order.Interval.Finset.Nat
import FCPrereqs.ForMathlib.SetTheory.Cardinal.Arithmetic
import FCPrereqs.ForMathlib.SetTheory.Cardinal.Continuum
import FCPrereqs.ForMathlib.SetTheory.Cardinal.SimpleGraph
import FCPrereqs.ForMathlib.Test.Computability.TuringMachine
import FCPrereqs.ForMathlib.Topology.Algebra.InfiniteSum.Group
import FCPrereqs.ForMathlib.Topology.Algebra.InfiniteSum.Order
import FCPrereqs.Util.Answer
import FCPrereqs.Util.Answer.Syntax
import FCPrereqs.Util.Attributes
import FCPrereqs.Util.Attributes.AMS
import FCPrereqs.Util.Attributes.AttributesTest
import FCPrereqs.Util.Linters.AMSLinter
import FCPrereqs.Util.Linters.AMSLinterTest
import FCPrereqs.Util.Linters.CategoryLinter
import FCPrereqs.Util.Linters.CategoryLinterTest
import FCPrereqs.Util.Linters.CopyrightLinter
import FCPrereqs.Util.ProblemImports
