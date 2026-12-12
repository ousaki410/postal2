Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserIRCUserListBox.DrawItem'
function DrawItem()
{
	local @NULL C;

	// End:0x7A
	if(__NFUN_114__(SelectedItem, item))
	{
		C.DrawColor.R = 0;
		C.DrawColor.G = 0;
		C.DrawColor.B = 128;
		DrawStretchedTexture(C, X, Y, W, __NFUN_175__(H, float(1)), Texture'UWindow.WhiteTexture');
	}
	C.DrawColor.R = 255;
	C.DrawColor.G = 255;
	C.DrawColor.B = 255;
	C.Font = Root.Fonts[8];
	// End:0xFF
	if(UBrowserIRCUserList(item).bChOp)
	{
		Prefix = "@";		
	}
	else
	{
		// End:0x122
		if(UBrowserIRCUserList(item).bVoice)
		{
			Prefix = "+";			
		}
		else
		{
			Prefix = "";
		}
	}
	ClipText(C, X, Y, __NFUN_112__(Prefix, UBrowserIRCUserList(item).NickName));
	return;
}
