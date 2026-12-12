Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2PowerupPickup.Pickup.Touch'
function Touch()
{
	local @NULL Other;

	trig = Trigger(Other);
	// End:0x9F
	if(__NFUN_119__(trig, none))
	{
		// End:0x9F
		if(__NFUN_130__(trig.__NFUN_258__(Class, trig.ClassProximityType), bUseForErrands))
		{
			checkg = P2GameInfoSingle(Level.Game);
			// End:0x9A
			if(__NFUN_119__(checkg, none))
			{
				checkg.CheckForErrandCompletion(self, Other, Instigator, P2Player(Instigator.Controller), false);
			}
			__NFUN_279__();
			return;
		}
	}
	// End:0xF5
	if(ValidTouch(Other))
	{
		Copy = SpawnCopy(Pawn(Other));
		AnnouncePickup(Pawn(Other));
		Copy.PickupFunction(Pawn(Other));
		SetRespawn();		
	}
	else
	{
		CheapBounce(Other);
	}
	return;
}
