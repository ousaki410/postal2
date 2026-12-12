Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuServerSetupPage.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super(UBrowserPageWindow).BeforePaint(C, X, Y);
	DedicatedCheck.SetSize(CheckWidth, ControlHeight);
	DedicatedCheck.WinLeft = ControlLeft;
	// End:0xB0
	if(__NFUN_119__(MaxPlayersEdit, none))
	{
		MaxPlayersEdit.SetSize(__NFUN_174__(__NFUN_175__(ControlWidth, EditWidth), SmallEditBoxWidth), ControlHeight);
		MaxPlayersEdit.WinLeft = ControlLeft;
		MaxPlayersEdit.EditBoxWidth = SmallEditBoxWidth;
		MaxPlayersEdit.SetTextColor(TC);
	}
	// End:0x11E
	if(__NFUN_119__(MaxSpectatorsEdit, none))
	{
		MaxSpectatorsEdit.SetSize(__NFUN_174__(__NFUN_175__(ControlWidth, EditWidth), SmallEditBoxWidth), ControlHeight);
		MaxSpectatorsEdit.WinLeft = ControlLeft;
		MaxSpectatorsEdit.EditBoxWidth = SmallEditBoxWidth;
		MaxSpectatorsEdit.SetTextColor(TC);
	}
	ServerNameEdit.SetSize(ControlWidth, ControlHeight);
	ServerNameEdit.WinLeft = ControlLeft;
	ServerNameEdit.EditBoxWidth = EditWidth;
	AdminNameEdit.SetSize(ControlWidth, ControlHeight);
	AdminNameEdit.WinLeft = ControlLeft;
	AdminNameEdit.EditBoxWidth = EditWidth;
	AdminEMailEdit.SetSize(ControlWidth, ControlHeight);
	AdminEMailEdit.WinLeft = ControlLeft;
	AdminEMailEdit.EditBoxWidth = EditWidth;
	DoUplinkCheck.SetSize(CheckWidth, ControlHeight);
	DoUplinkCheck.WinLeft = ControlLeft;
	ngWorldStatsCheck.SetSize(CheckWidth, ControlHeight);
	ngWorldStatsCheck.WinLeft = ControlLeft;
	DedicatedCheck.SetTextColor(TC);
	ServerNameEdit.SetTextColor(TC);
	AdminNameEdit.SetTextColor(TC);
	AdminEMailEdit.SetTextColor(TC);
	return;
}
