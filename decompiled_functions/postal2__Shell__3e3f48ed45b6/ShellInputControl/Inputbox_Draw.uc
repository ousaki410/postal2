Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellInputControl.Inputbox_Draw'
function Inputbox_Draw()
{
	local @NULL Box;

	B = LookAndFeel.EditBoxBevel;
	C.SetDrawColor(Box.clrBack.R, Box.clrBack.G, Box.clrBack.B, Box.clrBack.A);
	self.DrawMiscBevel(C, __NFUN_175__(Box.WinLeft, float(LookAndFeel.MiscBevelL[B].W)), Box.WinTop, __NFUN_174__(Box.WinWidth, float(__NFUN_146__(LookAndFeel.MiscBevelL[B].W, LookAndFeel.MiscBevelR[B].W))), Box.WinHeight, LookAndFeel.Misc, LookAndFeel.EditBoxBevel);
	C.SetDrawColor(255, 255, 255, 255);
	return;
}
