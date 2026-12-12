Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTTDMSettingsCWindow.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super.BeforePaint(C, X, Y);
	MaxLivesEdit.SetSize(__NFUN_174__(__NFUN_175__(ControlWidth, EditWidth), SmallEditBoxWidth), ControlHeight);
	MaxLivesEdit.WinLeft = ControlLeft;
	MaxLivesEdit.EditBoxWidth = SmallEditBoxWidth;
	MaxLivesEdit.SetTextColor(TC);
	return;
}
