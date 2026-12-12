Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellLookAndFeel.TextItem_SetupSizes'
function TextItem_SetupSizes()
{
	local @NULL W;

	C.Font = W.Root.Fonts[W.Font];
	W.TextSize(C, W.Text, tW, tH);
	switch(W.Align)
	{
		// End:0xBA
		case 0:
			W.ValueX = __NFUN_175__(W.WinWidth, W.TextItemWidth);
			W.TextX = 0.0000000;
			// End:0x162
			break;
		// End:0xFA
		case 1:
			W.ValueX = 0.0000000;
			W.TextX = __NFUN_175__(W.WinWidth, tW);
			// End:0x162
			break;
		// End:0x15F
		case 2:
			W.ValueX = __NFUN_172__(__NFUN_175__(W.WinWidth, W.TextItemWidth), float(2));
			W.TextX = __NFUN_172__(__NFUN_175__(W.WinWidth, tW), float(2));
			// End:0x162
			break;
		// End:0xFFFF
		default:
			break;
	}
	W.TextY = __NFUN_172__(__NFUN_175__(W.WinHeight, tH), float(2));
	W.TextSize(C, W.ValueText, tW, tH);
	switch(W.ValueAlign)
	{
		// End:0x1ED
		case 0:
			W.ValueX = W.ValueX;
			// End:0x26E
			break;
		// End:0x229
		case 1:
			W.ValueX = __NFUN_175__(__NFUN_174__(W.ValueX, W.TextItemWidth), tW);
			// End:0x26E
			break;
		// End:0x26B
		case 2:
			W.ValueX = __NFUN_174__(W.ValueX, __NFUN_172__(__NFUN_175__(W.TextItemWidth, tW), float(2)));
			// End:0x26E
			break;
		// End:0xFFFF
		default:
			break;
	}
	W.ValueY = __NFUN_172__(__NFUN_175__(W.WinHeight, tH), float(2));
	return;
}
