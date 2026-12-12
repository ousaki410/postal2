Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuGameSettingsBase.SetupMapOptions'
function SetupMapOptions()
{
	// End:0x99
	if(bFragEditEnabled)
	{
		FragEdit = UWindowEditControl(CreateControl(Class'UWindow.UWindowEditControl', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
		FragEdit.SetText(FragText);
		FragEdit.SetHelpText(FragHelp);
		FragEdit.SetFont(9);
		FragEdit.SetNumericOnly(true);
		FragEdit.SetMaxLength(3);
		__NFUN_184__(ControlOffset, ControlHeight);
	}
	TimeEdit = UWindowEditControl(CreateControl(Class'UWindow.UWindowEditControl', ControlLeft, ControlOffset, ControlWidth, ControlHeight));
	TimeEdit.SetText(TimeText);
	TimeEdit.SetHelpText(TimeHelp);
	TimeEdit.SetFont(9);
	TimeEdit.SetNumericOnly(true);
	TimeEdit.SetMaxLength(3);
	__NFUN_184__(ControlOffset, ControlHeight);
	return;
}
