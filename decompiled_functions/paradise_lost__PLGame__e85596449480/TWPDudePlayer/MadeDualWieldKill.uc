Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPDudePlayer.MadeDualWieldKill'
function MadeDualWieldKill()
{
	local @NULL Victim;

	// End:0x3B
	if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
	{
		GetEntryLevel().GetAchievementManager().UpdateStatInt(self, 'PLDualWieldKills', 1, true);
	}
	return;
}
