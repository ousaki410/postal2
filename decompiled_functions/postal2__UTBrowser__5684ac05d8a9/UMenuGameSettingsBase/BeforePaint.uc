Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuGameSettingsBase.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super(UBrowserPageWindow).BeforePaint(C, X, Y);
	ControlLeft = __NFUN_172__(__NFUN_175__(WinWidth, __NFUN_172__(__NFUN_171__(ControlWidth, float(2)), float(3))), float(2));
	// End:0xA5
	if(bFragEditEnabled)
	{
		FragEdit.SetSize(__NFUN_174__(__NFUN_175__(ControlWidth, EditWidth), SmallEditBoxWidth), ControlHeight);
		FragEdit.WinLeft = ControlLeft;
		FragEdit.EditBoxWidth = SmallEditBoxWidth;
		FragEdit.SetTextColor(TC);
	}
	TimeEdit.SetSize(__NFUN_174__(__NFUN_175__(ControlWidth, EditWidth), SmallEditBoxWidth), ControlHeight);
	TimeEdit.WinLeft = ControlLeft;
	TimeEdit.EditBoxWidth = SmallEditBoxWidth;
	TimeEdit.SetTextColor(TC);
	return;
}
