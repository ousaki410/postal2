Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuMutatorListBox.DrawItem'
function DrawItem()
{
	local @NULL C;

	// End:0xC7
	if(UMenuMutatorList(item).bSelected)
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
	ClipText(C, __NFUN_174__(X, float(2)), Y, UMenuMutatorList(item).MutatorName);
	return;
}
