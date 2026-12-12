Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2WeaponSelector.xCoopRefreshList'
function xCoopRefreshList()
{
	// End:0x32
	if(__NFUN_130__(__NFUN_119__(PlayerOwner, none), __NFUN_150__(int(PlayerOwner.Role), int(ROLE_Authority))))
	{
		CoopClearList();
		CoopGetList();
	}
	return;
}
