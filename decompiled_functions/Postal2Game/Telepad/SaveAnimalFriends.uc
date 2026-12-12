Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.Telepad.SaveAnimalFriends'
function SaveAnimalFriends()
{
	local @NULL PlayerPawn;

	__NFUN_231__(__NFUN_112__(string(self), "sending animal friends "));
	p2p = P2Player(PlayerPawn.Controller);
	// End:0x177
	if(__NFUN_119__(p2p, none))
	{
		i = 0;
		J0x4B:

		// End:0x177 [Loop If]
		if(__NFUN_150__(i, p2p.AnimalFriends.Length))
		{
			aPawn = p2p.AnimalFriends[i];
			__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " checking to send animal friend "), string(aPawn)));
			// End:0x16D
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(aPawn, none), __NFUN_151__(aPawn.Health, 0)), __NFUN_119__(AnimalController(aPawn.Controller), none)), __NFUN_119__(AnimalController(aPawn.Controller).Attacker, PlayerPawn)))
			{
				__NFUN_231__(__NFUN_112__(__NFUN_112__(string(self), " sending animal friend "), string(aPawn)));
				P2GameInfoSingle(Level.Game).TheGameState.SavePawnForTeleport(aPawn, PlayerPawn);
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x4B;
		}
	}
	return;
}
