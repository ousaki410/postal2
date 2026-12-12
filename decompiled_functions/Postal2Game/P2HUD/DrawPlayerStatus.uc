Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawPlayerStatus'
simulated function DrawPlayerStatus()
{
	local @NULL Canvas;

	// End:0x20
	if(OurPlayer.IsReadyToCommitSuicide())
	{
		DrawSuicideHints(Canvas);		
	}
	else
	{
		// End:0x29B
		if(__NFUN_130__(__NFUN_119__(PawnOwner, none), __NFUN_132__(__NFUN_132__(__NFUN_119__(OurPlayer.ViewTarget, OurPlayer.Pawn), __NFUN_129__(OurPlayer.bBehindView)), OurPlayer.ThirdPersonView)))
		{
			p2g = P2GameInfo(Level.Game);
			DrawHurtBars(Canvas, Scale);
			DrawSniperBars(Canvas, Scale);
			// End:0xCE
			if(__NFUN_155__(int(CatnipActive), 0))
			{
				DrawSwirl(Canvas, catnipeffects);
			}
			// End:0xEB
			if(__NFUN_155__(int(StartActive), 0))
			{
				DrawSwirl(Canvas, startinjuries);
			}
			// End:0x108
			if(__NFUN_155__(int(WalkActive), 0))
			{
				DrawSwirl(Canvas, walkinjuries);
			}
			// End:0x125
			if(__NFUN_155__(int(StopActive), 0))
			{
				DrawSwirl(Canvas, stopinjuries);
			}
			// End:0x16F
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(StartActive), 0), __NFUN_154__(int(WalkActive), 0)), __NFUN_154__(int(StopActive), 0)), __NFUN_155__(int(GaryActive), 0)))
			{
				DrawSwirl(Canvas, garyeffects);
			}
			// End:0x293
			if(__NFUN_129__(bCriticalInfoOnly))
			{
				// End:0x24F
				if(__NFUN_114__(OurPlayer.ViewTarget, OurPlayer.Pawn))
				{
					viewstate = OurPlayer.HudViewState;
					// End:0x1D8
					if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
					{
						DrawPlayerWantedStatus(Canvas, Scale);
					}
					// End:0x1F3
					if(__NFUN_151__(viewstate, 0))
					{
						DrawHealthAndArmor(Canvas, Scale);
					}
					// End:0x20E
					if(__NFUN_151__(viewstate, 1))
					{
						DrawWeapon(Canvas, Scale);
					}
					// End:0x22A
					if(__NFUN_151__(viewstate, 2))
					{
						DrawInventory(Canvas, Scale);
					}
					// End:0x24F
					if(__NFUN_151__(OurPlayer.KillJobs.Length, 0))
					{
						DrawKillJobs(Canvas, Scale);
					}
				}
				// End:0x271
				if(OurPlayer.__NFUN_281__('PlayerWatchRocket'))
				{
					DrawRocketHints(Canvas);					
				}
				else
				{
					// End:0x293
					if(OurPlayer.ShowRadarAny())
					{
						DrawRadar(Canvas, Scale);
					}
				}
			}
			bDisplayOtherStuff = true;
		}
	}
	return bDisplayOtherStuff;
	return;
}
