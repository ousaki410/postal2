Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.CTFScoreboard.DrawPlayerInfo'
function DrawPlayerInfo()
{
	local @NULL Canvas;

	super.DrawPlayerInfo(Canvas, PRI, X, Y);
	Team = PRI.Team.TeamIndex;
	// End:0x49
	if(__NFUN_154__(Team, 0))
	{
		OtherTeam = 1;
	}
	// End:0x1BE
	if(__NFUN_130__(__NFUN_155__(int(GRI.FlagState[OtherTeam]), int(0)), __NFUN_155__(int(GRI.FlagState[OtherTeam]), int(3))))
	{
		// End:0x1BE
		if(__NFUN_132__(__NFUN_119__(PRI.HasFlag, none), __NFUN_114__(PRI, GRI.FlagHolder[Team])))
		{
			Icon = PRI.Team.TeamIcon;
			W = __NFUN_171__(FlagHolderIconPW, Canvas.ClipX);
			Scale = __NFUN_172__(W, float(Icon.USize));
			H = __NFUN_171__(float(Icon.VSize), Scale);
			Canvas.DrawColor = WhiteColor;
			Canvas.Style = 5;
			Canvas.SetPos(__NFUN_175__(__NFUN_174__(X, __NFUN_171__(FlagHolderIconPX, Canvas.ClipX)), __NFUN_172__(W, float(2))), __NFUN_174__(Y, __NFUN_172__(__NFUN_175__(PlayerWindowH, H), float(2))));
			Canvas.DrawIcon(Icon, Scale);
		}
	}
	return;
}
