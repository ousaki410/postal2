Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.GetAnimDancing'
simulated function GetAnimDancing()
{
	local name ReturnValue;

	// End:0x4C
	if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_129__(P2GameInfoSingle(Level.Game).GetClassicAnimations())))
	{
		fr = float(__NFUN_167__(7));		
	}
	else
	{
		fr = float(__NFUN_167__(3));
	}
	// End:0x6E
	if(__NFUN_180__(fr, float(0)))
	{
		return 's_dance1';		
	}
	else
	{
		// End:0x84
		if(__NFUN_180__(fr, float(1)))
		{
			return 's_dance2';			
		}
		else
		{
			// End:0x9B
			if(__NFUN_180__(fr, float(2)))
			{
				return 's_dance3';				
			}
			else
			{
				// End:0xB2
				if(__NFUN_180__(fr, float(3)))
				{
					return 'pl_dance_twerk';					
				}
				else
				{
					// End:0xC9
					if(__NFUN_180__(fr, float(4)))
					{
						return 'pl_clubdance1';						
					}
					else
					{
						// End:0xE0
						if(__NFUN_180__(fr, float(5)))
						{
							return 'pl_clubdance2';							
						}
						else
						{
							// End:0xF4
							if(__NFUN_180__(fr, float(6)))
							{
								return 'pl_clubdance3';
							}
						}
					}
				}
			}
		}
	}
	return;
}
