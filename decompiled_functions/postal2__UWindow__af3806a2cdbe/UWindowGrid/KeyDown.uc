Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowGrid.KeyDown'
function KeyDown()
{
	local int Key;

	switch(Key)
	{
		// End:0x0C
		case 38:
		// End:0x28
		case 236:
			VertSB.Scroll(-1.0000000);
			// End:0xA2
			break;
		// End:0x2D
		case 40:
		// End:0x49
		case 237:
			VertSB.Scroll(1.0000000);
			// End:0xA2
			break;
		// End:0x75
		case 33:
			VertSB.Scroll(__NFUN_169__(__NFUN_175__(VertSB.MaxVisible, float(1))));
			// End:0xA2
			break;
		// End:0x9F
		case 34:
			VertSB.Scroll(__NFUN_175__(VertSB.MaxVisible, float(1)));
			// End:0xA2
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
