Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.DynamicFireStarterRing.NowBurning.CheckGround'
function CheckGround()
{
	local @NULL CheckP;

	// End:0x113
	if(__NFUN_177__(UseRadius, float(50)))
	{
		HitActor = __NFUN_277__(HitLocation, HitNormal, CheckP, Location, true);
		// End:0x42
		if(__NFUN_119__(HitActor, none))
		{
			bRecalcRadius = true;			
		}
		else
		{
			endp = CheckP;
			__NFUN_185__(endp.Z, float(40));
			HitActor = __NFUN_277__(HitLocation, HitNormal, endp, CheckP, true);
			// End:0xC2
			if(__NFUN_114__(HitActor, none))
			{
				HitActor = __NFUN_277__(HitLocation, HitNormal, Location, endp, true);
				// End:0xBA
				if(__NFUN_114__(HitActor, none))
				{
					HitLocation = Location;
				}
				bRecalcRadius = true;
			}
		}
		// End:0x113
		if(bRecalcRadius)
		{
			MeasureV = __NFUN_216__(HitLocation, Location);
			MeasureV.Z = 0.0000000;
			UseRadius = __NFUN_225__(MeasureV);
			// End:0x113
			if(__NFUN_178__(UseRadius, float(50)))
			{
				UseRadius = 50.0000000;
			}
		}
	}
	return;
}
