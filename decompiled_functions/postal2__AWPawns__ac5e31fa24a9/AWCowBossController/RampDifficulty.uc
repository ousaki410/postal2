Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossController.RampDifficulty'
function RampDifficulty()
{
	local float gamediff;

	gamediff = P2GameInfo(Level.Game).GetGameDifficulty();
	diffoffset = P2GameInfo(Level.Game).GetDifficultyOffset();
	// End:0x74
	if(__NFUN_181__(diffoffset, float(0)))
	{
		__NFUN_184__(AWCowBossPawn(MyPawn).GenAnimSpeed, __NFUN_171__(diffoffset, 0.0800000));
	}
	// End:0x11D
	if(P2GameInfoSingle(Level.Game).InImpossibleMode())
	{
		__NFUN_182__(AWCowBossPawn(MyPawn).GenAnimSpeed, 1.5000000);
		AttackFreq = 0.7500000;
		LeftShotFreq = 0.3000000;
		RightShotFreq = 0.4000000;
		TeatShootFreq = 0.5000000;
		HeadOrbitNum = 9.0000000;
		StandFreq = 0.0000000;
		__NFUN_182__(MyPawn.GroundSpeed, float(2));
		__NFUN_182__(AWCowBossPawn(MyPawn).ChargeGroundSpeed, float(2));
	}
	return;
}
