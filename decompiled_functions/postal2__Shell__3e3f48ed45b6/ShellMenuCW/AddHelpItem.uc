Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMenuCW.AddHelpItem'
function AddHelpItem()
{
	local @NULL ReturnValue;

	HintFont = GetHintFont();
	ctl = ShellWrappedTextControl(CreateControl(Class'Shell.ShellWrappedTextControl', 0.0000000, GetNextItemPosY(), GetMenuWidth(), __NFUN_171__(__NFUN_174__(ItemHeight, ItemSpacingY), float(HintLines))));
	ctl.SetFont(HintFont);
	ctl.Font = HintFont;
	ctl.SetTextColor(HintColor);
	ctl.bActive = false;
	ctl.bShadow = false;
	return ctl;
	return;
}
