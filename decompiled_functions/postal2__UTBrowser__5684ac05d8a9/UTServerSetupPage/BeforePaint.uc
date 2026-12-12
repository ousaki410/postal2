Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTServerSetupPage.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super.BeforePaint(C, X, Y);
	GamePasswordEdit.SetSize(ControlWidth, ControlHeight);
	GamePasswordEdit.WinLeft = ControlLeft;
	GamePasswordEdit.EditBoxWidth = EditWidth;
	AdminPasswordEdit.SetSize(ControlWidth, ControlHeight);
	AdminPasswordEdit.WinLeft = ControlLeft;
	AdminPasswordEdit.EditBoxWidth = EditWidth;
	WebAdminPasswordEdit.SetSize(ControlWidth, ControlHeight);
	WebAdminPasswordEdit.WinLeft = ControlLeft;
	WebAdminPasswordEdit.EditBoxWidth = EditWidth;
	WebAdminUsernameEdit.SetSize(ControlWidth, ControlHeight);
	WebAdminUsernameEdit.WinLeft = ControlLeft;
	WebAdminUsernameEdit.EditBoxWidth = EditWidth;
	EnableWebserverCheck.SetSize(CheckWidth, ControlHeight);
	EnableWebserverCheck.WinLeft = ControlLeft;
	ListenPortEdit.SetSize(__NFUN_174__(__NFUN_175__(ControlWidth, EditWidth), SmallEditBoxWidth), ControlHeight);
	ListenPortEdit.WinLeft = ControlLeft;
	ListenPortEdit.EditBoxWidth = SmallEditBoxWidth;
	GamePasswordEdit.SetTextColor(TC);
	AdminPasswordEdit.SetTextColor(TC);
	WebAdminPasswordEdit.SetTextColor(TC);
	WebAdminUsernameEdit.SetTextColor(TC);
	EnableWebserverCheck.SetTextColor(TC);
	ListenPortEdit.SetTextColor(TC);
	return;
}
