Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpHUD.DrawRadarFlags'
simulated function DrawRadarFlags()
{
	local @NULL Canvas;

	i = 0;
	J0x07:

	// End:0x184 [Loop If]
	if(__NFUN_150__(i, 2))
	{
		// End:0x17A
		if(__NFUN_119__(CTFGameReplicationInfo(OurPlayer.GameReplicationInfo), none))
		{
			radarf = OurPlayer.GameReplicationInfo.FlagPos[i];
			Dir = __NFUN_216__(radarf, PawnOwner.Location);
			pheight = Dir.Z;
			CalcRadarDists(true, Dir, Dist);
			// End:0xA4
			if(__NFUN_177__(Dist, float(88)))
			{
				Dist = 88.0000000;
			}
			RadarFindFishLoc(Dist, Scale, pheight, true, Dir, fishx, fishy, iconsize);
			Canvas.SetPos(__NFUN_174__(radarx, fishx), __NFUN_174__(radary, fishy));
			Canvas.Style = 1;
			// End:0x128
			if(__NFUN_154__(i, 0))
			{
				Canvas.DrawColor = RedColor;				
			}
			else
			{
				Canvas.DrawColor = BlueColor;
			}
			Canvas.DrawIcon(RadarNPC, iconsize);
			Canvas.Style = 5;
			Canvas.DrawColor = WhiteColor;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	return;
}
