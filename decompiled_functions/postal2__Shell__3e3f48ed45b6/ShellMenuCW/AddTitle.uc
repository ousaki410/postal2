Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellMenuCW.AddTitle'
function AddTitle()
{
	local string strText;

	// End:0xB4
	if(__NFUN_123__(strText, ""))
	{
		ctl = ShellMenuChoice(CreateWindow(Class'Shell.ShellMenuChoice', BorderLeft, BorderTop, __NFUN_175__(__NFUN_175__(GetMenuWidth(), BorderLeft), BorderRight), TitleHeight));
		ctl.SetFont(Font);
		ctl.SetTextColor(ShellLookAndFeel(LookAndFeel).NormalTextColor);
		ctl.SetText(strText);
		ctl.bActive = false;
		ctl.Align = Align;
	}
	return;
}
