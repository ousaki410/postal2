Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Weapon.ServerFire'
function ServerFire()
{
	// End:0x3F
	if(__NFUN_114__(AmmoType, none))
	{
		__NFUN_231__(__NFUN_112__(__NFUN_112__("WARNING ", string(self)), " HAS NO AMMO!!!"));
		GiveAmmo(Pawn(Owner));
	}
	// End:0x95
	if(AmmoType.HasAmmo())
	{
		__NFUN_113__('NormalFire');
		__NFUN_140__(ReloadCount);
		// End:0x89
		if(AmmoType.bInstantHit)
		{
			TraceFire(TraceAccuracy, 0.0000000, 0.0000000);			
		}
		else
		{
			ProjectileFire();
		}
		LocalFire();
	}
	return;
}
