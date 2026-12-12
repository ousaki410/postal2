Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Player.PlayerRadarTargetting.PlayerMove'
function PlayerMove()
{
	local float DeltaTime;

	super.PlayerMove(DeltaTime);
	// End:0x209
	if(__NFUN_130__(__NFUN_114__(ViewTarget, MyPawn), __NFUN_155__(int(RadarTargetState), int(2))))
	{
		tryY = RadarTargetY;
		tryX = RadarTargetX;
		// End:0x6D
		if(__NFUN_177__(aForward, float(0)))
		{
			__NFUN_185__(tryY, __NFUN_171__(DeltaTime, 0.0200000));
			bMoved = true;			
		}
		else
		{
			// End:0x95
			if(__NFUN_176__(aForward, float(0)))
			{
				__NFUN_184__(tryY, __NFUN_171__(DeltaTime, 0.0200000));
				bMoved = true;
			}
		}
		// End:0xC0
		if(__NFUN_177__(aStrafe, float(0)))
		{
			__NFUN_184__(tryX, __NFUN_171__(DeltaTime, 0.0200000));
			bMoved = true;			
		}
		else
		{
			// End:0xE8
			if(__NFUN_176__(aStrafe, float(0)))
			{
				__NFUN_185__(tryX, __NFUN_171__(DeltaTime, 0.0200000));
				bMoved = true;
			}
		}
		// End:0x139
		if(__NFUN_176__(__NFUN_174__(__NFUN_171__(__NFUN_171__(float(100), tryY), __NFUN_171__(float(100), tryY)), __NFUN_171__(__NFUN_171__(float(100), tryX), __NFUN_171__(float(100), tryX))), float(55)))
		{
			RadarTargetY = tryY;
			RadarTargetX = tryX;
		}
		// End:0x157
		if(__NFUN_154__(int(RadarTargetState), int(9)))
		{
			AnimateTargetter(DeltaTime);			
		}
		else
		{
			// End:0x184
			if(__NFUN_154__(int(RadarTargetState), int(10)))
			{
				AnimateTargetter(DeltaTime);
				// End:0x181
				if(bMoved)
				{
					EndRadarTarget();
				}				
			}
			else
			{
				// End:0x1A7
				if(__NFUN_130__(__NFUN_154__(int(RadarTargetState), int(1)), bMoved))
				{
					RadarTargetState = 3;
				}
				// End:0x206
				if(__NFUN_154__(int(RadarTargetState), int(3)))
				{
					AnimateTargetter(DeltaTime);
					__NFUN_185__(RadarTargetTimer, DeltaTime);
					// End:0x206
					if(__NFUN_178__(RadarTargetTimer, float(0)))
					{
						RadarTargetTimer = 0.0000000;
						RadarTargetState = 9;
						SetupTargettingMusic();
						SetupTargetPrizeTextures();
						__NFUN_113__('PlayerRadarTargetting', 'TargetStatsScreen');
					}
				}
			}
		}		
	}
	else
	{
		// End:0x236
		if(__NFUN_130__(__NFUN_153__(int(RadarTargetState), int(4)), __NFUN_152__(int(RadarTargetState), int(8))))
		{
			AnimateTargetter(DeltaTime);
		}
	}
	return;
}
