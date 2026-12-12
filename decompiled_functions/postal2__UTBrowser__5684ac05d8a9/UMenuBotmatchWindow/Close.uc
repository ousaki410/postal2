Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UMenuBotmatchWindow.Close'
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
		// End:0xAC
		if(__NFUN_130__(__NFUN_119__(UMenuBotmatchClientWindow(ClientArea), none), __NFUN_119__(UMenuBotmatchClientWindow(ClientArea).MessageBoxWindow, none)))
		{
			UMenuBotmatchClientWindow(ClientArea).MessageBoxWindow.Close();
			UMenuBotmatchClientWindow(ClientArea).MessageBoxWindow = none;			
		}
		else
		{
			super(UWindowWindow).Close(bByParent);
		}
	}
	return;
}
