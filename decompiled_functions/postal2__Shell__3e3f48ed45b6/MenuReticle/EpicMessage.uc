Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.MenuReticle.EpicMessage'
function EpicMessage()
{
	local @NULL EpicText;

	EpicText = AddWrappedTextItem(tmparray, 160.0000000, 1, ItemAlign);
	EpicText.Text = ExplainText;
	TC.R = 200;
	TC.G = 200;
	TC.B = 200;
	TC.A = 255;
	EpicText.SetTextColor(TC);
	EpicText.bShadow = true;
	return;
}
