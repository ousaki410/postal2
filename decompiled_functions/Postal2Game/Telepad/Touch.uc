Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.Telepad.Touch'
simulated function Touch()
{
	local @NULL Other;

	// End:0x18E
	if(bEnabled)
	{
		bStasis = false;
		// End:0x18E
		if(__NFUN_130__(Other.bCanTeleport, __NFUN_242__(Other.PreTeleport(self), false)))
		{
			// End:0x18E
			if(__NFUN_132__(__NFUN_153__(__NFUN_126__(URL, "/"), 0), __NFUN_153__(__NFUN_126__(URL, "#"), 0)))
			{
				PlayerPawn = P2Pawn(Other);
				// End:0x18E
				if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_154__(int(Role), int(ROLE_Authority)), __NFUN_119__(PlayerPawn, none)), PlayerPawn.IsHumanControlled()), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)))
				{
					// End:0x118
					if(__NFUN_129__(P2GameInfoSingle(Level.Game).WillPlayerBeDivertedHome(URL, bRealLevelExit)))
					{
						SaveNearbyPawns(PlayerPawn, TravelRadius, PlayerPawn.Location);
						SaveAnimalFriends(PlayerPawn);
					}
					// End:0x153
					if(__NFUN_119__(MyLinkpad, none))
					{
						MyLinkpad.SaveNearbyPawns(PlayerPawn, MyLinkpad.CollisionRadius, MyLinkpad.Location);
					}
					P2GameInfoSingle(Level.Game).SendPlayerLevelTransition(PlayerController(PlayerPawn.Controller), URL, bRealLevelExit);
				}
			}
		}
	}
	return;
}
