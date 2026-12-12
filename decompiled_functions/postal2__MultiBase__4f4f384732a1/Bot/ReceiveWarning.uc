Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.ReceiveWarning'
function ReceiveWarning()
{
	local @NULL shooter;

	// End:0x66
	if(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_132__(__NFUN_152__(Pawn.Health, 0), __NFUN_129__(bCanDuck)), __NFUN_114__(Enemy, none)), __NFUN_154__(int(Pawn.Physics), int(2))), __NFUN_154__(int(Pawn.Physics), int(3))))
	{
		return;
	}
	// End:0x7B
	if(__NFUN_177__(__NFUN_195__(), __NFUN_171__(0.1400000, Skill)))
	{
		return;
	}
	enemyDist = __NFUN_225__(__NFUN_216__(shooter.Location, Pawn.Location));
	// End:0xD3
	if(__NFUN_132__(__NFUN_180__(projSpeed, float(0)), __NFUN_176__(__NFUN_172__(enemyDist, projSpeed), __NFUN_174__(0.1100000, __NFUN_171__(0.1500000, __NFUN_195__())))))
	{
		return;
	}
	__NFUN_229__(Rotation, X, Y, Z);
	// End:0x121
	if(__NFUN_181__(enemyDist, float(0)))
	{
		enemyDir = __NFUN_214__(__NFUN_216__(shooter.Location, Pawn.Location), enemyDist);
	}
	// End:0x139
	if(__NFUN_176__(__NFUN_219__(enemyDir, X), 0.8000000))
	{
		return;
	}
	// End:0x16A
	if(__NFUN_177__(__NFUN_219__(FireDir, Y), float(0)))
	{
		__NFUN_221__(Y, float(-1));
		TryToDuck(Y, true);		
	}
	else
	{
		TryToDuck(Y, false);
	}
	return;
}
