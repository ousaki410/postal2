Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowComboControl.Notify'
function Notify()
{
	local byte E;

	super.Notify(E);
	// End:0x62
	if(__NFUN_154__(int(E), 10))
	{
		LookAndFeel.Control_Click(self);
		// End:0x5C
		if(__NFUN_129__(bListVisible))
		{
			// End:0x59
			if(__NFUN_129__(bCanEdit))
			{
				DropDown();
				Root.CaptureMouse(List);
			}			
		}
		else
		{
			CloseUp();
		}
	}
	return;
}
