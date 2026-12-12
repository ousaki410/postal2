Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMenuCW.AddSlider'
function AddSlider()
{
	local string strText;

	ctl = UWindowHSliderControl(CreateControl(Class'Shell.ShellSliderControl', GetNextItemPosX(), GetNextItemPosY(), ItemMaxWidth, ItemHeight));
	ctl.SetFont(Font);
	ctl.SetTextColor(ShellLookAndFeel(LookAndFeel).NormalTextColor);
	ctl.SetText(strText);
	ctl.SetHelpText(strHelp);
	ctl.bNoSlidingNotify = true;
	ctl.SetRange(float(MinVal), float(MaxVal), 1);
	ctl.Align = 0;
	ctl.SliderWidth = __NFUN_171__(ctl.WinWidth, fCommonCtlArea);
	ctl.bDisplayVal = true;
	ctl.SetValColor(SliderValColor);
	ctl.fTickLen = 2.0000000;
	AddItem(ctl, __NFUN_174__(ItemHeight, ItemSpacingY));
	return ctl;
	return;
}
