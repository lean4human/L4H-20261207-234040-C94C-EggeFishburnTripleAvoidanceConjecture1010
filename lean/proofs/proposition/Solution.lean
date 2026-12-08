-- trureturing-ref: 5946c2135a8058501e3e5253290a7f766ae1443c
import Target
import D5.S3.Combinatorics.Fishburn.FishburnTenTen

open D5.S3.Combinatorics D5.S3.Combinatorics.Fishburn

private theorem occurs_eq : EggeFishburnTenTen.occurs = Nonnesting.NonnestingDefs.Occurs := by
  funext pattern word
  apply propext
  simp [EggeFishburnTenTen.occurs, Nonnesting.NonnestingDefs.Occurs, Nonnesting.NonnestingDefs.letters,
    ArrowWilfDefs.Contains]

private theorem classicalAvoiders_eq : EggeFishburnTenTen.classicalAvoiders = FishburnClassicalDefs.classicalAvoiders := by
  funext n patterns
  simp only [EggeFishburnTenTen.classicalAvoiders, FishburnClassicalDefs.classicalAvoiders, occurs_eq]

private theorem fishburnAvoiders_eq : EggeFishburnTenTen.fishburnAvoiders = FishburnDefs.avoiders := by
  funext n patterns
  simp only [EggeFishburnTenTen.fishburnAvoiders, FishburnDefs.avoiders, occurs_eq, EggeFishburnTenTen.isFishburn, FishburnDefs.IsFishburn]

private theorem target_eq : wishpool_target_prop = FishburnTripleClassicalDefs.claim1010 := by
  simp only [wishpool_target_prop, FishburnTripleClassicalDefs.claim1010,
    classicalAvoiders_eq, fishburnAvoiders_eq]

/-- The complete statement of Egge's Conjecture 10.10. -/
theorem wishpool_solution : wishpool_target_prop :=
  target_eq.symm ▸ FishburnTenTen.result
