Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.WillowWhisp.PostBeginPlay'
function PostBeginPlay()
{
	local int i;

	super(Actor).PostBeginPlay();
	C = Pawn(Owner).Controller;
	__NFUN_267__(Owner.Location);
	WayPoints[0] = __NFUN_215__(Owner.Location, __NFUN_213__(float(200), Vector(C.Rotation)));
	HitActor = __NFUN_277__(HitLocation, HitNormal, WayPoints[0], Owner.Location, false);
	// End:0x9F
	if(__NFUN_119__(HitActor, none))
	{
		WayPoints[0] = HitLocation;
	}
	__NFUN_165__(NumPoints);
	i = 0;
	J0xAD:

	// End:0x113 [Loop If]
	if(__NFUN_150__(i, 16))
	{
		// End:0xD9
		if(__NFUN_114__(C.RouteCache[i], none))
		{
			// [Explicit Break]
			goto J0x113;
			// [Explicit Continue]
			goto J0x109;
		}
		WayPoints[NumPoints] = C.RouteCache[i].Location;
		__NFUN_165__(NumPoints);
		J0x109:

		__NFUN_165__(i);
		// [Loop Continue]
		goto J0xAD;
	}
	J0x113:

	StartNextPath();
	return;
}
