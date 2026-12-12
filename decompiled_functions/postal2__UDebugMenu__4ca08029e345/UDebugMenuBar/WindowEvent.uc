Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugMenuBar.WindowEvent'
function WindowEvent()
{
	local byte Msg;

	switch(Msg)
	{
		// End:0x38
		case 7:
			// End:0x35
			if(__NFUN_154__(Key, 27))
			{
				// End:0x33
				if(__NFUN_114__(Selected, none))
				{
					Root.__NFUN_113__('None');
				}
				return;
			}
			// End:0x3B
			break;
		// End:0xFFFF
		default:
			break;
	}
	super(UWindowWindow).WindowEvent(Msg, C, X, Y, Key);
	return;
}
