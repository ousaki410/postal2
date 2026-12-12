Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ACTION_ShellMenu.InitActionFor'
function InitActionFor()
{
	local @NULL C;

	shell = ShellRootWindow(GetPlayer(C).Player.InteractionMaster.BaseMenu);
	// End:0x11D
	if(__NFUN_119__(shell, none))
	{
		// End:0x93
		if(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(Command), int(0)), __NFUN_114__(shell.openWindow, none)), __NFUN_129__(shell.MyMenu.WindowIsVisible())))
		{
			shell.ShowMenu();			
		}
		else
		{
			// End:0xB5
			if(__NFUN_154__(int(Command), int(1)))
			{
				shell.HideMenu();				
			}
			else
			{
				// End:0xD7
				if(__NFUN_154__(int(Command), int(2)))
				{
					shell.QuitCurrentGame();					
				}
				else
				{
					// End:0xFE
					if(__NFUN_154__(int(Command), int(3)))
					{
						shell.JumpToMenu(WhichMenu);						
					}
					else
					{
						// End:0x11D
						if(__NFUN_154__(int(Command), int(4)))
						{
							shell.Precache();
						}
					}
				}
			}
		}
	}
	return false;
	return;
}
