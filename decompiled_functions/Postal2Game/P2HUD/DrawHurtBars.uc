Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawHurtBars'
simulated function DrawHurtBars()
{
	local @NULL Canvas;

	HealthRatio = __NFUN_175__(1.0000000, __NFUN_172__(float(PawnOwner.Health), PawnOwner.HealthMax));
	// End:0x4A
	if(__NFUN_176__(HealthRatio, 0.0000000))
	{
		HealthRatio = 0.0000000;		
	}
	else
	{
		HealthRatio = __NFUN_171__(8.0000000, HealthRatio);
	}
	i = 0;
	J0x63:

	// End:0x4CC [Loop If]
	if(__NFUN_150__(i, 6))
	{
		// End:0x4C2
		if(__NFUN_177__(OurPlayer.HurtBarTime[i], float(0)))
		{
			Canvas.Style = 3;
			fadeamount = __NFUN_171__(OurPlayer.HurtBarTime[i], float(OurPlayer.HurtBarAlpha));
			Canvas.SetDrawColor(byte(fadeamount), 0, 0);
			switch(i)
			{
				// End:0x153
				case 0:
					UseTex = Texture(TopHurtBar);
					usew = float(__NFUN_144__(UseTex.USize, 50));
					useh = __NFUN_171__(float(UseTex.VSize), __NFUN_174__(float(3), HealthRatio));
					XPos = 0.5000000;
					YPos = 0.0000000;
					// End:0x419
					break;
				// End:0x1BD
				case 1:
					UseTex = Texture(SideHurtBar);
					usew = __NFUN_171__(float(UseTex.USize), __NFUN_174__(float(3), HealthRatio));
					useh = float(__NFUN_144__(UseTex.VSize, 25));
					XPos = 1.0000000;
					YPos = 0.5000000;
					// End:0x419
					break;
				// End:0x228
				case 2:
					UseTex = Texture(TopHurtBar);
					usew = float(__NFUN_144__(UseTex.USize, 50));
					useh = __NFUN_171__(float(UseTex.VSize), __NFUN_174__(float(3), HealthRatio));
					XPos = 0.5000000;
					YPos = 1.0000000;
					// End:0x419
					break;
				// End:0x293
				case 3:
					UseTex = Texture(SideHurtBar);
					usew = __NFUN_171__(float(UseTex.USize), __NFUN_174__(float(3), HealthRatio));
					useh = float(__NFUN_144__(UseTex.VSize, 25));
					XPos = 0.0000000;
					YPos = 0.5000000;
					// End:0x419
					break;
				// End:0x349
				case 4:
					fadeamount = __NFUN_171__(OurPlayer.HurtBarTime[i], float(100));
					Canvas.SetDrawColor(byte(__NFUN_172__(fadeamount, float(2))), 0, 0);
					UseTex = Texture(SkullHurtBar);
					usew = __NFUN_171__(__NFUN_171__(float(UseTex.USize), HealthRatio), 0.2000000);
					useh = __NFUN_171__(__NFUN_171__(float(UseTex.VSize), HealthRatio), 0.2000000);
					XPos = 0.5000000;
					YPos = 0.5000000;
					// End:0x419
					break;
				// End:0x416
				case 5:
					fadeamount = __NFUN_171__(OurPlayer.HurtBarTime[i], float(51));
					// End:0x386
					if(__NFUN_176__(fadeamount, float(1)))
					{
						fadeamount = 1.0000000;
					}
					Canvas.SetDrawColor(255, 255, 255, byte(fadeamount));
					Canvas.Style = 5;
					UseTex = Texture(LipstickDecal);
					usew = __NFUN_171__(float(UseTex.USize), 4.0000000);
					useh = __NFUN_171__(float(UseTex.VSize), 4.0000000);
					XPos = 0.5000000;
					YPos = 0.5000000;
					// End:0x419
					break;
				// End:0xFFFF
				default:
					break;
			}
			Canvas.SetPos(__NFUN_175__(__NFUN_174__(UltraWideOffsetX, __NFUN_171__(XPos, CanvasWidth)), __NFUN_171__(Scale, __NFUN_172__(usew, float(2)))), __NFUN_175__(__NFUN_171__(YPos, CanvasHeight), __NFUN_171__(Scale, __NFUN_172__(useh, float(2)))));
			Canvas.__NFUN_466__(UseTex, __NFUN_171__(Scale, usew), __NFUN_171__(Scale, useh), 0.0000000, 0.0000000, float(UseTex.USize), float(UseTex.VSize));
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x63;
	}
	return;
}
