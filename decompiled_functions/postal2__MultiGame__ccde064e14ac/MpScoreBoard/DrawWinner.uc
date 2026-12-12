Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.MpScoreBoard.DrawWinner'
function DrawWinner()
{
	local @NULL Canvas;

	Canvas.Style = 1;
	Canvas.bCenter = true;
	Canvas.Font = MyFont.GetFont(3, false, Canvas.ClipX);
	Canvas.DrawColor = WinnerColor;
	Canvas.SetPos(0.0000000, Y);
	// End:0xB6
	if(__NFUN_114__(PlayerOwner.GameReplicationInfo.Winner, PlayerOwner.GameReplicationInfo))
	{
		Str = TieGameMessage;		
	}
	else
	{
		Str = __NFUN_112__(__NFUN_112__(PreGameEndMessage, PlayerOwner.GameReplicationInfo.Winner.GetHumanReadableName()), PostGameEndMessage);
	}
	Canvas.__NFUN_464__(Str, XL, YL);
	MyFont.DrawText(Canvas, Str);
	return;
}
