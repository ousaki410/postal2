Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserSubsetFact.ConsiderItem'
function ConsiderItem()
{
	local @NULL L;

	// End:0x16
	if(__NFUN_129__(L.bPinged))
	{
		return;
	}
	// End:0x37
	if(__NFUN_130__(bLocalServersOnly, __NFUN_129__(L.bLocalServer)))
	{
		return;
	}
	MinNetVer = int(Owner.Owner.GetPlayerOwner().Level.MinNetVersion);
	GameVer = int(Owner.Owner.GetPlayerOwner().Level.EngineVersion);
	// End:0xDA
	if(__NFUN_130__(bCompatibleServersOnly, __NFUN_132__(__NFUN_151__(L.MinNetVer, GameVer), __NFUN_151__(MinNetVer, L.GameVer))))
	{
		return;
	}
	// End:0x102
	if(__NFUN_130__(__NFUN_123__(GameMode, ""), __NFUN_123__(GameMode, L.GameMode)))
	{
		return;
	}
	// End:0x12A
	if(__NFUN_130__(__NFUN_123__(GameType, ""), __NFUN_123__(GameType, L.GameType)))
	{
		return;
	}
	// End:0x151
	if(__NFUN_130__(__NFUN_155__(MinPlayers, 0), __NFUN_150__(L.NumPlayers, MinPlayers)))
	{
		return;
	}
	// End:0x17A
	if(__NFUN_130__(__NFUN_155__(MaxPing, 0), __NFUN_177__(L.Ping, float(MaxPing))))
	{
		return;
	}
	// End:0x1AD
	if(__NFUN_119__(PingedList.FindExistingServer(L.IP, L.QueryPort), none))
	{
		return;
	}
	NewItem = UBrowserServerList(Owner.CopyExistingListItem(L.Class, L));
	NewItem.Remove();
	PingedList.AppendItem(NewItem);
	Owner.bNeedUpdateCount = true;
	return;
}
