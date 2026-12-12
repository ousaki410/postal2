Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerController.GetAttackRange'
function GetAttackRange()
{
	local @NULL Other;

	EquipedWeapon = GetEquipWeapon();
	switch(GetEquipWeapon())
	{
		// End:0x1F
		case 1:
			return AttackRangePistol;
		// End:0x2A
		case 2:
			return AttackRangeShotgun;
		// End:0x35
		case 3:
			return AttackRangeMachineGun;
		// End:0x40
		case 4:
			return AttackRangeSniperRifle;
		// End:0x4B
		case 5:
			return AttackRangePecker;
		// End:0xFFFF
		default:
			return 0.0000000;
			break;
	}
	return;
}
