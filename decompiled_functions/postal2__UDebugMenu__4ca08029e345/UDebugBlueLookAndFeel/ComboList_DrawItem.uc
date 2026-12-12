Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugBlueLookAndFeel.ComboList_DrawItem'
function ComboList_DrawItem()
{
	local @NULL Combo;

	C.SetDrawColor(255, 255, 255);
	// End:0xC2
	if(bSelected)
	{
		Combo.DrawClippedTexture(C, X, Y, Texture'UDebugMenu.Icons.BlueMenuHL');
		Combo.DrawStretchedTexture(C, __NFUN_174__(X, float(4)), Y, __NFUN_175__(W, float(8)), 16.0000000, Texture'UDebugMenu.Icons.BlueMenuHM');
		Combo.DrawClippedTexture(C, __NFUN_175__(__NFUN_174__(X, W), float(4)), Y, Texture'UDebugMenu.Icons.BlueMenuHR');
		C.SetDrawColor(0, 0, 0);		
	}
	else
	{
		C.SetDrawColor(0, 0, 0);
	}
	Combo.ClipText(C, __NFUN_174__(__NFUN_174__(X, float(Combo.TextBorder)), float(2)), __NFUN_174__(Y, float(3)), Text);
	return;
}
