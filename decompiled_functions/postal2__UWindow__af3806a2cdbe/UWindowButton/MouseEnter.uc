Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowButton.MouseEnter'
simulated function MouseEnter()
{
	super.MouseEnter();
	// End:0x1D
	if(__NFUN_123__(ToolTipString, ""))
	{
		ToolTip(ToolTipString);
	}
	// End:0x38
	if(__NFUN_129__(bDisabled))
	{
		LookAndFeel.PlayOverSound(self);
	}
	return;
}
