Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.PreBeginPlay'
simulated function PreBeginPlay()
{
	local @NULL cham;

	super(Pawn).PreBeginPlay();
	// End:0x46
	if(__NFUN_130__(__NFUN_130__(__NFUN_129__(bHasRef), __NFUN_119__(P2GameInfoSingle(Level.Game), none)), Level.IsDemoBuild()))
	{
		__NFUN_279__();		
	}
	else
	{
		// End:0x6F
		if(__NFUN_124__(__NFUN_128__(GetItemName(string(Skins[0])), 4), "XX__"))
		{
			bChameleon = true;			
		}
		else
		{
			bChameleon = false;
		}
		MyGender = 1;
		// End:0x90
		if(bIsFemale)
		{
			MyGender = 2;
		}
		MyRace = 1;
		// End:0xAC
		if(bIsBlack)
		{
			MyRace = 2;			
		}
		else
		{
			// End:0xC0
			if(bIsMexican)
			{
				MyRace = 3;				
			}
			else
			{
				// End:0xD4
				if(bIsAsian)
				{
					MyRace = 4;					
				}
				else
				{
					// End:0xE8
					if(bIsHindu)
					{
						MyRace = 5;						
					}
					else
					{
						// End:0xFC
						if(bIsFanatic)
						{
							MyRace = 6;							
						}
						else
						{
							// End:0x10D
							if(bIsAutomaton)
							{
								MyRace = 7;
							}
						}
					}
				}
			}
		}
		MyBody = 1;
		// End:0x126
		if(bIsFat)
		{
			MyBody = 2;
		}
		// End:0x18A
		if(__NFUN_130__(__NFUN_129__(bChameleon), __NFUN_119__(P2GameInfo(Level.Game), none)))
		{
			cham = P2GameInfo(Level.Game).GetChameleon();
			// End:0x18A
			if(__NFUN_119__(cham, none))
			{
				cham.Register(self);
			}
		}
	}
	return;
}
