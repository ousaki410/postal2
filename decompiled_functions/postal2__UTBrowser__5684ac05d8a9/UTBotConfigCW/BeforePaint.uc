Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTBotConfigCW.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super(UBrowserPageWindow).BeforePaint(C, X, Y);
	ControlLeft = __NFUN_172__(__NFUN_175__(WinWidth, __NFUN_172__(__NFUN_171__(ControlWidth, float(2)), float(3))), float(2));
	C.Font = Root.Fonts[9];
	// End:0xC6
	if(__NFUN_119__(MinPlayersEdit, none))
	{
		MinPlayersEdit.SetSize(__NFUN_174__(__NFUN_175__(ControlWidth, EditWidth), float(25)), ControlHeight);
		MinPlayersEdit.WinLeft = ControlLeft;
		MinPlayersEdit.EditBoxWidth = 25.0000000;
		MinPlayersEdit.SetTextColor(TC);
	}
	SkillCombo.SetSize(__NFUN_174__(__NFUN_175__(ControlWidth, EditWidth), float(75)), __NFUN_174__(ControlHeight, float(3)));
	SkillCombo.EditBoxWidth = 75.0000000;
	SkillCombo.WinLeft = ControlLeft;
	SkillCombo.SetTextColor(TC);
	AutoSkillCheck.SetSize(CheckWidth, ControlHeight);
	AutoSkillCheck.WinLeft = ControlLeft;
	AutoFillCheck.SetSize(CheckWidth, ControlHeight);
	AutoFillCheck.WinLeft = ControlLeft;
	BalanceCheck.SetSize(CheckWidth, ControlHeight);
	BalanceCheck.WinLeft = ControlLeft;
	return;
}
