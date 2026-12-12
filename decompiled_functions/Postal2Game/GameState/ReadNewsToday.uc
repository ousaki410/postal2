Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.GameState.ReadNewsToday'
function ReadNewsToday()
{
	local int i;

	// End:0x16
	if(__NFUN_154__(CurrentDay, 0))
	{
		bReadMondayPaper = true;		
	}
	else
	{
		// End:0x2C
		if(__NFUN_154__(CurrentDay, 1))
		{
			bReadTuesdayPaper = true;			
		}
		else
		{
			// End:0x43
			if(__NFUN_154__(CurrentDay, 2))
			{
				bReadWednesdayPaper = true;				
			}
			else
			{
				// End:0x5A
				if(__NFUN_154__(CurrentDay, 3))
				{
					bReadThursdayPaper = true;					
				}
				else
				{
					// End:0x6E
					if(__NFUN_154__(CurrentDay, 4))
					{
						bReadFridayPaper = true;
					}
				}
			}
		}
	}
	// End:0x10F
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(bReadMondayPaper, bReadTuesdayPaper), bReadWednesdayPaper), bReadThursdayPaper), bReadFridayPaper))
	{
		// End:0x10F
		if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
		{
			P2GameInfoSingle(Level.Game).GetPlayer().GetEntryLevel().EvaluateAchievement(P2GameInfoSingle(Level.Game).GetPlayer(), 'Newspaper');
		}
	}
	return;
}
