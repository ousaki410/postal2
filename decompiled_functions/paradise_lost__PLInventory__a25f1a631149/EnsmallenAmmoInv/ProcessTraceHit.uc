Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.EnsmallenAmmoInv.ProcessTraceHit'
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
