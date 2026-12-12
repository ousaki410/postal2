Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.TeamHUD.DrawTeamGameWindow'
simulated function DrawTeamGameWindow()
{
	local @NULL Canvas;

	// End:0x15D
	if(__NFUN_119__(TI, none))
	{
		Team = TI.TeamIndex;
		Tex = MatchScoreWindow[Team];
		W = __NFUN_171__(MatchScoreWindowPW, Canvas.ClipX);
		Scale = __NFUN_172__(W, float(Tex.USize));
		H = __NFUN_171__(float(Tex.VSize), Scale);
		X = __NFUN_175__(__NFUN_174__(__NFUN_172__(Canvas.ClipX, float(2)), __NFUN_171__(__NFUN_171__(MatchScoreWindowPX, Canvas.ClipX), TeamMirrorX[Team])), __NFUN_172__(W, float(2)));
		Canvas.Style = 5;
		Canvas.DrawColor = WhiteColor;
		Canvas.SetPos(X, Y);
		Canvas.DrawIcon(Tex, Scale);
		DrawTeamGameInfo(Canvas, TI, Team, __NFUN_174__(X, __NFUN_172__(W, float(2))), Y, W, H);
	}
	return;
}
