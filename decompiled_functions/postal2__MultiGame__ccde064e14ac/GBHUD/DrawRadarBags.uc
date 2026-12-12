Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.GBHUD.DrawRadarBags'
simulated function DrawRadarBags()
{
	local @NULL Canvas;

	mpp = MpPlayer(OurPlayer);
	Canvas.Style = 1;
	Canvas.DrawColor = YellowColor;
	i = 0;
	J0x3C:

	// End:0x138 [Loop If]
	if(__NFUN_150__(i, mpp.FlavinSpots.Length))
	{
		radarb = mpp.FlavinSpots[i];
		Dir = __NFUN_216__(radarb, PawnOwner.Location);
		pheight = Dir.Z;
		CalcRadarDists(true, Dir, Dist);
		// End:0xC4
		if(__NFUN_177__(Dist, float(88)))
		{
			Dist = 88.0000000;
		}
		RadarFindFishLoc(Dist, Scale, pheight, true, Dir, fishx, fishy, iconsize);
		Canvas.SetPos(__NFUN_174__(radarx, fishx), __NFUN_174__(radary, fishy));
		Canvas.DrawIcon(RadarStar, iconsize);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x3C;
	}
	Canvas.DrawColor = RedColor;
	i = 0;
	J0x153:

	// End:0x276 [Loop If]
	if(__NFUN_150__(i, mpp.FlavinPawns.Length))
	{
		// End:0x26C
		if(__NFUN_119__(PawnOwner, mpp.FlavinPawns[i]))
		{
			radarb = mpp.FlavinPawns[i].Location;
			Dir = __NFUN_216__(radarb, PawnOwner.Location);
			pheight = Dir.Z;
			CalcRadarDists(true, Dir, Dist);
			// End:0x202
			if(__NFUN_177__(Dist, float(88)))
			{
				Dist = 88.0000000;
			}
			RadarFindFishLoc(Dist, Scale, pheight, true, Dir, fishx, fishy, iconsize);
			Canvas.SetPos(__NFUN_174__(radarx, fishx), __NFUN_174__(radary, fishy));
			Canvas.DrawIcon(RadarNPC, iconsize);
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x153;
	}
	Canvas.Style = 5;
	Canvas.DrawColor = WhiteColor;
	return;
}
