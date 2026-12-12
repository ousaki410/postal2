Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowHTMLTextArea.GetTag'
function GetTag()
{
	local string HTML;

	// End:0x0F
	if(__NFUN_122__(HTML, ""))
	{
		return "";
	}
	HTML = __NFUN_127__(HTML, 1);
	i = FirstMatching(__NFUN_126__(HTML, ">"), __NFUN_126__(HTML, " "));
	// End:0x57
	if(__NFUN_154__(i, -1))
	{
		return __NFUN_235__(HTML);		
	}
	else
	{
		return __NFUN_235__(__NFUN_128__(HTML, i));
	}
	return;
}
