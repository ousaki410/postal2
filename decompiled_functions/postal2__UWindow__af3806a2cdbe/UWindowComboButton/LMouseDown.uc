Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowComboButton.LMouseDown'
function LMouseDown()
{
	local float X;

	// End:0x5B
	if(__NFUN_129__(bDisabled))
	{
		// End:0x2F
		if(Owner.bListVisible)
		{
			Owner.CloseUp();			
		}
		else
		{
			Owner.DropDown();
			Root.CaptureMouse(Owner.List);
		}
	}
	return;
}
