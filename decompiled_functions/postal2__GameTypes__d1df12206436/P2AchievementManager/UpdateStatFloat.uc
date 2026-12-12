Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2AchievementManager.UpdateStatFloat'
function UpdateStatFloat()
{
	local @NULL Statter;

	// End:0x49
	if(__NFUN_132__(__NFUN_114__(P2Player(Statter), none), P2GameInfoSingle(Statter.Level.Game).TheGameState.DidPlayerCheat()))
	{
		return;		
	}
	else
	{
		super.UpdateStatFloat(Statter, StatName, Delta, bUnlockAchievement);
	}
	return;
}
