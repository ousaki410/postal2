Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.AWPGrenadeLauncherWeapon.ToggleMode'
function ToggleMode()
{
	switch(FireMode)
	{
		// End:0x17
		case 0:
			FireMode = 1;
			// End:0x2A
			break;
		// End:0x27
		case 1:
			FireMode = 0;
			// End:0x2A
			break;
		// End:0xFFFF
		default:
			break;
	}
	Instigator.__NFUN_264__(TradSwitchSound, 1, 1.0000000);
	return;
}
