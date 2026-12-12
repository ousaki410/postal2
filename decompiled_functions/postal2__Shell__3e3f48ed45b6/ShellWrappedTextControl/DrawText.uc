Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellWrappedTextControl.DrawText'
function DrawText()
{
	local @NULL C;

	// End:0x37
	if(__NFUN_242__(bHCenter, false))
	{
		WrapClipText(C, __NFUN_174__(TextX, fOffX), __NFUN_174__(TextY, fOffY), Text);		
	}
	else
	{
		Reg.X = int(__NFUN_174__(float(regCenter.X), fOffX));
		Reg.Y = int(__NFUN_174__(float(regCenter.Y), fOffY));
		Reg.W = regCenter.W;
		Reg.H = regCenter.H;
		WrapCenterClipText(C, Reg, Text);
	}
	return;
}
