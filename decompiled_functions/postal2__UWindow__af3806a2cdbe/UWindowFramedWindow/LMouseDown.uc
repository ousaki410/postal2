Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowFramedWindow.LMouseDown'
function LMouseDown()
{
	local float X;

	H = LookAndFeel.FW_HitTest(self, X, Y);
	super.LMouseDown(X, Y);
	// End:0x6F
	if(__NFUN_154__(int(H), int(8)))
	{
		MoveX = X;
		MoveY = Y;
		bMoving = true;
		Root.CaptureMouse();
		return;
	}
	// End:0x172
	if(bSizable)
	{
		switch(H)
		{
			// End:0x9D
			case 0:
				bTLSizing = true;
				Root.CaptureMouse();
				return;
			// End:0xBB
			case 2:
				bTRSizing = true;
				Root.CaptureMouse();
				return;
			// End:0xD9
			case 5:
				bBLSizing = true;
				Root.CaptureMouse();
				return;
			// End:0xF7
			case 7:
				bBRSizing = true;
				Root.CaptureMouse();
				return;
			// End:0x115
			case 1:
				bTSizing = true;
				Root.CaptureMouse();
				return;
			// End:0x133
			case 6:
				bBSizing = true;
				Root.CaptureMouse();
				return;
			// End:0x151
			case 3:
				bLSizing = true;
				Root.CaptureMouse();
				return;
			// End:0x16F
			case 4:
				bRSizing = true;
				Root.CaptureMouse();
				return;
			// End:0xFFFF
			default:
				break;
			}
	}
	else
	{
		return;
	}
}
