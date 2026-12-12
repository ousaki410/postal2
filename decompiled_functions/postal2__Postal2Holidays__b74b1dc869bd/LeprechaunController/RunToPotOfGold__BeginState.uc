Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.LeprechaunController.RunToPotOfGold.BeginState'
function BeginState()
{
	LogDebug("Entered RunToPotOfGold state...");
	Focus = none;
	Pawn.GroundSpeed = RunSpeed;
	Pawn.BaseMovementRate = __NFUN_171__(__NFUN_171__(__NFUN_171__(RunSpeed, Pawn.DrawScale), GaryAnimHeightScale), RunAnimScale);
	LeprechaunGary.SetMood(1, 1.0000000);
	LeprechaunGary.SetAnimRunning();
	AddTimer(RunToPotThinkInterval, 'RunThink', true);
	AddTimer(RunTauntInterval, 'RunTaunt', true);
	return;
}
