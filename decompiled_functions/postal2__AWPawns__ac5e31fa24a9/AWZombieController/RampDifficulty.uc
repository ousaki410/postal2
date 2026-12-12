Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.RampDifficulty'
function RampDifficulty()
{
	local float gamediff;

	gamediff = P2GameInfo(Level.Game).GetGameDifficulty();
	diffoffset = P2GameInfo(Level.Game).GetDifficultyOffset();
	// End:0x8C
	if(__NFUN_181__(diffoffset, float(0)))
	{
		__NFUN_184__(ZPawn.GenAnimSpeed, __NFUN_171__(diffoffset, 0.0900000));
		ZPawn.DefAnimSpeed = ZPawn.GenAnimSpeed;
	}
	return;
}
