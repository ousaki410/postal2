Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTTeamSettingsCWindow.BeforePaint'
function BeforePaint()
{
	local @NULL C;

	super.BeforePaint(C, X, Y);
	// End:0x4D
	if(__NFUN_119__(BalancePlayersCheck, none))
	{
		BalancePlayersCheck.SetSize(CheckWidth, ControlHeight);
		BalancePlayersCheck.WinLeft = ControlLeft;
	}
	FFSlider.SliderWidth = 90.0000000;
	FFSlider.SetSize(__NFUN_174__(__NFUN_175__(ControlWidth, EditWidth), float(95)), ControlHeight);
	FFSlider.WinLeft = ControlLeft;
	FFSlider.SetTextColor(TC);
	return;
}
