Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowTabControl.GetTab'
function GetTab()
{
	local string Caption;

	i = UWindowTabControlItem(Items.Next);
	J0x19:

	// End:0x5E [Loop If]
	if(__NFUN_119__(i, none))
	{
		// End:0x42
		if(__NFUN_122__(i.Caption, Caption))
		{
			return i;
		}
		i = UWindowTabControlItem(i.Next);
		// [Loop Continue]
		goto J0x19;
	}
	return none;
	return;
}
