Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMenuCW.AddWrappedTextItem'
function AddWrappedTextItem()
{
	local array<@NULL> Text;

	ctl = ShellWrappedTextControl(CreateWindow(Class'Shell.ShellWrappedTextControl', GetNextItemPosX(), GetNextItemPosY(), ItemMaxWidth, Height));
	i = 0;
	J0x33:

	// End:0x77 [Loop If]
	if(__NFUN_150__(i, Text.Length))
	{
		ctl.Text = __NFUN_112__(ctl.Text, Text[i]);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x33;
	}
	// End:0x9B
	if(__NFUN_154__(int(Align), int(2)))
	{
		ctl.bHCenter = true;		
	}
	else
	{
		ctl.bHCenter = false;
	}
	ctl.SetFont(Font);
	ctl.Font = Font;
	ctl.TextColor = ShellLookAndFeel(LookAndFeel).NormalTextColor;
	AddItem(ctl, __NFUN_174__(Height, ItemSpacingY));
	return ctl;
	return;
}
