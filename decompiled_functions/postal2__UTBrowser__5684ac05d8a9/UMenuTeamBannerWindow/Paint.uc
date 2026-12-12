Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuTeamBannerWindow.Paint'
function Paint()
{
	local @NULL C;

	// End:0x9D
	if(__NFUN_119__(Banner, none))
	{
		C.DrawColor.R = 255;
		C.DrawColor.G = 255;
		C.DrawColor.B = 255;
		C.DrawColor.A = 255;
		W = WinWidth;
		H = WinHeight;
		DrawStretchedTexture(C, 0.0000000, 0.0000000, W, H, Banner);
	}
	return;
}
