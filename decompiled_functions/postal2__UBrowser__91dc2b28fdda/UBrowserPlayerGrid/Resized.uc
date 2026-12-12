Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserPlayerGrid.Resized'
function Resized()
{
	local float W;

	super(UWindowGrid).Resized();
	W = __NFUN_175__(WinWidth, VertSB.WinWidth);
	NameColumn.WinWidth = __NFUN_171__(W, 0.3200000);
	FragsColumn.WinWidth = __NFUN_171__(W, 0.0800000);
	PingColumn.WinWidth = __NFUN_171__(W, 0.0800000);
	TeamColumn.WinWidth = __NFUN_171__(W, 0.2400000);
	CharacterColumn.WinWidth = __NFUN_171__(W, 0.2000000);
	ngSecretColumn.WinWidth = __NFUN_171__(W, 0.0800000);
	return;
}
