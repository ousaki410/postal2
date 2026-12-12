Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserBufferedTCPLink.ReadBufferedLine'
function ReadBufferedLine()
{
	local string Text;

	i = __NFUN_126__(InputBuffer, __NFUN_236__(13));
	// End:0x22
	if(__NFUN_154__(i, -1))
	{
		return false;
	}
	Text = __NFUN_128__(InputBuffer, i);
	// End:0x54
	if(__NFUN_122__(__NFUN_127__(InputBuffer, __NFUN_146__(i, 1), 1), __NFUN_236__(10)))
	{
		__NFUN_165__(i);
	}
	InputBuffer = __NFUN_127__(InputBuffer, __NFUN_146__(i, 1));
	return true;
	return;
}
