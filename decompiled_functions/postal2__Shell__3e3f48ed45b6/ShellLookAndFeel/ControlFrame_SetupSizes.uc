Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellLookAndFeel.ControlFrame_SetupSizes'
function ControlFrame_SetupSizes()
{
	local @NULL W;

	B = EditBoxBevel;
	W.Framed.WinLeft = float(MiscBevelL[B].W);
	W.Framed.WinTop = float(MiscBevelT[B].H);
	W.Framed.SetSize(__NFUN_175__(__NFUN_175__(W.WinWidth, float(MiscBevelL[B].W)), float(MiscBevelR[B].W)), __NFUN_175__(__NFUN_175__(W.WinHeight, float(MiscBevelT[B].H)), float(MiscBevelB[B].H)));
	return;
}
