Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowHTMLTextArea.ParseHTML'
function ParseHTML()
{
	local string Input;

	i = __NFUN_126__(Input, "<");
	// End:0x3C
	if(__NFUN_154__(i, -1))
	{
		LeftText = Input;
		HTML = "";
		RightText = "";
		return;
	}
	LeftText = __NFUN_128__(Input, i);
	HTML = __NFUN_127__(Input, i);
	i = __NFUN_126__(HTML, ">");
	// End:0x89
	if(__NFUN_154__(i, -1))
	{
		RightText = "";
		return;
	}
	RightText = __NFUN_127__(HTML, __NFUN_146__(i, 1));
	HTML = __NFUN_128__(HTML, __NFUN_146__(i, 1));
	return;
}
