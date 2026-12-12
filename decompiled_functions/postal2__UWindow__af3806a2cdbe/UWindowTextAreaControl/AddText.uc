Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowTextAreaControl.AddText'
function AddText()
{
	local string NewLine;

	TextArea[Head] = NewLine;
	Head = int(__NFUN_173__(float(__NFUN_146__(Head, 1)), float(BufSize)));
	// End:0x56
	if(__NFUN_154__(Head, Tail))
	{
		Tail = int(__NFUN_173__(float(__NFUN_146__(Tail, 1)), float(BufSize)));
	}
	Lines = __NFUN_147__(Head, Tail);
	// End:0x7F
	if(__NFUN_150__(Lines, 0))
	{
		__NFUN_161__(Lines, BufSize);
	}
	// End:0xC7
	if(bScrollable)
	{
		VertSB.SetRange(0.0000000, float(Lines), float(VisibleRows));
		VertSB.pos = VertSB.MaxPos;
	}
	return;
}
