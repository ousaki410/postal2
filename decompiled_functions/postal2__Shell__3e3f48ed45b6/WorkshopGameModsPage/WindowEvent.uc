Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.WorkshopGameModsPage.WindowEvent'
function WindowEvent()
{
	local byte Msg;

	// End:0x81
	if(__NFUN_154__(int(Msg), int(7)))
	{
		// End:0x49
		if(__NFUN_130__(__NFUN_154__(Key, 236), __NFUN_119__(OnMouseList, none)))
		{
			OnMouseList.VertSB.Scroll(-1.0000000);			
		}
		else
		{
			// End:0x7F
			if(__NFUN_130__(__NFUN_154__(Key, 237), __NFUN_119__(OnMouseList, none)))
			{
				OnMouseList.VertSB.Scroll(1.0000000);
			}
		}
		return;
	}
	super(UWindowWindow).WindowEvent(Msg, C, X, Y, Key);
	return;
}
