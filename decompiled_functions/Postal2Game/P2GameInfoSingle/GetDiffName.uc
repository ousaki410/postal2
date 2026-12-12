Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.GetDiffName'
function GetDiffName()
{
	local int DiffIndex;

	// End:0x15
	if(__NFUN_150__(DiffIndex, 0))
	{
		DiffIndex = 0;		
	}
	else
	{
		// End:0x29
		if(__NFUN_151__(DiffIndex, 16))
		{
			DiffIndex = 16;
		}
	}
	// End:0x45
	if(VerifySeqTime())
	{
		EnhancedFlag = __NFUN_112__(EnhancedFlag, " [E]");
	}
	// End:0x7B
	if(InCustomMode())
	{
		return __NFUN_112__(__NFUN_112__(__NFUN_112__(__NFUN_112__(CustomDifficultyName, " ("), string(TheGameState.GameDifficulty)), ")"), EnhancedFlag);		
	}
	else
	{
		// End:0x8F
		if(InLudicrousDifficulty())
		{
			DiffIndex = 15;			
		}
		else
		{
			// End:0xBC
			if(__NFUN_130__(__NFUN_130__(InNightmareMode(), InInsanemode()), __NFUN_154__(DiffIndex, 10)))
			{
				DiffIndex = 14;				
			}
			else
			{
				// End:0xE9
				if(__NFUN_130__(__NFUN_130__(InNightmareMode(), InHestonmode()), __NFUN_154__(DiffIndex, 10)))
				{
					DiffIndex = 13;					
				}
				else
				{
					// End:0x10B
					if(__NFUN_130__(TheyHateMeMode(), __NFUN_154__(DiffIndex, 10)))
					{
						DiffIndex = 12;						
					}
					else
					{
						// End:0x12D
						if(__NFUN_130__(InInsanemode(), __NFUN_154__(DiffIndex, 10)))
						{
							DiffIndex = 11;							
						}
						else
						{
							// End:0x14C
							if(__NFUN_130__(InHestonmode(), __NFUN_154__(DiffIndex, 10)))
							{
								DiffIndex = 10;
							}
						}
					}
				}
			}
		}
	}
	return __NFUN_112__(DifficultyNames[DiffIndex], EnhancedFlag);
	return;
}
