Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2HUD.DrawSniperBars'
simulated function DrawSniperBars()
{
	local @NULL Canvas;

	// End:0x311
	if(__NFUN_130__(__NFUN_129__(OurPlayer.bSniperBarsClear), __NFUN_119__(PawnOwner, none)))
	{
		i = 0;
		J0x28:

		// End:0x311 [Loop If]
		if(__NFUN_150__(i, 4))
		{
			// End:0x307
			if(__NFUN_177__(OurPlayer.SniperBarTime[i], float(0)))
			{
				Canvas.Style = 5;
				fadeamount = __NFUN_171__(__NFUN_172__(OurPlayer.SniperBarTime[i], 0.6000000), float(255));
				// End:0x307
				if(__NFUN_151__(int(fadeamount), 0))
				{
					Canvas.SetDrawColor(255, 255, 255, byte(fadeamount));
					switch(i)
					{
						// End:0x122
						case 0:
							UseTex = Texture(TopSniperBar);
							usew = float(__NFUN_144__(UseTex.USize, 65));
							useh = __NFUN_171__(float(UseTex.VSize), __NFUN_174__(float(3), 4.0000000));
							XPos = 0.5000000;
							YPos = 0.0000000;
							// End:0x265
							break;
						// End:0x18C
						case 1:
							UseTex = Texture(SideSniperBar);
							usew = __NFUN_171__(float(UseTex.USize), __NFUN_174__(float(12), 20.0000000));
							useh = float(__NFUN_144__(UseTex.VSize, 50));
							XPos = 1.0000000;
							YPos = 0.5000000;
							// End:0x265
							break;
						// End:0x1F7
						case 2:
							UseTex = Texture(TopSniperBar);
							usew = float(__NFUN_144__(UseTex.USize, 65));
							useh = __NFUN_171__(float(UseTex.VSize), __NFUN_174__(float(3), 4.0000000));
							XPos = 0.5000000;
							YPos = 1.0000000;
							// End:0x265
							break;
						// End:0x262
						case 3:
							UseTex = Texture(SideSniperBar);
							usew = __NFUN_171__(float(UseTex.USize), __NFUN_174__(float(12), 20.0000000));
							useh = float(__NFUN_144__(UseTex.VSize, 50));
							XPos = 0.0000000;
							YPos = 0.5000000;
							// End:0x265
							break;
						// End:0xFFFF
						default:
							break;
					}
					Canvas.SetPos(__NFUN_175__(__NFUN_171__(XPos, CanvasWidth), __NFUN_171__(Scale, __NFUN_172__(usew, float(2)))), __NFUN_175__(__NFUN_171__(YPos, CanvasHeight), __NFUN_171__(Scale, __NFUN_172__(useh, float(2)))));
					Canvas.__NFUN_466__(UseTex, __NFUN_171__(Scale, usew), __NFUN_171__(Scale, useh), 0.0000000, 0.0000000, float(UseTex.USize), float(UseTex.VSize));
				}
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x28;
		}
	}
	return;
}
