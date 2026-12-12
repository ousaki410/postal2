Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:735 Names Offset:64 Exports Count:529 Exports Offset:167353 Imports Count:388 Imports Offset:163892
GUID:CC5D114644B06F9F83BA6797AA925C88
Generations Count:1
Performing command: 'obj decompile PLShell.PLMenuAudio.MusicSliderChanged'
function MusicSliderChanged()
{
	// End:0x6C
	if(bUpdate)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_168__(__NFUN_168__("set", "ini:Engine.Engine.AudioDevice MusicVolume"), string(__NFUN_172__(MusicSlider.GetValue(), 10.0000000))));
		RebootAudio();
	}
	return;
}
