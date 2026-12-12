Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWZombieController.SetPlayerAsHero'
function SetPlayerAsHero()
{
	local @NULL PlayerPawn;

	// End:0x13A
	if(__NFUN_130__(__NFUN_119__(PlayerPawn, none), __NFUN_114__(Hero, none)))
	{
		Hero = PlayerPawn;
		ZPawn.HeroTag = Hero.Tag;
		ZPawn.bPlayerIsFriend = true;
		ZPawn.bPlayerIsEnemy = false;
		awp = AWPlayer(PlayerPawn.Controller);
		// End:0x13A
		if(__NFUN_119__(awp, none))
		{
			awp.AddAWFriend(ZPawn);
			// End:0x102
			if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)))
			{
				P2GameInfoSingle(Level.Game).TheGameState.AddPersistentPawn(ZPawn);
			}
			FPSPawn(Pawn).bIgnoreTimeDilation = true;
			ZPawn.bCanTeleportWithPlayer = true;
			ZPawn.bKeepForMovie = false;
		}
	}
	return;
}
