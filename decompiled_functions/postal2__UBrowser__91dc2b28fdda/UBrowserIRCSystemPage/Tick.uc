Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCSystemPage.Tick'
function Tick()
{
	local float Delta;

	// End:0x77
	if(__NFUN_130__(bConnected, __NFUN_123__(GetPlayerOwner().PlayerReplicationInfo.PlayerName, OldPlayerName)))
	{
		OldPlayerName = GetPlayerOwner().PlayerReplicationInfo.PlayerName;
		Link.SetNick(OldPlayerName);
		SystemText(__NFUN_112__("SetNick: ", OldPlayerName));
	}
	super(UWindowWindow).Tick(Delta);
	return;
}
