Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerController.EquipWeapon'
function EquipWeapon()
{
	switch(GetEquipWeapon())
	{
		// End:0x16
		case 1:
			SwitchToPistol();
			// End:0x51
			break;
		// End:0x24
		case 2:
			SwitchToShotgun();
			// End:0x51
			break;
		// End:0x32
		case 3:
			SwitchToMachineGun();
			// End:0x51
			break;
		// End:0x40
		case 4:
			SwitchToSniperRifle();
			// End:0x51
			break;
		// End:0x4E
		case 5:
			SwitchToPecker();
			// End:0x51
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
