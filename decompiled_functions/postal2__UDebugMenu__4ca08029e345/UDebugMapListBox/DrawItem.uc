Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugMapListBox.DrawItem'
function DrawItem()
{
	local @NULL C;

	// End:0x6D
	if(UDebugMapList(item).bSelected)
	{
		C.SetDrawColor(128, 0, 0);
		DrawStretchedTexture(C, X, Y, W, __NFUN_175__(H, float(1)), Texture'UWindow.WhiteTexture');
		C.SetDrawColor(255, 255, 255);		
	}
	else
	{
		C.SetDrawColor(0, 0, 0);
	}
	C.Font = Root.Fonts[0];
	ClipText(C, X, Y, UDebugMapList(item).DisplayName);
	return;
}
