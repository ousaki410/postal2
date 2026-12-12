Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowConsoleClientWindow.Notify'
function Notify()
{
	local @NULL C;

	super.Notify(C, E);
	switch(E)
	{
		// End:0xC2
		case 7:
			switch(C)
			{
				// End:0xBC
				case EditControl:
					// End:0xB9
					if(__NFUN_123__(EditControl.GetValue(), ""))
					{
						S = EditControl.GetValue();
						Message(__NFUN_112__("> ", S), 6.0000000);
						EditControl.Clear();
						// End:0xB9
						if(__NFUN_129__(Root.ConsoleCommand(S)))
						{
							Message(Localize("Errors", "Exec", "Core"), 6.0000000);
						}
					}
					// End:0xBF
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x139
			break;
		// End:0xFC
		case 14:
			switch(C)
			{
				// End:0xF6
				case EditControl:
					TextArea.VertSB.Scroll(-1.0000000);
					// End:0xF9
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x139
			break;
		// End:0x136
		case 15:
			switch(C)
			{
				// End:0x130
				case EditControl:
					TextArea.VertSB.Scroll(1.0000000);
					// End:0x133
					break;
				// End:0xFFFF
				default:
					break;
			}
			// End:0x139
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
