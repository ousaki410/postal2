Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.MapScreen.DrawTrail'
function DrawTrail()
{
	local @NULL Canvas;

	PulseIndex = __NFUN_171__(__NFUN_172__(TrailPulseTime, TrailPulseCycle), float(TrailCount));
	i = 0;
	J0x22:

	// End:0x211 [Loop If]
	if(__NFUN_150__(i, TrailCount))
	{
		j = __NFUN_147__(TrailHead, i);
		// End:0x57
		if(__NFUN_150__(j, 0))
		{
			__NFUN_161__(j, 10);
		}
		Loc = Trail[j].Loc;
		Yaw = Trail[j].Yaw;
		NewIndex = __NFUN_174__(PulseIndex, float(i));
		// End:0xB6
		if(__NFUN_177__(NewIndex, float(TrailCount)))
		{
			__NFUN_185__(NewIndex, float(TrailCount));
		}
		Scale = __NFUN_172__(__NFUN_174__(__NFUN_187__(__NFUN_171__(__NFUN_172__(NewIndex, float(TrailCount)), 6.2831998)), float(1)), float(2));
		// End:0x1BD
		if(__NFUN_154__(i, 0))
		{
			Marker = HeadMarker;
			// End:0x19A
			if(bTrailGiantHead)
			{
				Scale = __NFUN_187__(__NFUN_171__(__NFUN_172__(TrailPulseTime, TrailPulseCycle), 1.5707000));
				MarkerScale = __NFUN_175__(HeadScaleGiant, __NFUN_171__(Scale, __NFUN_175__(HeadScaleGiant, HeadScaleMax)));
				__NFUN_184__(Loc.X, __NFUN_171__(__NFUN_175__(1.0000000, Scale), float(32768)));
				__NFUN_184__(Loc.Y, __NFUN_171__(__NFUN_175__(1.0000000, Scale), float(32768)));
				__NFUN_161__(Yaw, int(__NFUN_171__(__NFUN_171__(Scale, float(65535)), float(4))));				
			}
			else
			{
				MarkerScale = __NFUN_174__(HeadScaleMin, __NFUN_171__(Scale, __NFUN_175__(HeadScaleMax, HeadScaleMin)));
			}			
		}
		else
		{
			Marker = TrailMarker;
			MarkerScale = __NFUN_174__(TrailScaleMin, __NFUN_171__(Scale, __NFUN_175__(TrailScaleMax, TrailScaleMin)));
		}
		DrawTrailMarker(Canvas, Loc, Yaw, Marker, MarkerScale);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x22;
	}
	return;
}
