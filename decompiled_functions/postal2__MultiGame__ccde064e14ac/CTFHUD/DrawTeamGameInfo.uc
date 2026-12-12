Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.CTFHUD.DrawTeamGameInfo'
simulated function DrawTeamGameInfo()
{
	local @NULL Canvas;

	super.DrawTeamGameInfo(Canvas, TI, Team, CenterX, Y, W, H);
	// End:0x1C4
	if(__NFUN_119__(PlayerOwner.GameReplicationInfo, none))
	{
		Icon = FlagIcons[int(PlayerOwner.GameReplicationInfo.FlagState[Team])];
		Canvas.Style = 1;
		Canvas.DrawColor = WhiteColor;
		iconsize = __NFUN_171__(FlagIconPW, Canvas.ClipX);
		NewX = __NFUN_175__(__NFUN_174__(CenterX, __NFUN_171__(__NFUN_171__(W, FlagIconPX), TeamMirrorX[Team])), __NFUN_172__(iconsize, float(2)));
		Scale = __NFUN_172__(iconsize, float(Icon.USize));
		NewW = __NFUN_171__(float(Icon.USize), Scale);
		// End:0x139
		if(__NFUN_154__(Team, 1))
		{
			__NFUN_184__(NewX, NewW);
			NewW = __NFUN_169__(NewW);
		}
		Canvas.SetPos(NewX, __NFUN_175__(__NFUN_174__(Y, __NFUN_171__(H, FlagIconPY)), __NFUN_172__(iconsize, float(2))));
		Canvas.__NFUN_466__(Icon, NewW, __NFUN_171__(float(Icon.VSize), Scale), 0.0000000, 0.0000000, float(Icon.USize), float(Icon.VSize));
	}
	return;
}
