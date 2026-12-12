Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMenuChoice.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super.BeforePaint(C, X, Y);
	TextSize(C, Text, tW, tH);
	switch(Align)
	{
		// End:0x49
		case 0:
			TextX = 0.0000000;
			// End:0x86
			break;
		// End:0x63
		case 1:
			TextX = __NFUN_175__(WinWidth, tW);
			// End:0x86
			break;
		// End:0x83
		case 2:
			TextX = __NFUN_172__(__NFUN_175__(WinWidth, tW), float(2));
			// End:0x86
			break;
		// End:0xFFFF
		default:
			break;
	}
	TextY = __NFUN_172__(__NFUN_175__(WinHeight, tH), float(2));
	return;
}
