Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerController.ReceiveCommand'
function ReceiveCommand()
{
	local byte Command;

	PendingCommand = Command;
	switch(Command)
	{
		// End:0x20
		case 1:
			OnFollowCommand();
			// End:0x9A
			break;
		// End:0x33
		case 2:
			OnHoldPositionCommand(CommandLocation);
			// End:0x9A
			break;
		// End:0x46
		case 3:
			OnAttackCommand(CommandActor);
			// End:0x9A
			break;
		// End:0x54
		case 4:
			OnHostileTerritory();
			// End:0x9A
			break;
		// End:0x62
		case 5:
			OnHolsterCommand();
			// End:0x9A
			break;
		// End:0x70
		case 6:
			OnEquipWeaponCommand();
			// End:0x9A
			break;
		// End:0x75
		case 7:
		// End:0x7A
		case 8:
		// End:0x7F
		case 9:
		// End:0x84
		case 10:
		// End:0x89
		case 11:
		// End:0x97
		case 12:
			OnUseWeaponCommand();
			// End:0x9A
			break;
		// End:0xFFFF
		default:
			break;
	}
	return;
}
