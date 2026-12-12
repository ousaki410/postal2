Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.RadarFindFishLoc'
simulated function RadarFindFishLoc()
{
	local float Dist;

	// End:0xC8
	if(bIsMP)
	{
		// End:0x53
		if(__NFUN_177__(pheight, float(0)))
		{
			// End:0x45
			if(__NFUN_177__(pheight, OurPlayer.RadarMaxZ))
			{
				iconsize = OurPlayer.RadarMaxZ;				
			}
			else
			{
				iconsize = pheight;
			}			
		}
		else
		{
			// End:0x86
			if(__NFUN_176__(pheight, __NFUN_169__(OurPlayer.RadarMaxZ)))
			{
				iconsize = __NFUN_169__(OurPlayer.RadarMaxZ);				
			}
			else
			{
				iconsize = pheight;
			}
		}
		__NFUN_183__(iconsize, float(2));
		iconsize = __NFUN_174__(Scale, __NFUN_171__(Scale, __NFUN_172__(iconsize, OurPlayer.RadarMaxZ)));		
	}
	else
	{
		iconsize = Scale;
	}
	Dir = __NFUN_226__(Dir);
	// End:0x110
	if(__NFUN_181__(Dir.Y, float(0)))
	{
		ang = __NFUN_190__(__NFUN_172__(Dir.X, Dir.Y));
	}
	// End:0x12E
	if(__NFUN_176__(Dir.Y, float(0)))
	{
		__NFUN_184__(ang, 3.1415927);
	}
	ang = __NFUN_174__(__NFUN_171__(float(PawnOwner.Rotation.Yaw), 0.0000959), ang);
	// End:0x17E
	if(__NFUN_177__(ang, __NFUN_171__(float(2), 3.1415927)))
	{
		__NFUN_185__(ang, __NFUN_171__(float(2), 3.1415927));
	}
	fishx = __NFUN_175__(__NFUN_171__(__NFUN_171__(Dist, Scale), __NFUN_188__(ang)), __NFUN_171__(iconsize, float(__NFUN_145__(RadarPlayer.USize, 2))));
	fishy = __NFUN_175__(__NFUN_169__(__NFUN_171__(__NFUN_171__(Dist, Scale), __NFUN_187__(ang))), __NFUN_171__(iconsize, float(__NFUN_145__(RadarPlayer.VSize, 2))));
	return;
}
