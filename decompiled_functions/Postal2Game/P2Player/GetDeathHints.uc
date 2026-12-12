Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.GetDeathHints'
function GetDeathHints()
{
	local array<@NULL> strs;

	// End:0x0D
	if(__NFUN_114__(MyPawn, none))
	{
		return false;
	}
	// End:0x2A8
	if(__NFUN_130__(__NFUN_130__(__NFUN_132__(__NFUN_177__(DamageRate, 18.0000000), __NFUN_130__(__NFUN_114__(MyPawn.DyingDamageType, Class'BaseFX.OnFireDamage'), __NFUN_129__(P2GameInfo(Level.Game).bPlayerPissedHimselfOut))), __NFUN_177__(DamageTotal, float(30))), __NFUN_129__(bCommitedSuicide)))
	{
		// End:0xC6
		if(__NFUN_114__(MyPawn.DyingDamageType, Class'BaseFX.OnFireDamage'))
		{
			// End:0xC1
			if(__NFUN_129__(P2GameInfo(Level.Game).bPlayerPissedHimselfOut))
			{
				strs = FireDeathHints1;
				return true;				
			}
			else
			{
				return false;
			}			
		}
		else
		{
			// End:0x24E
			if(P2GameInfoSingle(Level.Game).InNightmareMode())
			{
				// End:0x1C5
				if(P2GameInfoSingle(Level.Game).InLudicrousMode())
				{
					// End:0x131
					if(P2GameInfoSingle(Level.Game).InClassicMode())
					{
						LudicrousHints1 = LudicrousHints1Alt;
					}
					switch(P2GameInfo(Level.Game).DeathMessageUseNum)
					{
						// End:0x161
						case 0:
							strs = LudicrousHints1;
							// End:0x1C2
							break;
						// End:0x173
						case 1:
							strs = LudicrousHints2;
							// End:0x1C2
							break;
						// End:0x186
						case 2:
							strs = LudicrousHints3;
							// End:0x1C2
							break;
						// End:0x199
						case 3:
							strs = LudicrousHints4;
							// End:0x1C2
							break;
						// End:0x1AC
						case 4:
							strs = LudicrousHints5;
							// End:0x1C2
							break;
						// End:0x1BF
						case 5:
							strs = LudicrousHints6;
							// End:0x1C2
							break;
						// End:0xFFFF
						default:
							break;
					}					
				}
				else
				{
					// End:0x1F3
					if(P2GameInfoSingle(Level.Game).InImpossibleMode())
					{
						strs = ImpossibleHints;						
					}
					else
					{
						switch(P2GameInfo(Level.Game).DeathMessageUseNum)
						{
							// End:0x223
							case 0:
								strs = POSTALHints1;
								// End:0x24B
								break;
							// End:0x235
							case 1:
								strs = POSTALHints2;
								// End:0x24B
								break;
							// End:0x248
							case 2:
								strs = POSTALHints3;
								// End:0x24B
								break;
							// End:0xFFFF
							default:
								break;
						}
					}
				}				
			}
			else
			{
				switch(P2GameInfo(Level.Game).DeathMessageUseNum)
				{
					// End:0x27E
					case 0:
						strs = DeathHints1;
						// End:0x2A6
						break;
					// End:0x290
					case 1:
						strs = DeathHints2;
						// End:0x2A6
						break;
					// End:0x2A3
					case 2:
						strs = DeathHints3;
						// End:0x2A6
						break;
					// End:0xFFFF
					default:
						break;
				}
			}
			return true;
		}
	}
	return false;
	return;
}
