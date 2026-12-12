Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Weapon.LocalFire'
simulated function LocalFire()
{
	local @NULL P;

	bPointing = true;
	// End:0x9E
	if(__NFUN_119__(Instigator, none))
	{
		// End:0x9E
		if(Instigator.IsLocallyControlled())
		{
			P = P2Player(Instigator.Controller);
			// End:0x9E
			if(__NFUN_119__(P, none))
			{
				// End:0x71
				if(__NFUN_181__(InstFlash, 0.0000000))
				{
					P.ClientInstantFlash(InstFlash, InstFog);
				}
				P.ShakeView(ShakeRotMag, ShakeRotRate, ShakeRotTime, ShakeOffsetMag, ShakeOffsetRate, ShakeOffsetTime);
			}
		}
	}
	// End:0xB8
	if(__NFUN_119__(Affector, none))
	{
		Affector.FireEffect();
	}
	PlayFiring();
	return;
}
