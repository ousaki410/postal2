Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.ACTION_ShellMenu.GetActionString'
function GetActionString()
{
	local string ReturnValue;

	// End:0x28
	if(__NFUN_154__(int(Command), int(0)))
	{
		return __NFUN_168__(ActionString, "- show menu");		
	}
	else
	{
		// End:0x50
		if(__NFUN_154__(int(Command), int(1)))
		{
			return __NFUN_168__(ActionString, "- hide menu");			
		}
		else
		{
			// End:0x78
			if(__NFUN_154__(int(Command), int(2)))
			{
				return __NFUN_168__(ActionString, "- quit game");				
			}
			else
			{
				// End:0xAD
				if(__NFUN_154__(int(Command), int(3)))
				{
					return __NFUN_112__(__NFUN_168__(ActionString, "- jump to menu "), string(WhichMenu));					
				}
				else
				{
					// End:0xD4
					if(__NFUN_154__(int(Command), int(4)))
					{
						return __NFUN_168__(ActionString, "- precache");						
					}
					else
					{
						return __NFUN_168__(ActionString, "- unknown");
					}
				}
			}
		}
	}
	return;
}
