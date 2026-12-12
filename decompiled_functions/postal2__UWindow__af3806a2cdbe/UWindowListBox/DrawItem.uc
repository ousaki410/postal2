Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowListBox.DrawItem'
function DrawItem()
{
	local @NULL C;

	// End:0x76
	if(UWindowListBoxItem(item).bSelected)
	{
		// End:0x5F
		if(__NFUN_129__(bNoSelectionBox))
		{
			C.DrawColor = SelectionBkgColor;
			DrawStretchedTexture(C, X, Y, W, __NFUN_175__(H, float(1)), Texture'UWindow.WhiteTexture');
		}
		C.DrawColor = SelectionColor;		
	}
	else
	{
		C.DrawColor = TextColor;
	}
	C.Font = Root.Fonts[Font];
	C.__NFUN_464__(UWindowListBoxItem(item).Caption, XL, YL);
	switch(Align)
	{
		// End:0xF3
		case 0:
			tX = __NFUN_174__(X, float(2));
		// End:0x119
		case 2:
			tX = __NFUN_172__(__NFUN_175__(__NFUN_175__(W, float(4)), XL), float(2));
			// End:0x143
			break;
		// End:0x140
		case 1:
			tX = __NFUN_175__(__NFUN_175__(__NFUN_175__(W, XL), W), float(2));
			// End:0x143
			break;
		// End:0xFFFF
		default:
			break;
	}
	ClipText(C, tX, Y, UWindowListBoxItem(item).Caption);
	return;
}
