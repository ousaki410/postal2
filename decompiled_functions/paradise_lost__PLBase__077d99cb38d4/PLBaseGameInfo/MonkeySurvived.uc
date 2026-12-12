Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:277 Names Offset:64 Exports Count:172 Exports Offset:41478 Imports Count:150 Imports Offset:40172
GUID:4AC039C54FC3EDD965502C841FCC49AD
Generations Count:1
Performing command: 'obj decompile PLBase.PLBaseGameInfo.MonkeySurvived'
function MonkeySurvived()
{
	local @NULL monkey;

	__NFUN_165__(PLBaseGameState(TheGameState).MonkeysSurvived);
	// End:0x77
	if(__NFUN_153__(PLBaseGameState(TheGameState).MonkeysSurvived, 6))
	{
		Achiever = GetPlayer();
		// End:0x77
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			Achiever.GetEntryLevel().EvaluateAchievement(Achiever, 'PLMonkeysSurvived');
		}
	}
	return;
}
