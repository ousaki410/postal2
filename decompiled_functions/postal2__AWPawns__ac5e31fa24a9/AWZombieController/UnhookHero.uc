Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.UnhookHero'
function UnhookHero()
{
	local @NULL awp;

	// End:0x13C
	if(__NFUN_119__(Hero, none))
	{
		awp = AWPlayer(Hero.Controller);
		// End:0xDD
		if(__NFUN_119__(awp, none))
		{
			awp.RemoveAWFriend(ZPawn);
			// End:0xC1
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_129__(ZPawn.bChunkedUp)))
			{
				P2GameInfoSingle(Level.Game).TheGameState.RemovePersistentPawn(ZPawn);
			}
			FPSPawn(Pawn).bIgnoreTimeDilation = false;
			ReallowStasis();
		}
		ZPawn.bPlayerIsFriend = false;
		ZPawn.HeroTag = 'None';
		ZPawn.bCanTeleportWithPlayer = false;
		ZPawn.bKeepForMovie = false;
		Hero = none;
		ZPawn.bTravel = false;
	}
	return;
}
