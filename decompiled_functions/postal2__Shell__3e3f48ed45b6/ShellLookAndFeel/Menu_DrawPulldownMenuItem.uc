Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellLookAndFeel.Menu_DrawPulldownMenuItem'
function Menu_DrawPulldownMenuItem()
{
	local @NULL M;

	C.SetDrawColor(255, 255, 255);
	item.ItemTop = __NFUN_174__(Y, M.WinTop);
	// End:0x91
	if(__NFUN_122__(item.Caption, "-"))
	{
		M.DrawStretchedTexture(C, X, __NFUN_174__(Y, __NFUN_172__(__NFUN_175__(H, float(2)), float(2))), W, 2.0000000, Texture'P2LookAndFeel.b_MenuLine');
		return;
	}
	C.Font = M.Root.Fonts[0];
	// End:0x160
	if(bSelected)
	{
		M.DrawClippedTexture(C, X, __NFUN_174__(Y, float(2)), Texture'P2LookAndFeel.b_MenuHL');
		M.DrawStretchedTexture(C, __NFUN_174__(X, float(4)), __NFUN_174__(Y, float(2)), __NFUN_175__(W, float(8)), 20.0000000, Texture'P2LookAndFeel.b_MenuHM');
		M.DrawClippedTexture(C, __NFUN_175__(__NFUN_174__(X, W), float(4)), __NFUN_174__(Y, float(2)), Texture'P2LookAndFeel.b_MenuHR');
	}
	// End:0x18A
	if(item.bDisabled)
	{
		C.SetDrawColor(96, 96, 96);		
	}
	else
	{
		C.SetDrawColor(0, 0, 0);
	}
	// End:0x1F8
	if(item.bChecked)
	{
		M.DrawClippedTexture(C, __NFUN_174__(X, float(1)), __NFUN_174__(Y, __NFUN_172__(__NFUN_175__(H, float(Texture'UWindow.Icons.MenuTick'.VSize)), float(2))), Texture'UWindow.Icons.MenuTick');
	}
	// End:0x25B
	if(__NFUN_119__(item.SubMenu, none))
	{
		M.DrawClippedTexture(C, __NFUN_175__(__NFUN_174__(X, W), float(9)), __NFUN_174__(Y, __NFUN_172__(__NFUN_175__(H, float(Texture'UWindow.Icons.MenuSubArrow'.VSize)), float(2))), Texture'UWindow.Icons.MenuSubArrow');
	}
	M.ClipText(C, __NFUN_174__(__NFUN_174__(X, float(M.TextBorder)), float(2)), __NFUN_174__(Y, float(3)), item.Caption, true);
	return;
}
