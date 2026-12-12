Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.LauncherSeekingProjectileTrad.DetermineTarget'
function DetermineTarget()
{
	local @NULL FromHere;

	// End:0x99
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(Instigator, none), __NFUN_119__(PersonController(Instigator.Controller), none)), __NFUN_119__(PersonController(Instigator.Controller).Attacker, none)), __NFUN_151__(PersonController(Instigator.Controller).Attacker.Health, 0)))
	{
		keepp = PersonController(Instigator.Controller).Attacker;
	}
	// End:0x362
	if(__NFUN_114__(keepp, none))
	{
		keepdist = TargetRadius;
		// End:0x188
		if(__NFUN_119__(P2GameInfoSingle(Level.Game), none))
		{
			// End:0x184
			foreach __NFUN_312__(Class'FPSGame.FPSPawn', CheckP, TargetRadius, FromHere)
			{
				// End:0x183
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(CheckP, Instigator), __NFUN_151__(CheckP.Health, 0)), __NFUN_129__(CheckP.bPlayerIsFriend)))
				{
					// End:0x136
					if(__NFUN_114__(keepp, none))
					{
						keepp = CheckP;
						// End:0x183
						continue;
					}
					CheckDist = __NFUN_225__(__NFUN_216__(CheckP.Location, FromHere));
					// End:0x183
					if(__NFUN_176__(CheckDist, keepdist))
					{
						keepthreat = checkthreat;
						keepdist = CheckDist;
						keepp = CheckP;
					}
				}				
			}						
		}
		else
		{
			// End:0x1A7
			if(__NFUN_119__(Instigator, none))
			{
				ThisPlayer = Instigator.Controller;
			}
			UseCont = Level.ControllerList;
			J0x1BB:

			// End:0x362 [Loop If]
			if(__NFUN_119__(UseCont, none))
			{
				// End:0x34B
				if(__NFUN_130__(__NFUN_119__(UseCont, none), __NFUN_119__(UseCont.PlayerReplicationInfo, none)))
				{
					// End:0x34B
					if(__NFUN_130__(__NFUN_130__(__NFUN_119__(UseCont.Pawn, Instigator), __NFUN_151__(UseCont.Pawn.Health, 0)), __NFUN_132__(__NFUN_132__(__NFUN_114__(ThisPlayer.PlayerReplicationInfo, none), __NFUN_114__(ThisPlayer.PlayerReplicationInfo.Team, none)), __NFUN_155__(UseCont.PlayerReplicationInfo.Team.TeamIndex, ThisPlayer.PlayerReplicationInfo.Team.TeamIndex))))
					{
						// End:0x2E7
						if(__NFUN_114__(keepp, none))
						{
							keepdist = __NFUN_225__(__NFUN_216__(UseCont.Pawn.Location, FromHere));
							keepp = FPSPawn(UseCont.Pawn);							
						}
						else
						{
							CheckDist = __NFUN_225__(__NFUN_216__(UseCont.Pawn.Location, FromHere));
							// End:0x34B
							if(__NFUN_176__(CheckDist, keepdist))
							{
								keepthreat = checkthreat;
								keepdist = CheckDist;
								keepp = FPSPawn(UseCont.Pawn);
							}
						}
					}
				}
				UseCont = UseCont.nextController;
				// [Loop Continue]
				goto J0x1BB;
			}
		}
	}
	SetNewTarget(keepp);
	return;
}
