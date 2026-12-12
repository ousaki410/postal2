Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2PowerupInv.UseTagToNearestActor'
function UseTagToNearestActor()
{
	local name UseTag;

	// End:0x19B
	if(__NFUN_255__(UseTag, 'None'))
	{
		Dist = 65535.0000000;
		keepdist = Dist;
		UseActor = none;
		// End:0x43
		if(bSearchPawns)
		{
			UseClass = Class'FPSGame.FPSPawn';			
		}
		else
		{
			UseClass = Class'Engine.Actor';
		}
		// End:0xED
		foreach __NFUN_304__(UseClass, CheckA, UseTag)
		{
			// End:0xEC
			if(__NFUN_130__(__NFUN_119__(CheckA, self), __NFUN_129__(CheckA.bDeleteMe)))
			{
				LastValid = CheckA;
				Dist = __NFUN_225__(__NFUN_216__(CheckA.Location, Location));
				// End:0xEC
				if(__NFUN_130__(__NFUN_176__(Dist, keepdist), __NFUN_132__(__NFUN_129__(bDoRand), __NFUN_178__(__NFUN_195__(), randval))))
				{
					keepdist = Dist;
					UseActor = CheckA;
				}
			}			
		}		
		// End:0x104
		if(__NFUN_114__(UseActor, none))
		{
			UseActor = LastValid;
		}
		// End:0x198
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_114__(UseActor, none), __NFUN_119__(P2GameInfo(Level.Game), none)), Level.Game.bIsSingleplayer), __NFUN_129__(P2GameInfo(Level.Game).IsMainMenuMap())))
		{
			__NFUN_231__(__NFUN_112__("ERROR: could not match with tag ", string(UseTag)));
		}		
	}
	else
	{
		UseActor = none;
	}
	return;
}
