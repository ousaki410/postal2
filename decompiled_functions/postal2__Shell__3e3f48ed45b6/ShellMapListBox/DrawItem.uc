Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMapListBox.DrawItem'
function DrawItem()
{
	local @NULL C;

	// End:0x6D
	if(ShellMapListItem(item).bSelected)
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
	ClipText(C, X, Y, ShellMapListItem(item).DisplayName);
	return;
}
