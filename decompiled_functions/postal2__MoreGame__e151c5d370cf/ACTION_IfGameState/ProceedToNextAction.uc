Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:697 Names Offset:64 Exports Count:755 Exports Offset:394514 Imports Count:265 Imports Offset:392177
GUID:C65388894FAC921394DBAC86B686DE18
Generations Count:1
Performing command: 'obj decompile MoreGame.ACTION_IfGameState.ProceedToNextAction'
function ProceedToNextAction()
{
	local @NULL C;

	Game = P2GameInfoSingle(C.Level.Game);
	// End:0x296
	if(__NFUN_119__(Game, none))
	{
		switch(test)
		{
			// End:0x63
			case 0:
				bResult = __NFUN_242__(Game.TheGameState.bFirstLevelOfGame, Is);
				// End:0x296
				break;
			// End:0x92
			case 1:
				bResult = __NFUN_242__(Game.TheGameState.bFirstLevelOfDay, Is);
				// End:0x296
				break;
			// End:0xC1
			case 2:
				bResult = __NFUN_242__(Game.TheGameState.bNiceDude, Is);
				// End:0x296
				break;
			// End:0xF1
			case 3:
				bResult = __NFUN_242__(__NFUN_154__(Game.GetCurrentDay(), __NFUN_147__(Number, 1)), Is);
				// End:0x296
				break;
			// End:0x11C
			case 5:
				bResult = __NFUN_242__(Game.IsDay(Name), Is);
				// End:0x296
				break;
			// End:0x147
			case 4:
				bResult = __NFUN_242__(Game.IsErrandCompleted(Name), Is);
				// End:0x296
				break;
			// End:0x172
			case 6:
				bResult = __NFUN_242__(Game.IsErrandActivate(Name), Is);
				// End:0x296
				break;
			// End:0x1A6
			case 7:
				bResult = __NFUN_242__(__NFUN_177__(Game.TheGameState.CopsWantPlayer(), float(0)), Is);
				// End:0x296
				break;
			// End:0x1D5
			case 8:
				bResult = __NFUN_242__(Game.TheGameState.bIsApocalypse, Is);
				// End:0x296
				break;
			// End:0x26A
			case 9:
				bResult = __NFUN_242__(__NFUN_154__(__NFUN_146__(__NFUN_146__(__NFUN_146__(__NFUN_146__(Game.TheGameState.PeopleKilled, Game.TheGameState.CatsKilled), Game.TheGameState.ElephantsKilled), Game.TheGameState.DogsKilled), Game.TheGameState.ZombiesKilledOverall), 0), Is);
				// End:0x296
				break;
			// End:0x290
			case 10:
				bResult = __NFUN_242__(Game.InLudicrousDifficulty(), Is);
				// End:0x296
				break;
			// End:0xFFFF
			default:
				// End:0x296
				break;
				break;
		}
	}
	__NFUN_161__(C.ActionNum, 1);
	// End:0x2BD
	if(__NFUN_129__(bResult))
	{
		ProceedToSectionEnd(C);
	}
	return;
}
