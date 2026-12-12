Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:560 Names Offset:64 Exports Count:475 Exports Offset:220368 Imports Count:301 Imports Offset:217694
GUID:AADAD7E64E128855D5284181A999BED3
Generations Count:1
Performing command: 'obj decompile UDebugMenu.UDebugVideoClient.BrightnessChanged'
function BrightnessChanged()
{
	// End:0xB3
	if(bInitialized)
	{
		GetPlayerOwner().ConsoleCommand(__NFUN_112__("set ini:Engine.Engine.ViewportManager Brightness ", string(__NFUN_172__(BrightnessSlider.Value, float(10)))));
		GetPlayerOwner().ConsoleCommand(__NFUN_112__("Brightness ", string(__NFUN_172__(BrightnessSlider.Value, float(10)))));
		GetPlayerOwner().ConsoleCommand("FLUSH");
	}
	return;
}
