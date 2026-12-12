Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.ProgressCommand'
event ProgressCommand()
{
	local string Cmd;

	P = __NFUN_126__(Cmd, ":");
	C = __NFUN_128__(Cmd, P);
	V = __NFUN_234__(Cmd, __NFUN_147__(__NFUN_147__(__NFUN_125__(Cmd), P), 1));
	// End:0xA0
	if(__NFUN_130__(__NFUN_123__(V, "connecting"), __NFUN_123__(V, "receiving")))
	{
		__NFUN_231__(__NFUN_168__(__NFUN_168__("PlayerController::ProgressCommand", Msg1), Msg2));
	}
	// End:0x246
	if(__NFUN_124__(C, "menu"))
	{
		// End:0xF0
		if(__NFUN_124__(V, "cancel"))
		{
			Player.InteractionMaster.BaseMenu.GoToErrorWindow(Msg1, Msg2);			
		}
		else
		{
			// End:0x134
			if(__NFUN_124__(V, "receiving"))
			{
				Player.InteractionMaster.BaseMenu.GoToConnectingWindow(Msg1, Msg2, true);				
			}
			else
			{
				// End:0x192
				if(__NFUN_124__(V, "connecting"))
				{
					// End:0x18F
					if(__NFUN_155__(int(Level.LevelAction), int(3)))
					{
						Player.InteractionMaster.BaseMenu.GoToConnectingWindow(Msg1, Msg2, false);
					}					
				}
				else
				{
					// End:0x1C9
					if(__NFUN_124__(V, "upgrade"))
					{
						Player.InteractionMaster.BaseMenu.GoToUpgradeWindow();						
					}
					else
					{
						// End:0x21B
						if(__NFUN_124__(V, "kick"))
						{
							ConsoleCommand("disconnect");
							Player.InteractionMaster.BaseMenu.GoToErrorWindow(Msg1, Msg2, true);							
						}
						else
						{
							Player.InteractionMaster.BaseMenu.GoToErrorWindow(Msg1, Msg2);
						}
					}
				}
			}
		}
	}
	return;
}
