Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PhysicsVolume.Touch'
event Touch()
{
	local @NULL Other;

	super(Actor).Touch(Other);
	// End:0x56
	if(__NFUN_130__(__NFUN_130__(bNoInventory, Other.__NFUN_303__('Inventory')), __NFUN_114__(Other.Owner, none)))
	{
		Other.LifeSpan = 1.5000000;
		return;
	}
	// End:0xFB
	if(__NFUN_130__(bMoveProjectiles, __NFUN_218__(ZoneVelocity, vect(0.0000000, 0.0000000, 0.0000000))))
	{
		// End:0xA9
		if(__NFUN_154__(int(Other.Physics), int(6)))
		{
			__NFUN_223__(Other.Velocity, ZoneVelocity);			
		}
		else
		{
			// End:0xFB
			if(__NFUN_130__(Other.__NFUN_303__('Effects'), __NFUN_154__(int(Other.Physics), int(0))))
			{
				Other.__NFUN_3970__(6);
				__NFUN_223__(Other.Velocity, ZoneVelocity);
			}
		}
	}
	// End:0x143
	if(bPainCausing)
	{
		// End:0x124
		if(Other.bDestroyInPainVolume)
		{
			Other.__NFUN_279__();
			return;
		}
		// End:0x143
		if(__NFUN_129__(Other.bStatic))
		{
			CausePainTo(Other);
		}
	}
	// End:0x16B
	if(__NFUN_130__(bWaterVolume, Other.CanSplash()))
	{
		PlayEntrySplash(Other);
	}
	return;
}
