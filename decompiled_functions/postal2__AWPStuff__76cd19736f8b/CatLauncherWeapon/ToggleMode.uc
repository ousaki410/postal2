Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.CatLauncherWeapon.ToggleMode'
function ToggleMode()
{
	switch(CatMode)
	{
		// End:0x17
		case 0:
			CatMode = 1;
			// End:0x5A
			break;
		// End:0x27
		case 1:
			CatMode = 2;
			// End:0x5A
			break;
		// End:0x37
		case 2:
			CatMode = 3;
			// End:0x5A
			break;
		// End:0x47
		case 3:
			CatMode = 4;
			// End:0x5A
			break;
		// End:0x57
		case 4:
			CatMode = 0;
			// End:0x5A
			break;
		// End:0xFFFF
		default:
			break;
	}
	Instigator.__NFUN_264__(SwitchSound, 1, 1.0000000);
	return;
}
