Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugBlueLookAndFeel.Menu_DrawPulldownMenuItem'
function Menu_DrawPulldownMenuItem()
{
	local @NULL M;

	C.SetDrawColor(255, 255, 255);
	item.ItemTop = __NFUN_174__(Y, M.WinTop);
	// End:0x84
	if(__NFUN_122__(item.Caption, "-"))
	{
		M.DrawStretchedTexture(C, X, __NFUN_174__(Y, float(5)), W, 2.0000000, Texture'UDebugMenu.Icons.BlueMenuLine');
		return;
	}
	C.Font = M.Root.Fonts[0];
	// End:0x141
	if(bSelected)
	{
		M.DrawClippedTexture(C, X, Y, Texture'UDebugMenu.Icons.BlueMenuHL');
		M.DrawStretchedTexture(C, __NFUN_174__(X, float(4)), Y, __NFUN_175__(W, float(8)), 16.0000000, Texture'UDebugMenu.Icons.BlueMenuHM');
		M.DrawClippedTexture(C, __NFUN_175__(__NFUN_174__(X, W), float(4)), Y, Texture'UDebugMenu.Icons.BlueMenuHR');
	}
	// End:0x16B
	if(item.bDisabled)
	{
		C.SetDrawColor(96, 96, 96);		
	}
	else
	{
		C.SetDrawColor(0, 0, 0);
	}
	// End:0x1C0
	if(item.bChecked)
	{
		M.DrawClippedTexture(C, __NFUN_174__(X, float(1)), __NFUN_174__(Y, float(3)), Texture'UWindow.Icons.MenuTick');
	}
	// End:0x20A
	if(__NFUN_119__(item.SubMenu, none))
	{
		M.DrawClippedTexture(C, __NFUN_175__(__NFUN_174__(X, W), float(9)), __NFUN_174__(Y, float(3)), Texture'UWindow.Icons.MenuSubArrow');
	}
	M.ClipText(C, __NFUN_174__(__NFUN_174__(X, float(M.TextBorder)), float(2)), __NFUN_174__(Y, float(3)), item.Caption, true);
	return;
}
