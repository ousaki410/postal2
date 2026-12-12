Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1589 Names Offset:64 Exports Count:3804 Exports Offset:666323 Imports Count:116 Imports Offset:665288
GUID:919F351D44213EC1A5D138A04B6AB3A4
Generations Count:1
Performing command: 'obj decompile UWindow.UWindowGridColumn.Paint'
function Paint()
{
	local @NULL C;

	UWindowGrid(ParentWindow.ParentWindow).PaintColumn(C, self, X, Y);
	// End:0x61
	if(IsActive())
	{
		t = LookAndFeel.Active;
		FC = LookAndFeel.HeadingActiveTitleColor;		
	}
	else
	{
		t = LookAndFeel.Inactive;
		FC = LookAndFeel.HeadingInActiveTitleColor;
	}
	C.SetDrawColor(255, 255, 255);
	DrawUpBevel(C, 0.0000000, 0.0000000, WinWidth, float(LookAndFeel.ColumnHeadingHeight), t);
	C.DrawColor = FC;
	ClipText(C, 2.0000000, 1.0000000, ColumnHeading);
	C.SetDrawColor(255, 255, 255);
	return;
}
