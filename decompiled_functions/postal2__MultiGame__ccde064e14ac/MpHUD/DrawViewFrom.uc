Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpHUD.DrawViewFrom'
simulated function DrawViewFrom()
{
	local @NULL Canvas;

	Canvas.Font = MyFont.GetFont(2, false, Canvas.ClipX);
	Canvas.bCenter = true;
	Canvas.Style = 1;
	Canvas.DrawColor = MpScoreBoard(ScoreBoard).GeneralTextColor;
	Str = __NFUN_112__(ViewFrom, FromPRI.PlayerName);
	Canvas.__NFUN_464__(Str, XL, YL);
	Canvas.SetPos(0.0000000, __NFUN_175__(Y, YL));
	MyFont.DrawText(Canvas, Str);
	return;
}
