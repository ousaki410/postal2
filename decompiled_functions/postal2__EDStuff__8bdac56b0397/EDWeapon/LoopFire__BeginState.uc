Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.EDWeapon.LoopFire.BeginState'
simulated function BeginState()
{
	local @NULL P;

	PlayFiring();
	TraceFire(GetTraceAccuracy(), 0.0000000, 0.0000000);
	// End:0x2C
	if(bReloadableWeapon)
	{
		__NFUN_140__(ReloadCount);
	}
	// End:0xC2
	if(__NFUN_119__(Instigator, none))
	{
		// End:0xC2
		if(Instigator.IsLocallyControlled())
		{
			P = P2Player(Instigator.Controller);
			// End:0xC2
			if(__NFUN_119__(P, none))
			{
				// End:0x95
				if(__NFUN_181__(InstFlash, 0.0000000))
				{
					P.ClientInstantFlash(InstFlash, InstFog);
				}
				P.ShakeView(ShakeRotMag, ShakeRotRate, ShakeRotTime, ShakeOffsetMag, ShakeOffsetRate, ShakeOffsetTime);
			}
		}
	}
	// End:0xDC
	if(__NFUN_119__(Affector, none))
	{
		Affector.FireEffect();
	}
	return;
}
