Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Canvas.DrawLine'
final function DrawLine()
{
	local int direction;

	X = CurX;
	Y = CurY;
	switch(direction)
	{
		// End:0x50
		case 0:
			SetPos(X, __NFUN_175__(Y, Size));
			DrawRect(Texture'Engine.WhiteSquareTexture', 2.0000000, Size);
			// End:0xC0
			break;
		// End:0x6C
		case 1:
			DrawRect(Texture'Engine.WhiteSquareTexture', 2.0000000, Size);
			// End:0xC0
			break;
		// End:0xA0
		case 2:
			SetPos(__NFUN_175__(X, Size), Y);
			DrawRect(Texture'Engine.WhiteSquareTexture', Size, 2.0000000);
			// End:0xC0
			break;
		// End:0xBD
		case 3:
			DrawRect(Texture'Engine.WhiteSquareTexture', Size, 2.0000000);
			// End:0xC0
			break;
		// End:0xFFFF
		default:
			break;
	}
	SetPos(X, Y);
	return;
}
