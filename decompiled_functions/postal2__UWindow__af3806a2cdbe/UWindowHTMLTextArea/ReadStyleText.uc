Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowHTMLTextArea.ReadStyleText'
function ReadStyleText()
{
	local string StyleString;

	CharCount = int(__NFUN_127__(StyleString, StylePos, 4));
	__NFUN_161__(StylePos, 4);
	i = int(__NFUN_127__(StyleString, StylePos, 4));
	__NFUN_161__(StylePos, 4);
	CurrentStyle.LinkDestination = __NFUN_127__(StyleString, StylePos, i);
	__NFUN_161__(StylePos, i);
	CurrentStyle.TextColor.R = byte(int(__NFUN_127__(StyleString, StylePos, 3)));
	__NFUN_161__(StylePos, 3);
	CurrentStyle.TextColor.G = byte(int(__NFUN_127__(StyleString, StylePos, 3)));
	__NFUN_161__(StylePos, 3);
	CurrentStyle.TextColor.B = byte(int(__NFUN_127__(StyleString, StylePos, 3)));
	__NFUN_161__(StylePos, 3);
	CurrentStyle.BGColor.R = byte(int(__NFUN_127__(StyleString, StylePos, 3)));
	__NFUN_161__(StylePos, 3);
	CurrentStyle.BGColor.G = byte(int(__NFUN_127__(StyleString, StylePos, 3)));
	__NFUN_161__(StylePos, 3);
	CurrentStyle.BGColor.B = byte(int(__NFUN_127__(StyleString, StylePos, 3)));
	__NFUN_161__(StylePos, 3);
	CurrentStyle.bCenter = __NFUN_122__(__NFUN_127__(StyleString, __NFUN_165__(StylePos), 1), "T");
	CurrentStyle.bLink = __NFUN_122__(__NFUN_127__(StyleString, __NFUN_165__(StylePos), 1), "T");
	CurrentStyle.bUnderline = __NFUN_122__(__NFUN_127__(StyleString, __NFUN_165__(StylePos), 1), "T");
	CurrentStyle.bNoBR = __NFUN_122__(__NFUN_127__(StyleString, __NFUN_165__(StylePos), 1), "T");
	CurrentStyle.bHeading = __NFUN_122__(__NFUN_127__(StyleString, __NFUN_165__(StylePos), 1), "T");
	CurrentStyle.bBold = __NFUN_122__(__NFUN_127__(StyleString, __NFUN_165__(StylePos), 1), "T");
	CurrentStyle.bBlink = __NFUN_122__(__NFUN_127__(StyleString, __NFUN_165__(StylePos), 1), "T");
	return CharCount;
	return;
}
