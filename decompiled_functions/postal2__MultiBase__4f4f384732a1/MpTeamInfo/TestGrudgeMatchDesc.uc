Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MpTeamInfo.TestGrudgeMatchDesc'
static function TestGrudgeMatchDesc()
{
	local string Team1ClassName;

	// End:0x26
	if(__NFUN_130__(__NFUN_123__(Team1Desc, ""), __NFUN_155__(__NFUN_126__(Team1Desc, Team2ClassName), -1)))
	{
		return true;
	}
	// End:0x4C
	if(__NFUN_130__(__NFUN_123__(Team2Desc, ""), __NFUN_155__(__NFUN_126__(Team2Desc, Team1ClassName), -1)))
	{
		return true;
	}
	return false;
	return;
}
