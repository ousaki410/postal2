Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserGSpyBanner.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super.BeforePaint(C, X, Y);
	BannerHeight = __NFUN_171__(WinHeight, 0.9000000);
	Scale = __NFUN_172__(BannerHeight, float(GameSpyBanner.VSize));
	BannerWidth = __NFUN_171__(float(GameSpyBanner.USize), Scale);
	return;
}
