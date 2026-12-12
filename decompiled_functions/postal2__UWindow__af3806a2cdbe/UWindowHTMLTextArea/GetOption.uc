Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowHTMLTextArea.GetOption'
function GetOption()
{
	local string HTML;

	i = __NFUN_126__(__NFUN_235__(HTML), __NFUN_235__(Option));
	// End:0xD3
	if(__NFUN_132__(__NFUN_154__(i, 1), __NFUN_122__(__NFUN_127__(HTML, __NFUN_147__(i, 1), 1), " ")))
	{
		S = __NFUN_127__(HTML, __NFUN_146__(i, __NFUN_125__(Option)));
		j = FirstMatching(__NFUN_126__(S, ">"), __NFUN_126__(S, " "));
		S = __NFUN_128__(S, j);
		// End:0xA6
		if(__NFUN_122__(__NFUN_128__(S, 1), "\""))
		{
			S = __NFUN_127__(S, 1);
		}
		// End:0xCD
		if(__NFUN_122__(__NFUN_234__(S, 1), "\""))
		{
			S = __NFUN_128__(S, __NFUN_147__(__NFUN_125__(S), 1));
		}
		return S;
	}
	return "";
	return;
}
