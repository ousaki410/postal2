Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowWindow.WindowEvent'
function WindowEvent()
{
	local byte Msg;

	switch(Msg)
	{
		// End:0x39
		case 9:
			Paint(C, X, Y);
			PaintClients(C, X, Y);
			// End:0x292
			break;
		// End:0x89
		case 0:
			// End:0x86
			if(__NFUN_129__(Root.CheckCaptureMouseDown()))
			{
				// End:0x86
				if(__NFUN_129__(MessageClients(Msg, C, X, Y, Key)))
				{
					LMouseDown(X, Y);
				}
			}
			// End:0x292
			break;
		// End:0xD9
		case 1:
			// End:0xD6
			if(__NFUN_129__(Root.CheckCaptureMouseUp()))
			{
				// End:0xD6
				if(__NFUN_129__(MessageClients(Msg, C, X, Y, Key)))
				{
					LMouseUp(X, Y);
				}
			}
			// End:0x292
			break;
		// End:0x115
		case 4:
			// End:0x112
			if(__NFUN_129__(MessageClients(Msg, C, X, Y, Key)))
			{
				RMouseDown(X, Y);
			}
			// End:0x292
			break;
		// End:0x151
		case 5:
			// End:0x14E
			if(__NFUN_129__(MessageClients(Msg, C, X, Y, Key)))
			{
				RMouseUp(X, Y);
			}
			// End:0x292
			break;
		// End:0x18D
		case 2:
			// End:0x18A
			if(__NFUN_129__(MessageClients(Msg, C, X, Y, Key)))
			{
				MMouseDown(X, Y);
			}
			// End:0x292
			break;
		// End:0x1C9
		case 3:
			// End:0x1C6
			if(__NFUN_129__(MessageClients(Msg, C, X, Y, Key)))
			{
				MMouseUp(X, Y);
			}
			// End:0x292
			break;
		// End:0x20A
		case 7:
			// End:0x207
			if(__NFUN_129__(PropagateKey(Msg, C, X, Y, Key)))
			{
				KeyDown(Key, X, Y);
			}
			// End:0x292
			break;
		// End:0x24B
		case 6:
			// End:0x248
			if(__NFUN_129__(PropagateKey(Msg, C, X, Y, Key)))
			{
				KeyUp(Key, X, Y);
			}
			// End:0x292
			break;
		// End:0x28C
		case 8:
			// End:0x289
			if(__NFUN_129__(PropagateKey(Msg, C, X, Y, Key)))
			{
				KeyPressed(Key, X, Y);
			}
			// End:0x292
			break;
		// End:0xFFFF
		default:
			// End:0x292
			break;
			break;
	}
	return;
}
