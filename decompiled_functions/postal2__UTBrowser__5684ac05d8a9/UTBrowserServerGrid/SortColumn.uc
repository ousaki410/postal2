Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTBrowserServerGrid.SortColumn'
function SortColumn()
{
	local @NULL Column;

	super.SortColumn(Column);
	// End:0x1E
	if(bSortDescending)
	{
		SortDescendSave = 1;		
	}
	else
	{
		SortDescendSave = 0;
	}
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "UTBrowser.UTBrowserServerGrid SortDescendSave"), string(SortDescendSave)));
	// End:0x8E
	if(__NFUN_114__(Column, Server))
	{
		SortTypeSave = 0;		
	}
	else
	{
		// End:0xA7
		if(__NFUN_114__(Column, Ping))
		{
			SortTypeSave = 1;			
		}
		else
		{
			// End:0xC1
			if(__NFUN_114__(Column, MapName))
			{
				SortTypeSave = 2;				
			}
			else
			{
				// End:0xDB
				if(__NFUN_114__(Column, Players))
				{
					SortTypeSave = 3;					
				}
				else
				{
					// End:0xF5
					if(__NFUN_114__(Column, ngStats))
					{
						SortTypeSave = 4;						
					}
					else
					{
						// End:0x10F
						if(__NFUN_114__(Column, Ver))
						{
							SortTypeSave = 5;							
						}
						else
						{
							// End:0x129
							if(__NFUN_114__(Column, Password))
							{
								SortTypeSave = 6;								
							}
							else
							{
								// End:0x140
								if(__NFUN_114__(Column, GameType))
								{
									SortTypeSave = 7;
								}
							}
						}
					}
				}
			}
		}
	}
	GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "UTBrowser.UTBrowserServerGrid SortTypeSave"), string(SortTypeSave)));
	UBrowserServerListWindow(GetParent(Class'UBrowser.UBrowserServerListWindow')).PingedList.Sort();
	return;
}
