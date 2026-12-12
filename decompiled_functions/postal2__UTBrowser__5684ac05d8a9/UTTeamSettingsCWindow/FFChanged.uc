Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:771 Names Offset:64 Exports Count:952 Exports Offset:208860 Imports Count:274 Imports Offset:206422
GUID:064162644482EA55BEE5FA8193739FAA
Generations Count:1
Performing command: 'obj decompile UTBrowser.UTTeamSettingsCWindow.FFChanged'
function FFChanged()
{
	Class<TeamGame>(BotmatchParent.GameClass).default.FriendlyFireScale = __NFUN_172__(FFSlider.GetValue(), float(10));
	FFSlider.SetText(__NFUN_112__(__NFUN_112__(__NFUN_112__(FFText, " ("), string(int(__NFUN_171__(FFSlider.GetValue(), float(10))))), "%)"));
	return;
}
