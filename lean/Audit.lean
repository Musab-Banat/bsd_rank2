import BSDRank2

/-!
# Axiom Audit for `BSDRank2` and `BSDRank2Certs`

Zero-TCB verification script printing the exact axiom footprint of every
computational certificate and structural theorem in `BSDRank2Certs` and `BSDRank2`.
All theorems must depend strictly on standard Lean foundations
(`propext`, `Quot.sound`) — never `Lean.ofReduceBool`, `Lean.trustCompiler`,
or `sorryAx`. Note that `OpenConjecture` (containing the isolated `sorry` for
the global `sha389_finite` conjecture) is intentionally excluded from this audit.
-/

-- Tier 1 & 2 certificates (`BSD2Certs`)
#print axioms BSD2Certs.tables_and_manin_T2_certified
#print axioms BSD2Certs.supersing_p107_kernel_certified
#print axioms BSD2Certs.hasse_pins_m_107
#print axioms BSD2Certs.kurihara_p7_kernel_certified
#print axioms BSD2Certs.hasse_pins_m_673
#print axioms BSD2Certs.prime_113
#print axioms BSD2Certs.prime_673

-- Primality & Hasse-window bounds (`BSD2` §0–§5)
#print axioms BSD2.prime_389
#print axioms BSD2.prime_709
#print axioms BSD2.prime_809
#print axioms BSD2.prime_16231
#print axioms BSD2.prime_48869
#print axioms BSD2.prime_49003
#print axioms BSD2.prime_49043
#print axioms BSD2.prime_50021
#print axioms BSD2.prime_32667367
#print axioms BSD2.unique_multiple_in_hasse_window

-- Abstract BSD rank-2 structural theorems (`BSD2` §1–§5)
#print axioms BSD2.shaFin_of_Zero
#print axioms BSD2.shaFin_of_ord
#print axioms BSD2.shaZero_of_padic_bsd
#print axioms BSD2.shaZero_of_kurihara_pair
#print axioms BSD2.heegner_cannot_upper_bound_rank2
#print axioms BSD2.kim_higher_gz_forces_both_sha_zero
#print axioms BSD2.no_finite_mirror_set_uniform
#print axioms BSD2.exterior_square_rank_over_Q_vs_real_quad
#print axioms BSD2.mock_plectic_only_bad_primes
#print axioms BSD2.plecticDet_split_signature_1_1
#print axioms BSD2.plecticDet_rational_rank2_vanishes
#print axioms BSD2.galois_equivariant_wedge_to_rational_zero
#print axioms BSD2.sha_finite_of_rank2_system

-- Arithmetic geometry kernel certificates (`BSD2` §6a)
#print axioms BSD2.kernel_curve389_generators_and_disc
#print axioms BSD2.kernel_reg_small_primes
#print axioms BSD2.kernel_16231_regulator_degeneracy
#print axioms BSD2.hasse_pins_m_16231
#print axioms BSD2.sibling_32667367_regulator_degeneracy
#print axioms BSD2.hasse_pins_m_32667367
#print axioms BSD2.manin_and_hecke_T2_certified
#print axioms BSD2.kurihara_p5_kernel_certified
#print axioms BSD2.l3_kernel_certified
#print axioms BSD2.kernel_reg_48859_48869
#print axioms BSD2.kernel_709a1_simultaneous_degeneracy_5_and_7
#print axioms BSD2.hasse_pins_m_809
#print axioms BSD2.kolyvagin_d7_p5_l19_kernel_certified
#print axioms BSD2.primes_in_48859_50000_complete

-- Prime-by-prime Sha[p^∞]=0 & §7 interface consistency audit (`BSD2` §6b & §7)
#print axioms BSD2.sha389_zero_3
#print axioms BSD2.sha389_zero_107
#print axioms BSD2.sha389_zero_kurihara
#print axioms BSD2.sha389_zero_16231
#print axioms BSD2.skinner_urban_implies_p2_divides_c2_Lp
#print axioms BSD2.skinner_urban_p2_leading_if_shaFin
#print axioms BSD2.sha389_zero_all_below_48859
#print axioms BSD2.sha389_zero_all_below_50000
#print axioms BSD2.e389_satisfies_section6
#print axioms BSD2.section6_axioms_consistent
#print axioms BSD2.section6_axioms_independent_of_shaFinite
