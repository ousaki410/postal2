Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2310 Names Offset:64 Exports Count:1316 Exports Offset:431068 Imports Count:953 Imports Offset:422504
GUID:0CF5F0CE449FB538E19E01A0D676A120
Generations Count:1
Performing command: 'obj decompile PLGame.TWPGameInfo.CheckCatRain'
function CheckCatRain()
{
	local float DeltaTime;

	__NFUN_185__(CatRainTime, DeltaTime);
	// End:0x53
	if(__NFUN_178__(CatRainTime, float(0)))
	{
		bRainingCats = __NFUN_129__(bRainingCats);
		// End:0x47
		if(bRainingCats)
		{
			CatRainTime = __NFUN_174__(25.0000000, float(__NFUN_167__(50)));			
		}
		else
		{
			CatRainTime = float(__NFUN_167__(25));
		}
	}
	// End:0x2DD
	if(__NFUN_130__(bRainingCats, bCurrentMapOkForCats))
	{
		__NFUN_185__(NewCatTime, DeltaTime);
		// End:0x2DD
		if(__NFUN_178__(NewCatTime, float(0)))
		{
			p2p = GetPlayer();
			// End:0x2DD
			if(__NFUN_130__(__NFUN_119__(p2p, none), __NFUN_119__(p2p.MyPawn, none)))
			{
				NewCatTime = __NFUN_174__(1.0000000, float(__NFUN_167__(6)));
				StartLoc = Vector(p2p.MyPawn.Rotation);
				StartLoc.Z = 0.0000000;
				StartLoc = __NFUN_213__(__NFUN_174__(__NFUN_171__(__NFUN_195__(), float(4000)), float(200)), StartLoc);
				// End:0x164
				if(__NFUN_152__(p2p.MyPawn.Health, 0))
				{
					TempF = __NFUN_171__(0.5000000, float(__NFUN_146__(4000, 200)));
					__NFUN_184__(StartLoc.X, TempF);
					__NFUN_184__(StartLoc.Y, TempF);
				}
				TempF = __NFUN_171__(0.5000000, float(1500));
				StartLoc.X = __NFUN_174__(StartLoc.X, __NFUN_175__(__NFUN_171__(__NFUN_195__(), float(1500)), TempF));
				StartLoc.Y = __NFUN_174__(StartLoc.Y, __NFUN_175__(__NFUN_171__(__NFUN_195__(), float(1500)), TempF));
				__NFUN_184__(StartLoc.Z, float(3000));
				StartLoc = __NFUN_215__(StartLoc, p2p.MyPawn.Location);
				Dir = __NFUN_252__();
				Dir.Z = -1.0000000;
				// End:0x24F
				if(__NFUN_130__(__NFUN_176__(__NFUN_195__(), 0.1000000), IsSecondWeek()))
				{
					catr = __NFUN_278__(Class'PLFX.CowRocket',,, StartLoc, Rotator(Dir));					
				}
				else
				{
					catr = __NFUN_278__(Class'Inventory.CatRocket',,, StartLoc, Rotator(Dir));
				}
				// End:0x2DD
				if(__NFUN_132__(__NFUN_119__(catr, none), __NFUN_119__(awpcat, none)))
				{
					catr.AmbientGlow = 255;
					Dir = Vector(catr.Rotation);
					catr.Velocity = __NFUN_213__(float(100), Dir);
					catr.Acceleration.Z = -1200.0000000;
				}
			}
		}
	}
	return;
}
