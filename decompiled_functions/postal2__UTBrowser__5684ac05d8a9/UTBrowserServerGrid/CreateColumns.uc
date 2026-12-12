Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTBrowserServerGrid.CreateColumns'
function CreateColumns()
{
	super.CreateColumns();
	ngStats = AddColumn(ngStatsName, 80.0000000);
	Password = AddColumn(PasswordName, 40.0000000);
	Ver = AddColumn(VersionName, 50.0000000);
	SortTypeSave = int(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "UTBrowser.UTBrowserServerGrid SortTypeSave")));
	SortDescendSave = int(GetPlayerOwner().ConsoleCommand(__NFUN_168__("get", "UTBrowser.UTBrowserServerGrid SortDescendSave")));
	// End:0xF7
	if(__NFUN_154__(SortDescendSave, 0))
	{
		bSortDescending = false;		
	}
	else
	{
		bSortDescending = true;
	}
	// End:0x118
	if(__NFUN_154__(SortTypeSave, 0))
	{
		SortByColumn = Server;		
	}
	else
	{
		// End:0x131
		if(__NFUN_154__(SortTypeSave, 1))
		{
			SortByColumn = Ping;			
		}
		else
		{
			// End:0x14B
			if(__NFUN_154__(SortTypeSave, 2))
			{
				SortByColumn = MapName;				
			}
			else
			{
				// End:0x165
				if(__NFUN_154__(SortTypeSave, 3))
				{
					SortByColumn = Players;					
				}
				else
				{
					// End:0x17F
					if(__NFUN_154__(SortTypeSave, 4))
					{
						SortByColumn = ngStats;						
					}
					else
					{
						// End:0x199
						if(__NFUN_154__(SortTypeSave, 5))
						{
							SortByColumn = Ver;							
						}
						else
						{
							// End:0x1B3
							if(__NFUN_154__(SortTypeSave, 6))
							{
								SortByColumn = Password;								
							}
							else
							{
								// End:0x1CA
								if(__NFUN_154__(SortTypeSave, 7))
								{
									SortByColumn = GameType;
								}
							}
						}
					}
				}
			}
		}
	}
	return;
}
