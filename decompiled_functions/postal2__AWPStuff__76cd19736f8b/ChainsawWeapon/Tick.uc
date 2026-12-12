Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.ChainsawWeapon.Tick'
event Tick()
{
	local float Delta;

	// End:0x8F
	if(__NFUN_281__('Idle'))
	{
		__NFUN_184__(CurrentDelta, Delta);
		// End:0x8C
		if(__NFUN_179__(CurrentDelta, MaxDelta))
		{
			CurrentDelta = __NFUN_175__(CurrentDelta, MaxDelta);
			// End:0x8C
			if(__NFUN_119__(IdleMarkerMade, none))
			{
				IdleMarkerMade.static.NotifyControllersStatic(Level, IdleMarkerMade, FPSPawn(Instigator), FPSPawn(Instigator), IdleMarkerMade.default.CollisionRadius, Instigator.Location);
			}
		}		
	}
	else
	{
		// End:0x135
		if(__NFUN_132__(__NFUN_132__(__NFUN_281__('Streaming'), __NFUN_281__('StartStream')), __NFUN_281__('EndStream')))
		{
			__NFUN_184__(CurrentDelta, Delta);
			// End:0x135
			if(__NFUN_179__(CurrentDelta, MaxDelta))
			{
				CurrentDelta = __NFUN_175__(CurrentDelta, MaxDelta);
				// End:0x135
				if(__NFUN_119__(ShotMarkerMade, none))
				{
					ShotMarkerMade.static.NotifyControllersStatic(Level, ShotMarkerMade, FPSPawn(Instigator), FPSPawn(Instigator), ShotMarkerMade.default.CollisionRadius, Instigator.Location);
				}
			}
		}
	}
	return;
}
