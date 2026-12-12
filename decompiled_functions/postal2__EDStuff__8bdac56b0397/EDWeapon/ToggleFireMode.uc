Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1085 Names Offset:64 Exports Count:894 Exports Offset:237732 Imports Count:572 Imports Offset:232696
GUID:EC04B16243ABCA68E944C0B3A072CC0F
Generations Count:1
Performing command: 'obj decompile EDStuff.EDWeapon.ToggleFireMode'
simulated function ToggleFireMode()
{
	TurnOffHint();
	switch(FireMode)
	{
		// End:0x1D
		case 0:
			FireMode = 2;
			// End:0x40
			break;
		// End:0x2D
		case 1:
			FireMode = 2;
			// End:0x40
			break;
		// End:0x3D
		case 2:
			FireMode = 0;
			// End:0x40
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
