Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Canvas.DrawBox'
final simulated function DrawBox()
{
	local @NULL Canvas;

	X = Canvas.CurX;
	Y = Canvas.CurY;
	Canvas.DrawRect(Texture'Engine.WhiteSquareTexture', 2.0000000, Height);
	Canvas.DrawRect(Texture'Engine.WhiteSquareTexture', width, 2.0000000);
	Canvas.SetPos(__NFUN_174__(X, width), Y);
	Canvas.DrawRect(Texture'Engine.WhiteSquareTexture', 2.0000000, Height);
	Canvas.SetPos(X, __NFUN_174__(Y, Height));
	Canvas.DrawRect(Texture'Engine.WhiteSquareTexture', __NFUN_174__(width, float(1)), 2.0000000);
	Canvas.SetPos(X, Y);
	return;
}
