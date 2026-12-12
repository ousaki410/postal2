Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTServerSetupPage.Created'
function Created()
{
	bInitialized = false;
	super.Created();
	GamePasswordEdit = UWindowEditControl(CreateControl(Class'UWindow.UWindowEditControl', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
	GamePasswordEdit.SetText(GamePasswordText);
	GamePasswordEdit.SetHelpText(GamePasswordHelp);
	GamePasswordEdit.SetFont(ControlFont);
	GamePasswordEdit.SetNumericOnly(false);
	GamePasswordEdit.SetMaxLength(16);
	GamePasswordEdit.SetDelayedNotify(true);
	GamePasswordEdit.SetValue(GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("get", "Engine.AccessControl"), "GamePassword")));
	__NFUN_184__(ControlOffset, ControlHeight);
	AdminPasswordEdit = UWindowEditControl(CreateControl(Class'UWindow.UWindowEditControl', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
	AdminPasswordEdit.SetText(AdminPasswordText);
	AdminPasswordEdit.SetHelpText(AdminPasswordHelp);
	AdminPasswordEdit.SetFont(ControlFont);
	AdminPasswordEdit.SetNumericOnly(false);
	AdminPasswordEdit.SetMaxLength(16);
	AdminPasswordEdit.SetDelayedNotify(true);
	AdminPasswordEdit.SetValue(Class'UTBrowser.UMenuBotmatchClientWindow'.default.AdminPassword);
	__NFUN_184__(ControlOffset, __NFUN_171__(ControlHeight, 1.5000000));
	EnableWebserverCheck = UWindowCheckbox(CreateControl(Class'UWindow.UWindowCheckbox', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
	EnableWebserverCheck.SetText(EnableWebserverText);
	EnableWebserverCheck.SetHelpText(EnableWebserverHelp);
	EnableWebserverCheck.SetFont(ControlFont);
	EnableWebserverCheck.Align = 0;
	EnableWebserverCheck.bChecked = Class'UWeb.WebServer'.default.bEnabled;
	__NFUN_184__(ControlOffset, ControlHeight);
	WebAdminUsernameEdit = UWindowEditControl(CreateControl(Class'UWindow.UWindowEditControl', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
	WebAdminUsernameEdit.SetText(WebAdminUsernameText);
	WebAdminUsernameEdit.SetHelpText(WebAdminUsernameHelp);
	WebAdminUsernameEdit.SetFont(ControlFont);
	WebAdminUsernameEdit.SetNumericOnly(false);
	WebAdminUsernameEdit.SetMaxLength(16);
	WebAdminUsernameEdit.SetDelayedNotify(true);
	WebAdminUsernameEdit.SetValue(Class'UTServerAdmin.UTServerAdmin'.default.AdminUsername);
	__NFUN_184__(ControlOffset, ControlHeight);
	WebAdminPasswordEdit = UWindowEditControl(CreateControl(Class'UWindow.UWindowEditControl', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
	WebAdminPasswordEdit.SetText(WebAdminPasswordText);
	WebAdminPasswordEdit.SetHelpText(WebAdminPasswordHelp);
	WebAdminPasswordEdit.SetFont(ControlFont);
	WebAdminPasswordEdit.SetNumericOnly(false);
	WebAdminPasswordEdit.SetMaxLength(16);
	WebAdminPasswordEdit.SetDelayedNotify(true);
	WebAdminPasswordEdit.SetValue(Class'UTServerAdmin.UTServerAdmin'.default.AdminPassword);
	__NFUN_184__(ControlOffset, ControlHeight);
	ListenPortEdit = UWindowEditControl(CreateControl(Class'UWindow.UWindowEditControl', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
	ListenPortEdit.SetText(ListenPortText);
	ListenPortEdit.SetHelpText(ListenPortHelp);
	ListenPortEdit.SetFont(ControlFont);
	ListenPortEdit.SetNumericOnly(true);
	ListenPortEdit.SetMaxLength(16);
	ListenPortEdit.SetDelayedNotify(true);
	ListenPortEdit.SetValue(string(Class'UWeb.WebServer'.default.ListenPort));
	__NFUN_184__(ControlOffset, ControlHeight);
	ShowOrHideWebAdminOptions();
	bInitialized = true;
	return;
}
