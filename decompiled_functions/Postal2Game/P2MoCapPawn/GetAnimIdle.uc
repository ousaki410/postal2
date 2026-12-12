Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.GetAnimIdle'
simulated function GetAnimIdle()
{
	local name ReturnValue;

	// End:0x18
	if(__NFUN_255__(SpecialHoldStandAnim, 'None'))
	{
		return SpecialHoldStandAnim;		
	}
	else
	{
		// End:0x27
		if(bNoExtendedAnims)
		{
			return 'holding_idle';
		}
	}
	checkr = __NFUN_167__(19);
	Count = CountBoltons();
	// End:0x53
	if(__NFUN_151__(Count, 0))
	{
		bAdvancedAnims = false;		
	}
	else
	{
		bAdvancedAnims = true;
	}
	// End:0x70
	if(__NFUN_150__(checkr, 3))
	{
		return 's_idle_survey';		
	}
	else
	{
		// End:0x9F
		if(__NFUN_130__(__NFUN_130__(__NFUN_150__(checkr, 6), __NFUN_129__(bIsFeminine)), __NFUN_129__(bIsFemale)))
		{
			return 's_idle_crotch';			
		}
		else
		{
			// End:0xBF
			if(__NFUN_130__(__NFUN_150__(checkr, 9), bAdvancedAnims))
			{
				return 's_idle_shoe';				
			}
			else
			{
				// End:0xD4
				if(__NFUN_150__(checkr, 12))
				{
					return 's_idle_stretch';					
				}
				else
				{
					// End:0xE9
					if(__NFUN_150__(checkr, 15))
					{
						return 's_idle_watch';						
					}
					else
					{
						// End:0x109
						if(__NFUN_130__(__NFUN_150__(checkr, 17), bAdvancedAnims))
						{
							return 's_idle_speck';							
						}
						else
						{
							// End:0x126
							if(__NFUN_130__(__NFUN_152__(checkr, 18), bAdvancedAnims))
							{
								return 's_idle_speck2';
							}
						}
					}
				}
			}
		}
	}
	return;
}
