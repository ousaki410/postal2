Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuImage.Created'
function Created()
{
	// End:0x5A
	if(__NFUN_130__(__NFUN_177__(Root.WinWidth, default.MenuWidth), __NFUN_177__(Root.WinHeight, default.MenuHeight)))
	{
		MenuWidth = Root.WinWidth;
		MenuHeight = Root.WinHeight;
	}
	super.Created();
	// End:0x8C
	if(__NFUN_255__(TextureImageName, 'None'))
	{
		texImage = Texture(DynamicLoadObject(string(TextureImageName), Class'Engine.Texture'));
	}
	// End:0x212
	if(__NFUN_119__(texImage, none))
	{
		ImageArea = ShellBitmap(CreateWindow(Class'Shell.ShellBitmap', float(ImageLeftEdge), float(ImageTopEdge), __NFUN_175__(WinWidth, float(__NFUN_146__(ImageLeftEdge, ImageRightEdge))), __NFUN_175__(WinHeight, float(__NFUN_146__(ImageTopEdge, ImageBotEdge)))));
		ImageArea.MyMenu = self;
		ImageArea.bStretch = false;
		ImageArea.bAlpha = false;
		ImageArea.bFit = false;
		ImageArea.bCenter = false;
		ImageArea.bModernNoStretch = true;
		ImageArea.t = texImage;
		ImageArea.TileTex = TileTex;
		ImageArea.R.X = 0;
		ImageArea.R.Y = 0;
		ImageArea.R.W = ImageArea.t.USize;
		ImageArea.R.H = ImageArea.t.VSize;
		ImageArea.SendToBack();
		ImageArea.bAlwaysBehind = true;
	}
	SetButtonLocations(WinWidth, WinHeight, ImageArea.bModernNoStretch);
	return;
}
