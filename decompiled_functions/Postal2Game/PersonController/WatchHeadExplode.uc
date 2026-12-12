Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.WatchHeadExplode'
function WatchHeadExplode()
{
	local @NULL Explodee;

	// End:0x9A
	if(__NFUN_130__(__NFUN_119__(Explodee, none), CanSeePawn(MyPawn, Explodee)))
	{
		// End:0x8F
		if(__NFUN_132__(__NFUN_114__(P2MoCapPawn(Explodee), none), __NFUN_155__(int(P2MoCapPawn(Explodee).MyRace), int(8))))
		{
			UseSafeRangeMin = __NFUN_171__(__NFUN_175__(1.0000000, MyPawn.Curiosity), MyPawn.SafeRangeMin);
			CheckToPuke(0.7000000,, StateChange);			
		}
		else
		{
			WatchFunnyThing(Explodee);
		}
	}
	return;
}
