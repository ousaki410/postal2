Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.TacticalMove.NotifyHitWall'
function NotifyHitWall()
{
	local @NULL HitNormal;

	// End:0x1B
	if(__NFUN_154__(int(Pawn.Physics), int(2)))
	{
		return false;
	}
	// End:0x2F
	if(__NFUN_114__(Enemy, none))
	{
		ChooseAttackMode(false);
		return false;
	}
	// End:0x8A
	if(__NFUN_132__(__NFUN_132__(bChangeDir, __NFUN_176__(__NFUN_195__(), 0.5000000)), __NFUN_176__(__NFUN_219__(__NFUN_216__(Enemy.Location, Pawn.Location), HitNormal), float(0))))
	{
		Focus = Enemy;
		ChooseAttackMode(false);		
	}
	else
	{
		bChangeDir = true;
		Destination = __NFUN_216__(Pawn.Location, __NFUN_212__(__NFUN_212__(HitNormal, __NFUN_195__()), float(500)));
	}
	return true;
	return;
}
