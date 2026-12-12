Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.AnimalController.SetPlayerAsHero'
function SetPlayerAsHero()
{
	local @NULL PlayerPawn;

	// End:0x118
	if(__NFUN_130__(__NFUN_119__(PlayerPawn, none), __NFUN_114__(Hero, none)))
	{
		Hero = PlayerPawn;
		MyPawn.HeroTag = Hero.Tag;
		MyPawn.bPlayerIsFriend = true;
		MyPawn.bPlayerIsEnemy = false;
		p2p = P2Player(PlayerPawn.Controller);
		// End:0x118
		if(__NFUN_119__(p2p, none))
		{
			p2p.AddAnimalFriend(MyPawn);
			// End:0x102
			if(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)))
			{
				P2GameInfoSingle(Level.Game).TheGameState.AddPersistentPawn(MyPawn);
			}
			FPSPawn(Pawn).bIgnoreTimeDilation = true;
		}
	}
	return;
}
