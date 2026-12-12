Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.xWeaponListBox.DrawItem'
function DrawItem()
{
	local @NULL C;

	// End:0xC7
	if(xWeaponList(item).bSelected)
	{
		C.DrawColor.R = 0;
		C.DrawColor.G = 0;
		C.DrawColor.B = 128;
		DrawStretchedTexture(C, X, Y, W, __NFUN_175__(H, float(1)), Texture'UWindow.WhiteTexture');
		C.DrawColor.R = 255;
		C.DrawColor.G = 255;
		C.DrawColor.B = 255;		
	}
	else
	{
		C.DrawColor.R = 0;
		C.DrawColor.G = 0;
		C.DrawColor.B = 0;
	}
	C.Font = Root.Fonts[9];
	ClipText(C, __NFUN_174__(X, float(2)), Y, xWeaponList(item).WeaponName);
	return;
}
