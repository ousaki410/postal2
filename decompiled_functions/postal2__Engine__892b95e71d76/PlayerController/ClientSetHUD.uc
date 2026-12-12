Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.ClientSetHUD'
simulated function ClientSetHUD()
{
	local Class newHUDClass;

	// End:0x17
	if(__NFUN_119__(myHUD, none))
	{
		myHUD.__NFUN_279__();
	}
	// End:0x2C
	if(__NFUN_114__(newHUDClass, none))
	{
		myHUD = none;		
	}
	else
	{
		myHUD = __NFUN_278__(newHUDClass, self);
		// End:0x9C
		if(__NFUN_114__(myHUD, none))
		{
			__NFUN_231__(__NFUN_112__("PlayerController::ClientSetHUD(): Could not spawn a HUD of class ", string(newHUDClass)), 'Error');			
		}
		else
		{
			myHUD.SetScoreBoardClass(newScoringClass);
		}
	}
	return;
}
