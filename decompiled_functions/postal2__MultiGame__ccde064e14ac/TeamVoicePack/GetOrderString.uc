Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.TeamVoicePack.GetOrderString'
static function GetOrderString()
{
	local int i;

	// End:0x0F
	if(__NFUN_151__(i, 9))
	{
		return "";
	}
	// End:0x98
	if(__NFUN_154__(i, 2))
	{
		// End:0x5E
		if(__NFUN_122__(GameType, "Capture the Flag"))
		{
			// End:0x52
			if(__NFUN_123__(default.OrderAbbrev[10], ""))
			{
				return default.OrderAbbrev[10];				
			}
			else
			{
				return default.OrderString[10];
			}			
		}
		else
		{
			// End:0x98
			if(__NFUN_122__(GameType, "Domination"))
			{
				// End:0x8F
				if(__NFUN_123__(default.OrderAbbrev[11], ""))
				{
					return default.OrderAbbrev[11];					
				}
				else
				{
					return default.OrderString[11];
				}
			}
		}
	}
	// End:0xB6
	if(__NFUN_123__(default.OrderAbbrev[i], ""))
	{
		return default.OrderAbbrev[i];
	}
	return default.OrderString[i];
	return;
}
