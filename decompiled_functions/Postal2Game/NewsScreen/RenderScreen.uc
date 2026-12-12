Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.NewsScreen.RenderScreen'
function RenderScreen()
{
	local @NULL Canvas;

	Percent = __NFUN_246__(__NFUN_172__(ElapsedTime, TotalTime), 0.0000000, 1.0000000);
	curve = __NFUN_187__(__NFUN_171__(Percent, 1.5707000));
	X1 = __NFUN_171__(StartX, Canvas.ClipX);
	Y1 = __NFUN_171__(StartY, Canvas.ClipY);
	X2 = __NFUN_172__(Canvas.ClipX, float(2));
	Y2 = __NFUN_172__(Canvas.ClipY, float(2));
	DrawPaper(Canvas, __NFUN_174__(X1, __NFUN_171__(__NFUN_175__(X2, X1), curve)), __NFUN_174__(Y1, __NFUN_171__(__NFUN_175__(Y2, Y1), curve)), __NFUN_174__(ScaleStart, __NFUN_171__(__NFUN_175__(ScaleEnd, ScaleStart), curve)), __NFUN_171__(__NFUN_171__(65535.0000000, NumberOfSpins), curve));
	return;
}
