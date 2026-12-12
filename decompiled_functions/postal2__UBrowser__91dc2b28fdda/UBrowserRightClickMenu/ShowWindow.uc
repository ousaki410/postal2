Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserRightClickMenu.ShowWindow'
function ShowWindow()
{
	Play.bDisabled = __NFUN_132__(__NFUN_114__(List, none), __NFUN_154__(List.GamePort, 0));
	Spec.bDisabled = __NFUN_132__(__NFUN_114__(List, none), __NFUN_154__(List.GamePort, 0));
	Admin.bDisabled = __NFUN_132__(__NFUN_114__(List, none), __NFUN_154__(List.GamePort, 0));
	Copy.bDisabled = __NFUN_132__(__NFUN_114__(List, none), __NFUN_154__(List.GamePort, 0));
	Favorites.bDisabled = __NFUN_114__(List, none);
	RefreshServer.bDisabled = __NFUN_114__(List, none);
	Selected = none;
	super(UWindowPulldownMenu).ShowWindow();
	return;
}
