// SKELETON ONLY — UELib decompilation, NOT compilable UnrealScript

// UELib: EliotVU UELib 1.12.0 (tag 1.12.0, net8.0 build; UEnum.FormatNames null guard patch in /tmp only)

// Source package: game/POSTAL 2/Paradise Lost/System/PLInventory.u

// obj decompile PLInventory.EnsmallenAmmoInv.ProcessTraceHit

function ProcessTraceHit()
{
	local @NULL W;

	Other.TakeDamage(0, Pawn(Owner), HitLocation, vect(0.0000000, 0.0000000, 0.0000000), DamageTypeInflicted);
	// End:0x117
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2Pawn(Other), none), __NFUN_119__(P2Pawn(Owner), none)), __NFUN_129__(Other.__NFUN_303__('MutantChamp'))))
	{
		// End:0xB1
		foreach __NFUN_313__(Class'PLInventory.EnsmallenTrigger', ET)
		{
			bDontShrink = __NFUN_132__(bDontShrink, ET.MaybeTrigger(Pawn(Other), Pawn(Owner)));			
		}		
		// End:0x117
		if(__NFUN_129__(bDontShrink))
		{
			MyHelper = __NFUN_278__(Class'PLInventory.EnsmallenHelper', Owner);
			// End:0x117
			if(__NFUN_119__(MyHelper, none))
			{
				MyHelper.Setup(P2Pawn(Owner), P2Pawn(Other));
				EnsmallenWeapon(W).MyHelper = MyHelper;
			}
		}
	}
	return;
}
