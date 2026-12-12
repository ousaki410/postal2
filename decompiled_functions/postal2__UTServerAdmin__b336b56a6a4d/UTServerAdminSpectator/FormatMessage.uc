Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:348 Names Offset:64 Exports Count:412 Exports Offset:115643 Imports Count:133 Imports Offset:114451
GUID:9D90855E442CFCAE63FCD1B38BD2276F
Generations Count:1
Performing command: 'obj decompile UTServerAdmin.UTServerAdminSpectator.FormatMessage'
function FormatMessage()
{
	local @NULL PRI;

	// End:0xC7
	if(__NFUN_119__(PRI, none))
	{
		// End:0x39
		if(__NFUN_130__(__NFUN_254__(Type, 'Say'), __NFUN_114__(PRI, PlayerReplicationInfo)))
		{
			Message = Text;			
		}
		else
		{
			// End:0x6C
			if(__NFUN_254__(Type, 'Say'))
			{
				Message = __NFUN_112__(__NFUN_112__(PRI.PlayerName, ": "), Text);				
			}
			else
			{
				// End:0xA5
				if(__NFUN_254__(Type, 'TeamSay'))
				{
					Message = __NFUN_112__(__NFUN_112__(__NFUN_112__("[", PRI.PlayerName), "]: "), Text);					
				}
				else
				{
					Message = __NFUN_112__(__NFUN_112__(__NFUN_112__("(", string(Type)), ") "), Text);
				}
			}
		}		
	}
	else
	{
		// End:0xE4
		if(__NFUN_254__(Type, 'Console'))
		{
			Message = Text;			
		}
		else
		{
			Message = __NFUN_112__(__NFUN_112__(__NFUN_112__("(", string(Type)), ") "), Text);
		}
	}
	return Message;
	return;
}
