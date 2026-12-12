Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowLabelControl.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super.BeforePaint(C, X, Y);
	TextSize(C, Text, W, H);
	TextY = __NFUN_172__(__NFUN_175__(WinHeight, H), float(2));
	switch(Align)
	{
		// End:0x56
		case 0:
			// End:0x93
			break;
		// End:0x76
		case 2:
			TextX = __NFUN_172__(__NFUN_175__(WinWidth, W), float(2));
			// End:0x93
			break;
		// End:0x90
		case 1:
			TextX = __NFUN_175__(WinWidth, W);
			// End:0x93
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
