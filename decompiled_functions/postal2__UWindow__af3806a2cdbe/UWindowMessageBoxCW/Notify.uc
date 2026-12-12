Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowMessageBoxCW.Notify'
function Notify()
{
	local @NULL C;

	P = UWindowMessageBox(ParentWindow);
	// End:0xD4
	if(__NFUN_154__(int(E), 2))
	{
		switch(C)
		{
			// End:0x50
			case YesButton:
				P.Result = 1;
				P.Close();
				// End:0xD4
				break;
			// End:0x7B
			case NoButton:
				P.Result = 2;
				P.Close();
				// End:0xD4
				break;
			// End:0xA6
			case OKButton:
				P.Result = 3;
				P.Close();
				// End:0xD4
				break;
			// End:0xD1
			case CancelButton:
				P.Result = 4;
				P.Close();
				// End:0xD4
				break;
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
