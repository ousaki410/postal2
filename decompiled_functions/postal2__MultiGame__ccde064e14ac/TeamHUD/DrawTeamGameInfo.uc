Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.TeamHUD.DrawTeamGameInfo'
simulated function DrawTeamGameInfo()
{
	local @NULL Canvas;

	Canvas.Style = 5;
	Canvas.DrawColor = WhiteColor;
	Canvas.DrawColor.A = 170;
	iconsize = __NFUN_171__(TeamIconPW, Canvas.ClipX);
	Canvas.SetPos(__NFUN_175__(__NFUN_174__(CenterX, __NFUN_171__(__NFUN_171__(W, TeamIconPX), TeamMirrorX[Team])), __NFUN_172__(iconsize, float(2))), __NFUN_175__(__NFUN_174__(Y, __NFUN_171__(H, TeamIconPY)), __NFUN_172__(iconsize, float(2))));
	Canvas.DrawIcon(TI.TeamIcon, __NFUN_172__(iconsize, float(TI.TeamIcon.USize)));
	Canvas.Style = 1;
	Canvas.Font = MyFont.GetFont(3, false, Canvas.ClipX);
	Canvas.bCenter = false;
	Canvas.DrawColor = WhiteColor;
	Canvas.__NFUN_464__(string(int(TI.Score)), XL, YL);
	Canvas.SetPos(__NFUN_175__(__NFUN_174__(CenterX, __NFUN_171__(__NFUN_171__(W, MatchScorePX), TeamMirrorX[Team])), __NFUN_172__(XL, float(2))), __NFUN_175__(__NFUN_174__(Y, __NFUN_171__(H, TeamIconPY)), __NFUN_172__(YL, float(2))));
	MyFont.DrawText(Canvas, string(int(TI.Score)));
	return;
}
