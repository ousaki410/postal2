Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.StakeOut.NotifyTakeHit'
function NotifyTakeHit()
{
	local @NULL instigatedBy;

	super(ScriptedController).NotifyTakeHit(instigatedBy, HitLocation, Damage, DamageType, Momentum);
	// End:0x72
	if(__NFUN_130__(__NFUN_151__(Pawn.Health, 0), __NFUN_151__(Damage, 0)))
	{
		bFrustrated = true;
		// End:0x6B
		if(__NFUN_114__(instigatedBy, Enemy))
		{
			AcquireTime = Level.TimeSeconds;
		}
		ChooseAttackMode(false);
	}
	return;
}
