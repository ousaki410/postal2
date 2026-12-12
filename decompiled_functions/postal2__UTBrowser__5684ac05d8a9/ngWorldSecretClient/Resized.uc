Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.ngWorldSecretClient.Resized'
function Resized()
{
	local int ControlWidth;

	ControlWidth = __NFUN_144__(int(__NFUN_172__(WinWidth, float(4))), 3);
	ControlPos = __NFUN_145__(int(__NFUN_175__(WinWidth, float(ControlWidth))), 2);
	ExplainArea.SetSize(float(ControlWidth), ExplainAreaHeight);
	ExplainArea.WinLeft = float(ControlPos);
	PassEdit.SetSize(float(ControlWidth), ControlHeight);
	PassEdit.WinLeft = float(ControlPos);
	PassEdit.EditBoxWidth = 110.0000000;
	OKButton.WinLeft = __NFUN_175__(WinWidth, float(52));
	OKButton.WinTop = __NFUN_175__(WinHeight, float(20));
	return;
}
