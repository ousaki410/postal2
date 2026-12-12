Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.GaryHeadWeapon.SpawnHead'
function SpawnHead()
{
	local bool bSeeking;

	// End:0x17A
	if(__NFUN_130__(__NFUN_119__(AmmoType, none), AmmoType.HasAmmo()))
	{
		__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
		StartTrace = GetFireStart(X, Y, Z);
		AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
		// End:0xB6
		if(bSeeking)
		{
			TurnOffHint();
			ghp = __NFUN_278__(AltFireProjClass, Instigator,, StartTrace, AdjustedAim);			
		}
		else
		{
			ghp = __NFUN_278__(FireProjClass, Instigator,, StartTrace, AdjustedAim);
		}
		ghp.PrepVelocity(__NFUN_213__(ghp.speed, Vector(AdjustedAim)));
		// End:0x11E
		if(__NFUN_119__(GaryHeadHomingProjectile(ghp), none))
		{
			GaryHeadHomingProjectile(ghp).FindTarget();
		}
		// End:0x17A
		if(__NFUN_119__(Instigator, none))
		{
			p2p = P2Player(Instigator.Controller);
			// End:0x17A
			if(__NFUN_119__(p2p, none))
			{
				p2p.ClientShakeView(ShakeRotMag, ShakeRotRate, ShakeRotTime, ShakeOffsetMag, ShakeOffsetRate, ShakeOffsetTime);
			}
		}
	}
	return;
}
