Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerController.OnUseWeaponCommand'
function OnUseWeaponCommand()
{
	switch(PendingCommand)
	{
		// End:0x17
		case 7:
			SuggestedWeapon = 0;
			// End:0x6A
			break;
		// End:0x27
		case 8:
			SuggestedWeapon = 1;
			// End:0x6A
			break;
		// End:0x37
		case 9:
			SuggestedWeapon = 2;
			// End:0x6A
			break;
		// End:0x47
		case 10:
			SuggestedWeapon = 3;
			// End:0x6A
			break;
		// End:0x57
		case 11:
			SuggestedWeapon = 4;
			// End:0x6A
			break;
		// End:0x67
		case 12:
			SuggestedWeapon = 5;
			// End:0x6A
			break;
		// End:0xFFFF
		default:
			break;
	}
	PendingCommand = 0;
	NotifySuggestedWeaponChanged();
	PartnerPawn(Pawn).PlayDialog_AcceptCommand();
	return;
}
