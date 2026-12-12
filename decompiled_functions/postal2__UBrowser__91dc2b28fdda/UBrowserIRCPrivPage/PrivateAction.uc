Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCPrivPage.PrivateAction'
function PrivateAction()
{
	local string Nick;

	TextArea.AddText(__NFUN_112__(__NFUN_112__(__NFUN_112__("* ", Nick), " "), Text));
	// End:0x86
	if(__NFUN_130__(__NFUN_129__(GetParent(Class'UWindow.UWindowFramedWindow').bWindowVisible), __NFUN_123__(Nick, SystemPage.NickName)))
	{
		GetPlayerOwner().ClientMessage(__NFUN_112__(__NFUN_112__(__NFUN_112__("IRC: * ", Nick), " "), Text));
	}
	return;
}
