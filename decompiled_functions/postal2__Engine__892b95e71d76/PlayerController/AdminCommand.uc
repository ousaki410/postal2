Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.AdminCommand'
function AdminCommand()
{
	local string CommandLine;

	// End:0x1B
	if(__NFUN_124__(CommandLine, "Logged"))
	{
		ReportAdmin();		
	}
	else
	{
		// End:0x4E
		if(__NFUN_124__(__NFUN_128__(CommandLine, 11), "AdminLogin "))
		{
			AdminLogin(__NFUN_127__(CommandLine, 11));
			ReportAdmin();			
		}
		else
		{
			// End:0x78
			if(__NFUN_124__(__NFUN_128__(CommandLine, 11), "AdminLogout"))
			{
				AdminLogout();
				ReportAdmin();				
			}
			else
			{
				// End:0xE6
				if(__NFUN_119__(Level.Game.AccessControl, none))
				{
					Level.Game.AccessControl.bReplyToGUI = true;
					Admin(CommandLine);
					Level.Game.AccessControl.bReplyToGUI = false;
				}
			}
		}
	}
	return;
}
