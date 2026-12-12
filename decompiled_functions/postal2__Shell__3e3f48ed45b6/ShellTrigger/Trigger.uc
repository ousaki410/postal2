Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ShellTrigger.Trigger'
function Trigger()
{
	local @NULL Other;

	P = Level.ControllerList;
	J0x14:

	// End:0xC9 [Loop If]
	if(__NFUN_119__(P, none))
	{
		// End:0xB2
		if(P.__NFUN_303__('PlayerController'))
		{
			shell = ShellRootWindow(PlayerController(P).Player.InteractionMaster.BaseMenu);
			// End:0xAF
			if(__NFUN_119__(shell, none))
			{
				// End:0x90
				if(__NFUN_154__(int(Command), int(0)))
				{
					shell.ShowMenu();					
				}
				else
				{
					// End:0xAF
					if(__NFUN_154__(int(Command), int(1)))
					{
						shell.HideMenu();
					}
				}
			}
			// [Explicit Break]
			goto J0xC9;
		}
		P = P.nextController;
		// [Loop Continue]
		goto J0x14;
	}
	J0xC9:

	return;
}
