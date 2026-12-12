Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.Charging.NotifyTakeHit'
function NotifyTakeHit()
{
	local @NULL instigatedBy;

	super(ScriptedController).NotifyTakeHit(instigatedBy, HitLocation, Damage, DamageType, Momentum);
	bWasOnGround = __NFUN_154__(int(Pawn.Physics), int(1));
	// End:0x52
	if(__NFUN_152__(Pawn.Health, 0))
	{
		return;
	}
	// End:0x6D
	if(StrafeFromDamage(float(Damage), DamageType, true))
	{
		return;		
	}
	else
	{
		// End:0x156
		if(__NFUN_130__(__NFUN_130__(bWasOnGround, __NFUN_114__(MoveTarget, Enemy)), __NFUN_154__(int(Pawn.Physics), int(2))))
		{
			pick = 1.0000000;
			// End:0xC1
			if(bStrafeDir)
			{
				pick = -1.0000000;
			}
			SideDir = __NFUN_226__(__NFUN_220__(__NFUN_226__(__NFUN_216__(Enemy.Location, Pawn.Location)), vect(0.0000000, 0.0000000, 1.0000000)));
			SideDir.Z = 0.0000000;
			__NFUN_223__(Pawn.Velocity, __NFUN_213__(__NFUN_171__(__NFUN_171__(pick, Pawn.GroundSpeed), 0.7000000), SideDir));
			// End:0x156
			if(__NFUN_176__(__NFUN_195__(), 0.2000000))
			{
				bStrafeDir = __NFUN_129__(bStrafeDir);
			}
		}
	}
	return;
}
