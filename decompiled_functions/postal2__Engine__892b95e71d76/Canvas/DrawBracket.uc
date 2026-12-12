Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Canvas.DrawBracket'
final simulated function DrawBracket()
{
	local float width;

	X = CurX;
	Y = CurY;
	width = float(__NFUN_250__(int(width), 5));
	Height = float(__NFUN_250__(int(Height), 5));
	DrawLine(3, bracket_size);
	DrawLine(1, bracket_size);
	SetPos(__NFUN_174__(X, width), Y);
	DrawLine(2, bracket_size);
	DrawLine(1, bracket_size);
	SetPos(__NFUN_174__(X, width), __NFUN_174__(Y, Height));
	DrawLine(0, bracket_size);
	DrawLine(2, bracket_size);
	SetPos(X, __NFUN_174__(Y, Height));
	DrawLine(3, bracket_size);
	DrawLine(0, bracket_size);
	SetPos(X, Y);
	return;
}
