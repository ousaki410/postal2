Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugMapListCW.WindowEvent'
function WindowEvent()
{
	local byte Msg;

	// End:0x67
	if(__NFUN_154__(int(Msg), int(7)))
	{
		// End:0x3C
		if(__NFUN_154__(Key, 236))
		{
			MapList.VertSB.Scroll(-1.0000000);			
		}
		else
		{
			// End:0x65
			if(__NFUN_154__(Key, 237))
			{
				MapList.VertSB.Scroll(1.0000000);
			}
		}
		return;
	}
	super(UWindowWindow).WindowEvent(Msg, C, X, Y, Key);
	return;
}
