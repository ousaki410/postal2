Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowComboLeftButton.LMouseDown'
function LMouseDown()
{
	local float X;

	super(UWindowWindow).LMouseDown(X, Y);
	// End:0xB0
	if(__NFUN_129__(bDisabled))
	{
		i = UWindowComboControl(OwnerWindow).GetSelectedIndex();
		__NFUN_166__(i);
		// End:0x76
		if(__NFUN_150__(i, 0))
		{
			i = __NFUN_147__(UWindowComboControl(OwnerWindow).List.Items.Count(), 1);
		}
		UWindowComboControl(OwnerWindow).SetSelectedIndex(i);
		// End:0xB0
		if(Owner.bListVisible)
		{
			Owner.CloseUp();
		}
	}
	return;
}
