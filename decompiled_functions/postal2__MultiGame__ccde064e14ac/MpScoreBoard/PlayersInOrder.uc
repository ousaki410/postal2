Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpScoreBoard.PlayersInOrder'
simulated function PlayersInOrder()
{
	local @NULL P1;

	// End:0x22
	if(P1.bOnlySpectator)
	{
		return P2.bOnlySpectator;
	}
	// End:0x36
	if(P2.bOnlySpectator)
	{
		return true;
	}
	// End:0x59
	if(__NFUN_177__(P1.Score, P2.Score))
	{
		return true;
	}
	// End:0x14F
	if(__NFUN_180__(P1.Score, P2.Score))
	{
		// End:0xA0
		if(__NFUN_151__(P1.Kills, P2.Kills))
		{
			return true;			
		}
		else
		{
			// End:0x14D
			if(__NFUN_154__(P1.Kills, P2.Kills))
			{
				// End:0xE4
				if(__NFUN_176__(P1.Deaths, P2.Deaths))
				{
					return true;
				}
				// End:0x14B
				if(__NFUN_180__(P1.Deaths, P2.Deaths))
				{
					// End:0x149
					if(__NFUN_130__(__NFUN_119__(PlayerController(P2.Owner), none), __NFUN_119__(Viewport(PlayerController(P2.Owner).Player), none)))
					{
						return false;
					}
					return true;
				}
				return false;
			}
		}
		return false;
	}
	return false;
	return;
}
