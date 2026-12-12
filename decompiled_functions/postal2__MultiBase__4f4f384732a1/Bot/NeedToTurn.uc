Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.NeedToTurn'
function NeedToTurn()
{
	local @NULL targ;

	LookDir = Vector(Pawn.Rotation);
	LookDir.Z = 0.0000000;
	LookDir = __NFUN_226__(LookDir);
	AimDir = __NFUN_216__(targ, Pawn.Location);
	AimDir.Z = 0.0000000;
	AimDir = __NFUN_226__(AimDir);
	return __NFUN_176__(__NFUN_219__(LookDir, AimDir), 0.9300000);
	return;
}
