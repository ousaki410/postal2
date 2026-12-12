Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowHTMLTextArea.ParseColor'
function ParseColor()
{
	local string S;

	// End:0x1E
	if(__NFUN_122__(__NFUN_128__(S, 1), "#"))
	{
		S = __NFUN_127__(S, 1);
	}
	C.R = byte(__NFUN_146__(__NFUN_144__(int(16), GetHexDigit(__NFUN_127__(S, 0, 1))), GetHexDigit(__NFUN_127__(S, 1, 1))));
	C.G = byte(__NFUN_146__(__NFUN_144__(int(16), GetHexDigit(__NFUN_127__(S, 2, 1))), GetHexDigit(__NFUN_127__(S, 3, 1))));
	C.B = byte(__NFUN_146__(__NFUN_144__(int(16), GetHexDigit(__NFUN_127__(S, 4, 1))), GetHexDigit(__NFUN_127__(S, 5, 1))));
	return C;
	return;
}
