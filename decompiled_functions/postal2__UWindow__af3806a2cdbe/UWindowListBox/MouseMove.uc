Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowListBox.MouseMove'
function MouseMove()
{
	local float X;

	super(UWindowDialogControl).MouseMove(X, Y);
	// End:0xFA
	if(__NFUN_130__(bDragging, bMouseDown))
	{
		OverItem = GetItemAt(X, Y);
		// End:0xCE
		if(__NFUN_130__(__NFUN_130__(__NFUN_130__(bCanDrag, __NFUN_119__(OverItem, SelectedItem)), __NFUN_119__(OverItem, none)), __NFUN_119__(SelectedItem, none)))
		{
			SelectedItem.Remove();
			// End:0xA3
			if(__NFUN_176__(Y, DragY))
			{
				OverItem.InsertItemBefore(SelectedItem);				
			}
			else
			{
				OverItem.InsertItemAfter(SelectedItem, true);
			}
			Notify(1);
			DragY = Y;			
		}
		else
		{
			// End:0xF7
			if(__NFUN_130__(bCanDragExternal, __NFUN_119__(CheckExternalDrag(X, Y), none)))
			{
				bDragging = false;
			}
		}		
	}
	else
	{
		bDragging = false;
	}
	return;
}
