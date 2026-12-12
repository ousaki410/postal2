Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2AchievementManager.StatsDump'
function StatsDump()
{
	local int i;

	__NFUN_231__("STATS DUMP ============================================================", 'Debug');
	i = 0;
	J0x57:

	// End:0x8A [Loop If]
	if(__NFUN_150__(i, Stats.Length))
	{
		__NFUN_231__(string(Stats[i].APIName), 'Debug');
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x57;
	}
	i = 0;
	J0x91:

	// End:0xC4 [Loop If]
	if(__NFUN_150__(i, Achievements.Length))
	{
		__NFUN_231__(string(Achievements[i].APIName), 'Debug');
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x91;
	}
	__NFUN_231__("DUMP COMPLETE =========================================================", 'Debug');
	return;
}
