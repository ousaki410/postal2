Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuControlsEdit.AddKeyWidget'
function AddKeyWidget()
{
	local string strText;

	ctl = ShellInputControl(CreateControl(Class'Shell.ShellInputControl', GetNextItemPosX(), GetNextItemPosY(), ItemMaxWidth, ItemHeight));
	ctl.SetFont(Font);
	ctl.SetInputFont(-1, Font);
	ctl.SetTextColor(ShellLookAndFeel(LookAndFeel).NormalTextColor);
	ctl.SetInputTextColor(-1, ShellLookAndFeel(LookAndFeel).NormalTextColor);
	ctl.SetInputTextAlign(-1, 2);
	ctl.SetText(strText);
	ctl.TextY = __NFUN_175__(__NFUN_172__(ItemHeight, float(2)), float(8));
	ctl.SetHelpText(strHelp);
	ctl.Align = 0;
	ctl.iBindIndex = iBindIndex;
	AddItem(ctl, __NFUN_174__(ItemHeight, ItemSpacingY));
	return ctl;
	return;
}
