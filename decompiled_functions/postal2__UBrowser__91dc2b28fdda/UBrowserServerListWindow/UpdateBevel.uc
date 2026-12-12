Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerListWindow.UpdateBevel'
function UpdateBevel()
{
	Join.WinLeft = __NFUN_174__(BodyLeft, float(10));
	Join.WinTop = __NFUN_174__(BevelTop, __NFUN_172__(__NFUN_175__(BevelHeight, ServerDetailsCheck.WinHeight), float(2)));
	ServerDetailsCheck.WinLeft = __NFUN_174__(BodyLeft, __NFUN_172__(__NFUN_175__(BodyWidth, ServerDetailsCheck.WinWidth), float(2)));
	ServerDetailsCheck.WinTop = __NFUN_174__(BevelTop, __NFUN_172__(__NFUN_175__(BevelHeight, ServerDetailsCheck.WinHeight), float(2)));
	PingAll.WinLeft = __NFUN_175__(__NFUN_175__(__NFUN_174__(BodyLeft, BodyWidth), ButtonSpacing), PingAll.WinWidth);
	PingAll.WinTop = __NFUN_174__(BevelTop, __NFUN_172__(__NFUN_175__(BevelHeight, ServerDetailsCheck.WinHeight), float(2)));
	RefreshList.WinLeft = __NFUN_175__(__NFUN_175__(PingAll.WinLeft, ButtonSpacing), RefreshList.WinWidth);
	RefreshList.WinTop = __NFUN_174__(BevelTop, __NFUN_172__(__NFUN_175__(BevelHeight, ServerDetailsCheck.WinHeight), float(2)));
	return;
}
