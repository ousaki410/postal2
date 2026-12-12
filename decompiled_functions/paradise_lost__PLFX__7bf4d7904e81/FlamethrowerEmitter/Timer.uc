Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.FlamethrowerEmitter.Timer'
function Timer()
{
	local @NULL HitLocation;

	StartTrace = Location;
	EndTrace = __NFUN_215__(StartTrace, __NFUN_212__(Vector(Rotation), Range));
	Other = __NFUN_277__(HitLocation, HitNormal, EndTrace, StartTrace, false);
	// End:0xC1
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Other, none), __NFUN_119__(FireRingClass, none)), IsFlatGround(HitNormal)))
	{
		FireRingLocation = __NFUN_215__(HitLocation, __NFUN_212__(HitNormal, float(2)));
		// End:0xAB
		if(IsValidFireRingLocation(FireRingLocation))
		{
			FireRing = __NFUN_278__(FireRingClass, Owner,, FireRingLocation);
		}
		// End:0xC1
		if(__NFUN_119__(FireRing, none))
		{
			AddFireRingLocation(FireRingLocation);
		}
	}
	return;
}
