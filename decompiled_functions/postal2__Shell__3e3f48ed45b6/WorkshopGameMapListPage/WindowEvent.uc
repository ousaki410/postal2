Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopGameMapListPage.WindowEvent'
function WindowEvent()
{
	local byte Msg;

	// End:0x79
	if(__NFUN_154__(int(Msg), int(7)))
	{
		// End:0x45
		if(__NFUN_154__(Key, 236))
		{
			MapWindow.MapListBox.VertSB.Scroll(-1.0000000);			
		}
		else
		{
			// End:0x77
			if(__NFUN_154__(Key, 237))
			{
				MapWindow.MapListBox.VertSB.Scroll(1.0000000);
			}
		}
		return;
	}
	super(UWindowWindow).WindowEvent(Msg, C, X, Y, Key);
	return;
}
