Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1821 Names Offset:64 Exports Count:2453 Exports Offset:489896 Imports Count:420 Imports Offset:486174
GUID:E3FEAA954AC83FAF634F77BAB97D6F70
Generations Count:1
Performing command: 'obj decompile FPSGame.FPSPawn.FindBestLocAfterTeleport'
function FindBestLocAfterTeleport()
{
	local @NULL TeleLoc;

	HitActor = __NFUN_277__(HitLocation, HitNormal, DesiredLoc, TeleLoc, true);
	// End:0x48
	if(__NFUN_119__(HitActor, none))
	{
		retLoc = HitLocation;
		__NFUN_184__(retLoc.Z, CollisionHeight);		
	}
	else
	{
		StartLoc = DesiredLoc;
		__NFUN_184__(StartLoc.Z, CollisionHeight);
		EndLoc = DesiredLoc;
		__NFUN_185__(EndLoc.Z, CollisionHeight);
		HitActor = __NFUN_277__(HitLocation, HitNormal, EndLoc, StartLoc, true);
		// End:0xC8
		if(__NFUN_119__(HitActor, none))
		{
			retLoc = HitLocation;
			__NFUN_184__(retLoc.Z, CollisionHeight);			
		}
		else
		{
			retLoc = DesiredLoc;
		}
	}
	return retLoc;
	return;
}
