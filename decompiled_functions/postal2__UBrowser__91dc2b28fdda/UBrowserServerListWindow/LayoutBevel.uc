Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserServerListWindow.LayoutBevel'
function LayoutBevel()
{
	local @NULL C;

	C.Font = Root.Fonts[ControlFont];
	TextSize(C, ServerDetailsText, XL, YL);
	ServerDetailsCheck.SetSize(__NFUN_174__(XL, float(20)), ControlHeight);
	C.__NFUN_464__(JoinName, XL, YL);
	Join.SetSize(__NFUN_174__(XL, ButtonTextPadding), ControlHeight);
	C.__NFUN_464__(PingAllName, XL, YL);
	PingAll.SetSize(__NFUN_174__(XL, ButtonTextPadding), ControlHeight);
	C.__NFUN_464__(RefreshListName, XL, YL);
	RefreshList.SetSize(__NFUN_174__(XL, ButtonTextPadding), ControlHeight);
	UpdateBevel();
	return;
}
