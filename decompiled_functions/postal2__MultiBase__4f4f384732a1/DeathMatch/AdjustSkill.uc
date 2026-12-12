Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.DeathMatch.AdjustSkill'
function AdjustSkill()
{
	local @NULL B;

	BotSkill = B.Skill;
	// End:0x6E
	if(bWinner)
	{
		__NFUN_161__(PlayerKills, 1);
		AdjustedDifficulty = __NFUN_245__(0.0000000, __NFUN_175__(AdjustedDifficulty, float(__NFUN_145__(2, __NFUN_249__(PlayerKills, 10)))));
		// End:0x6B
		if(__NFUN_177__(BotSkill, AdjustedDifficulty))
		{
			B.Skill = AdjustedDifficulty;
		}		
	}
	else
	{
		__NFUN_161__(PlayerDeaths, 1);
		AdjustedDifficulty = __NFUN_244__(10.0000000, __NFUN_174__(AdjustedDifficulty, float(__NFUN_145__(2, __NFUN_249__(PlayerDeaths, 10)))));
		// End:0xBC
		if(__NFUN_176__(BotSkill, AdjustedDifficulty))
		{
			B.Skill = AdjustedDifficulty;
		}
	}
	// End:0xE0
	if(__NFUN_179__(__NFUN_186__(__NFUN_175__(AdjustedDifficulty, BotDifficulty)), float(1)))
	{
		BotDifficulty = AdjustedDifficulty;
		__NFUN_536__();
	}
	return;
}
