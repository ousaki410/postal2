Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.ngWorldSecretClient.Paint'
function Paint()
{
	local @NULL C;

	super(UWindowDialogClientWindow).Paint(C, X, Y);
	t = GetLookAndFeelTexture();
	DrawUpBevel(C, 0.0000000, __NFUN_175__(WinHeight, float(22)), WinWidth, 22.0000000, t);
	return;
}
