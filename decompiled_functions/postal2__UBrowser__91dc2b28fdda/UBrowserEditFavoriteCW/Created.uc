Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:1178 Names Offset:64 Exports Count:1969 Exports Offset:333228 Imports Count:294 Imports Offset:330616
GUID:1AB117F948F1C8573197D8B7F9819ACC
Generations Count:1
Performing command: 'obj decompile UBrowser.UBrowserEditFavoriteCW.Created'
function Created()
{
	local float ControlOffset;

	super(UWindowWindow).Created();
	ItemHeight = 20;
	DescriptionEdit = UWindowEditControl(CreateControl(Class'UWindow.UWindowEditControl', 10.0000000, 10.0000000, 240.0000000, float(ItemHeight)));
	DescriptionEdit.SetText(DescriptionText);
	DescriptionEdit.SetFont(9);
	DescriptionEdit.SetNumericOnly(false);
	DescriptionEdit.SetMaxLength(300);
	DescriptionEdit.EditBoxWidth = 100.0000000;
	UpdateDescriptionCheck = UWindowCheckbox(CreateControl(Class'UWindow.UWindowCheckbox', 10.0000000, 30.0000000, 360.0000000, float(ItemHeight)));
	UpdateDescriptionCheck.SetText(UpdateDescriptionText);
	UpdateDescriptionCheck.SetFont(9);
	IPEdit = UWindowEditControl(CreateControl(Class'UWindow.UWindowEditControl', 10.0000000, 50.0000000, 295.0000000, float(ItemHeight)));
	IPEdit.SetText(IPText);
	IPEdit.SetFont(9);
	IPEdit.SetNumericOnly(false);
	IPEdit.SetMaxLength(40);
	IPEdit.EditBoxWidth = 140.0000000;
	GamePortEdit = UWindowEditControl(CreateControl(Class'UWindow.UWindowEditControl', 10.0000000, 70.0000000, 200.0000000, float(ItemHeight)));
	GamePortEdit.SetText(GamePortText);
	GamePortEdit.SetFont(9);
	GamePortEdit.SetNumericOnly(true);
	GamePortEdit.SetMaxLength(5);
	GamePortEdit.EditBoxWidth = 45.0000000;
	QueryPortEdit = UWindowEditControl(CreateControl(Class'UWindow.UWindowEditControl', 10.0000000, 90.0000000, 200.0000000, float(ItemHeight)));
	QueryPortEdit.SetText(QueryPortText);
	QueryPortEdit.SetFont(9);
	QueryPortEdit.SetNumericOnly(true);
	QueryPortEdit.SetMaxLength(5);
	QueryPortEdit.EditBoxWidth = 45.0000000;
	DescriptionEdit.BringToFront();
	LoadCurrentValues();
	return;
}
