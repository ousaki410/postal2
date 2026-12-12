Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTBrowserServerGrid.Compare'
function Compare()
{
	local @NULL t;

	switch(SortByColumn)
	{
		// End:0x90
		case Ver:
			// End:0x41
			if(__NFUN_154__(t.GameVer, B.GameVer))
			{
				return ByName(t, B);
			}
			// End:0x79
			if(__NFUN_153__(t.GameVer, B.GameVer))
			{
				// End:0x70
				if(bSortDescending)
				{
					return 1;					
				}
				else
				{
					return -1;
				}				
			}
			else
			{
				// End:0x8B
				if(bSortDescending)
				{
					return -1;					
				}
				else
				{
					return 1;
				}
			}
			// End:0x28A
			break;
		// End:0x18A
		case ngStats:
			// End:0x145
			if(__NFUN_242__(UTBrowserServerList(t).bNGWorldStatsActive, UTBrowserServerList(B).bNGWorldStatsActive))
			{
				// End:0x103
				if(__NFUN_242__(UTBrowserServerList(t).bNGWorldStats, UTBrowserServerList(B).bNGWorldStats))
				{
					return ByName(t, B);
				}
				// End:0x131
				if(UTBrowserServerList(t).bNGWorldStats)
				{
					// End:0x128
					if(bSortDescending)
					{
						return 1;						
					}
					else
					{
						return -1;
					}					
				}
				else
				{
					// End:0x143
					if(bSortDescending)
					{
						return -1;						
					}
					else
					{
						return 1;
					}
				}
			}
			// End:0x173
			if(UTBrowserServerList(t).bNGWorldStatsActive)
			{
				// End:0x16A
				if(bSortDescending)
				{
					return 1;					
				}
				else
				{
					return -1;
				}				
			}
			else
			{
				// End:0x185
				if(bSortDescending)
				{
					return -1;					
				}
				else
				{
					return 1;
				}
			}
			// End:0x28A
			break;
		// End:0x273
		case Password:
			// End:0x1CE
			if(__NFUN_124__(UTBrowserServerList(t).PasswordRequired, UTBrowserServerList(B).PasswordRequired))
			{
				return ByName(t, B);
			}
			// End:0x1FC
			if(__NFUN_124__(UTBrowserServerList(B).PasswordRequired, ""))
			{
				// End:0x1F6
				if(bSortDescending)
				{
					return 1;					
				}
				else
				{
					return -1;
				}
			}
			// End:0x22A
			if(__NFUN_124__(UTBrowserServerList(t).PasswordRequired, ""))
			{
				// End:0x228
				if(bSortDescending)
				{
					return -1;					
				}
				else
				{
					return 1;
				}
			}
			// End:0x25C
			if(__NFUN_124__(UTBrowserServerList(B).PasswordRequired, "?"))
			{
				// End:0x253
				if(bSortDescending)
				{
					return 1;					
				}
				else
				{
					return -1;
				}				
			}
			else
			{
				// End:0x26E
				if(bSortDescending)
				{
					return -1;					
				}
				else
				{
					return 1;
				}
			}
			// End:0x28A
			break;
		// End:0xFFFF
		default:
			return super.Compare(t, B);
			break;
	}	
	// Failed to format nests!:System.ArgumentOutOfRangeException: Index was out of range. Must be non-negative and less than the size of the collection. (Parameter 'index')
   at System.Collections.Generic.List`1.get_Item(Int32 index)
   at UELib.Core.UStruct.UByteCodeDecompiler.DecompileNests(Boolean outputAllRemainingNests)
   at UELib.Core.UStruct.UByteCodeDecompiler.Decompile()
	// 1 & Type:Switch Position:0x28A
	return;
	// Failed to format nests!:System.ArgumentOutOfRangeException: Index was out of range. Must be non-negative and less than the size of the collection. (Parameter 'index')
   at System.Collections.Generic.List`1.get_Item(Int32 index)
   at UELib.Core.UStruct.UByteCodeDecompiler.DecompileNests(Boolean outputAllRemainingNests)
   at UELib.Core.UStruct.UByteCodeDecompiler.Decompile()
	// 1 & Type:Switch Position:0x28A
	// Failed to format remaining nests!:System.ArgumentOutOfRangeException: Index was out of range. Must be non-negative and less than the size of the collection. (Parameter 'index')
   at System.Collections.Generic.List`1.get_Item(Int32 index)
   at UELib.Core.UStruct.UByteCodeDecompiler.DecompileNests(Boolean outputAllRemainingNests)
   at UELib.Core.UStruct.UByteCodeDecompiler.Decompile()
	// 1 & Type:Switch Position:0x28A
}
