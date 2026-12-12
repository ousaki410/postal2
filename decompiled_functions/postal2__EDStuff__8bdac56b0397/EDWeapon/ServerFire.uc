Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.EDWeapon.ServerFire'
simulated function ServerFire()
{
	local int i;

	LastFireTimeSeconds = Level.TimeSeconds;
	// End:0x2F
	if(__NFUN_114__(AmmoType, none))
	{
		GiveAmmo(Pawn(Owner));
	}
	// End:0xDD
	if(CanFire())
	{
		// End:0x5F
		if(__NFUN_130__(__NFUN_154__(int(FireMode), int(2)), bThreeStageFire))
		{
			__NFUN_113__('PrepFire');
			return;			
		}
		else
		{
			__NFUN_113__('NormalFire');
		}
		// End:0xD7
		if(__NFUN_155__(int(FireMode), int(1)))
		{
			// End:0xC1
			if(AmmoType.bInstantHit)
			{
				i = 0;
				J0x8F:

				// End:0xBE [Loop If]
				if(__NFUN_150__(i, NumberOfTraces))
				{
					TraceFire(GetTraceAccuracy(), 0.0000000, 0.0000000);
					__NFUN_165__(i);
					// [Loop Continue]
					goto J0x8F;
				}				
			}
			else
			{
				ProjectileFire();
			}
			// End:0xD7
			if(bReloadableWeapon)
			{
				__NFUN_140__(ReloadCount);
			}
		}
		LocalFire();
	}
	return;
}
