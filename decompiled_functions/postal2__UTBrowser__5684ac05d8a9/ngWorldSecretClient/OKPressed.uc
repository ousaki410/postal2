Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.ngWorldSecretClient.OKPressed'
function OKPressed()
{
	// End:0x49
	if(__NFUN_119__(UTBrowserServerGrid(OwnerWindow), none))
	{
		UTBrowserServerGrid(OwnerWindow).ReallyJoinStatsPass = PassEdit.GetValue();
		UTBrowserServerGrid(OwnerWindow).bGotStatsPass = true;
	}
	// End:0x92
	if(__NFUN_119__(UTStartGameCW(OwnerWindow), none))
	{
		UTStartGameCW(OwnerWindow).JoinStatsPass = PassEdit.GetValue();
		UTStartGameCW(OwnerWindow).bGotStatsPass = true;
	}
	Close();
	return;
}
