Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserMainWindow.Close'
function Close()
{
	local bool bByParent;

	// End:0x4C
	if(__NFUN_130__(__NFUN_119__(ClientArea, none), __NFUN_119__(ClientArea.ModalWindow, none)))
	{
		ClientArea.ModalWindow.Close();
		ClientArea.ModalWindow = none;		
	}
	else
	{
		// End:0x66
		if(__NFUN_119__(W, none))
		{
			W.Close();
		}
		// End:0x80
		if(__NFUN_119__(Root, none))
		{
			Root.GoBack();
		}
		// End:0x9B
		if(bStandaloneBrowser)
		{
			Root.ConsoleClose();			
		}
		else
		{
			super(UWindowWindow).Close(bByParent);
		}
	}
	return;
}
