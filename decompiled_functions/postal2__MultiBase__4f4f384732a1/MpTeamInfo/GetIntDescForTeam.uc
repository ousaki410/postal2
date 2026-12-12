Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MpTeamInfo.GetIntDescForTeam'
static function GetIntDescForTeam()
{
	local @NULL Any;

	Any.GetNextIntDesc("MultiBase.MpTeamInfo", 0, NextTeam, NextDesc);
	J0x30:

	// End:0x7D [Loop If]
	if(__NFUN_123__(NextTeam, TeamClassName))
	{
		__NFUN_165__(i);
		Any.GetNextIntDesc("MultiBase.MpTeamInfo", i, NextTeam, NextDesc);
		// [Loop Continue]
		goto J0x30;
	}
	return NextDesc;
	return;
}
