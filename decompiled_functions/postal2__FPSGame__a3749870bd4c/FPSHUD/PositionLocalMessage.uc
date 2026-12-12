Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSHUD.PositionLocalMessage'
function PositionLocalMessage()
{
	local @NULL Canvas;

	switch(CategoryFormats[Category].HAlign)
	{
		// End:0x37
		case 0:
			OutX = __NFUN_171__(CategoryFormats[Category].XP, CanvasWidth);
			// End:0x86
			break;
		// End:0x57
		case 1:
			OutX = __NFUN_172__(__NFUN_175__(CanvasWidth, XL), float(2));
			// End:0x86
			break;
		// End:0x83
		case 2:
			OutX = __NFUN_175__(__NFUN_171__(CategoryFormats[Category].XP, CanvasWidth), XL);
			// End:0x86
			break;
		// End:0xFFFF
		default:
			break;
	}
	switch(CategoryFormats[Category].VAlign)
	{
		// End:0xBD
		case 0:
			OutY = __NFUN_171__(CategoryFormats[Category].YP, CanvasHeight);
			// End:0x10C
			break;
		// End:0xDD
		case 1:
			OutY = __NFUN_172__(__NFUN_175__(CanvasHeight, YL), float(2));
			// End:0x10C
			break;
		// End:0x109
		case 2:
			OutY = __NFUN_175__(__NFUN_171__(CategoryFormats[Category].YP, CanvasHeight), YL);
			// End:0x10C
			break;
		// End:0xFFFF
		default:
			break;
	}
	switch(CategoryFormats[Category].Stack)
	{
		// End:0x126
		case 0:
			// End:0x163
			break;
		// End:0x143
		case 1:
			__NFUN_185__(OutY, __NFUN_171__(YL, float(CatItem)));
			// End:0x163
			break;
		// End:0x160
		case 2:
			__NFUN_184__(OutY, __NFUN_171__(YL, float(CatItem)));
			// End:0x163
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
