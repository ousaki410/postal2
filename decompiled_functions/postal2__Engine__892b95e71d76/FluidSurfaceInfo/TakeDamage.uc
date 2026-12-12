Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.FluidSurfaceInfo.TakeDamage'
function TakeDamage()
{
	local int Damage;

	Pling(HitLocation, ShootStrength, 0.0000000);
	// End:0x51
	if(__NFUN_119__(ShootEffect, none))
	{
		// End:0x42
		if(OrientShootEffect)
		{
			__NFUN_278__(ShootEffect, self,, HitLocation, Rotator(Momentum));			
		}
		else
		{
			__NFUN_278__(ShootEffect, self,, HitLocation);
		}
	}
	return;
}
