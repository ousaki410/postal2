Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.StakeOut.AdjustAim'
function AdjustAim()
{
	local @NULL FiredAmmunition;

	FireSpot = FocalPoint;
	HitActor = __NFUN_277__(HitLocation, HitNormal, FireSpot, projStart, false);
	// End:0x79
	if(__NFUN_119__(HitActor, none))
	{
		__NFUN_223__(FireSpot, __NFUN_213__(__NFUN_171__(float(2), Enemy.CollisionHeight), HitNormal));
		// End:0x79
		if(__NFUN_129__(__NFUN_548__(FireSpot, projStart)))
		{
			FireSpot = FocalPoint;
			StopFiring();
		}
	}
	__NFUN_299__(Rotator(__NFUN_216__(FireSpot, projStart)));
	UpdatePawnViewPitch();
	return Rotation;
	return;
}
