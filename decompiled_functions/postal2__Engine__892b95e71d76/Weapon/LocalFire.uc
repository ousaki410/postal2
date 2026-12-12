Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Weapon.LocalFire'
simulated function LocalFire()
{
	local @NULL P;

	bPointing = true;
	// End:0xA0
	if(__NFUN_130__(__NFUN_119__(Instigator, none), Instigator.IsLocallyControlled()))
	{
		P = PlayerController(Instigator.Controller);
		// End:0xA0
		if(__NFUN_119__(P, none))
		{
			// End:0x73
			if(__NFUN_181__(InstFlash, 0.0000000))
			{
				P.ClientInstantFlash(InstFlash, InstFog);
			}
			P.ShakeView(ShakeRotMag, ShakeRotRate, ShakeRotTime, ShakeOffsetMag, ShakeOffsetRate, ShakeOffsetTime);
		}
	}
	// End:0xBA
	if(__NFUN_119__(Affector, none))
	{
		Affector.FireEffect();
	}
	PlayFiring();
	return;
}
