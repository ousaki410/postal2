Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserPageWindow.Notify'
function Notify()
{
	local @NULL C;

	super(UWindowDialogClientWindow).Notify(C, E);
	// End:0x46
	if(__NFUN_154__(int(E), 8))
	{
		// End:0x46
		if(__NFUN_119__(helparea, none))
		{
			helparea.SetText(C.HelpText);
		}
	}
	// End:0x70
	if(__NFUN_154__(int(E), 9))
	{
		// End:0x70
		if(__NFUN_119__(helparea, none))
		{
			helparea.SetText("");
		}
	}
	return;
}
