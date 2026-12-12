Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellLookAndFeel.ComboList_DrawItem'
function ComboList_DrawItem()
{
	local @NULL Combo;

	C.SetDrawColor(255, 255, 255);
	// End:0x100
	if(bSelected)
	{
		Combo.DrawStretchedTexture(C, X, Y, 4.0000000, float(__NFUN_146__(Combo.ItemHeight, 1)), Texture'P2LookAndFeel.b_MenuHL');
		Combo.DrawStretchedTexture(C, __NFUN_174__(X, float(4)), Y, __NFUN_175__(W, float(8)), float(__NFUN_146__(Combo.ItemHeight, 1)), Texture'P2LookAndFeel.b_MenuHM');
		Combo.DrawStretchedTexture(C, __NFUN_175__(__NFUN_174__(X, W), float(4)), Y, 4.0000000, float(__NFUN_146__(Combo.ItemHeight, 1)), Texture'P2LookAndFeel.b_MenuHR');
		C.SetDrawColor(0, 0, 0);		
	}
	else
	{
		C.SetDrawColor(0, 0, 0);
	}
	Combo.TextSize(C, "A", tW, tH);
	Combo.ClipText(C, __NFUN_174__(__NFUN_174__(X, float(Combo.TextBorder)), float(2)), __NFUN_174__(Y, __NFUN_172__(__NFUN_175__(float(Combo.ItemHeight), tH), float(2))), Text);
	return;
}
