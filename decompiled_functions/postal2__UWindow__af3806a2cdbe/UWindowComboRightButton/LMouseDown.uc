Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowComboRightButton.LMouseDown'
function LMouseDown()
{
	local float X;

	super(UWindowWindow).LMouseDown(X, Y);
	// End:0xAD
	if(__NFUN_129__(bDisabled))
	{
		i = UWindowComboControl(OwnerWindow).GetSelectedIndex();
		__NFUN_165__(i);
		// End:0x73
		if(__NFUN_153__(i, UWindowComboControl(OwnerWindow).List.Items.Count()))
		{
			i = 0;
		}
		UWindowComboControl(OwnerWindow).SetSelectedIndex(i);
		// End:0xAD
		if(Owner.bListVisible)
		{
			Owner.CloseUp();
		}
	}
	return;
}
