Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossPawn.SetupDifficulty'
function SetupDifficulty()
{
	local bool bPostLoad;

	gamediff = P2GameInfo(Level.Game).GetGameDifficulty();
	diffoffset = P2GameInfo(Level.Game).GetDifficultyOffset();
	// End:0xA1
	if(__NFUN_130__(P2GameInfoSingle(Level.Game).InLudicrousDifficulty(), P2GameInfoSingle(Level.Game).InClassicMode()))
	{
		// End:0xA1
		if(__NFUN_177__(diffoffset, float(5)))
		{
			diffoffset = 5.0000000;
		}
	}
	// End:0x12C
	if(__NFUN_130__(__NFUN_181__(diffoffset, float(0)), __NFUN_180__(HealthMax, float(5000))))
	{
		NewHealth = __NFUN_184__(HealthMax, __NFUN_171__(__NFUN_171__(diffoffset, HealthMax), 0.1000000));
		HealthMax = NewHealth;
		// End:0x104
		if(__NFUN_129__(bPostLoad))
		{
			Health = int(NewHealth);
		}
		// End:0x12C
		if(P2GameInfoSingle(Level.Game).InLudicrousDifficulty())
		{
			bFireFootsteps = true;
		}
	}
	return;
}
