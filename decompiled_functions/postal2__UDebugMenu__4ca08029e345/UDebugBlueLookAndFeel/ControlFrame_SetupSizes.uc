Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugBlueLookAndFeel.ControlFrame_SetupSizes'
function ControlFrame_SetupSizes()
{
	local @NULL W;

	B = EditBoxBevel;
	W.Framed.WinLeft = float(MiscBevelL[B].W);
	W.Framed.WinTop = float(MiscBevelT[B].H);
	W.Framed.SetSize(__NFUN_175__(__NFUN_175__(W.WinWidth, float(MiscBevelL[B].W)), float(MiscBevelR[B].W)), __NFUN_175__(__NFUN_175__(W.WinHeight, float(MiscBevelT[B].H)), float(MiscBevelB[B].H)));
	return;
}
