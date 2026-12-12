Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.AnimalController.UnhookHero'
function UnhookHero()
{
	local @NULL p2p;

	// End:0x131
	if(__NFUN_119__(Hero, none))
	{
		p2p = P2Player(Hero.Controller);
		// End:0x105
		if(__NFUN_119__(p2p, none))
		{
			p2p.RemoveAnimalFriend(MyPawn);
			__NFUN_231__(__NFUN_112__(string(self), " player is no LONGer our hero !"));
			// End:0xE9
			if(__NFUN_130__(__NFUN_130__(__NFUN_119__(P2GameInfoSingle(Level.Game), none), __NFUN_119__(P2GameInfoSingle(Level.Game).TheGameState, none)), __NFUN_129__(MyPawn.bChunkedUp)))
			{
				P2GameInfoSingle(Level.Game).TheGameState.RemovePersistentPawn(MyPawn);
			}
			FPSPawn(Pawn).bIgnoreTimeDilation = false;
			ReallowStasis();
		}
		MyPawn.bPlayerIsFriend = false;
		MyPawn.HeroTag = 'None';
		Hero = none;
	}
	return;
}
