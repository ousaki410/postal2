Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.CanWeapon.ReceiveMoney.SayThanks'
function SayThanks()
{
	switch(DonationsReceived)
	{
		// End:0x62
		case 1:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lDude_CanReceived1);
			// End:0x2F3
			break;
		// End:0xBE
		case 2:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lDude_CanReceived2);
			// End:0x2F3
			break;
		// End:0x11A
		case 3:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lDude_CanReceived3);
			// End:0x2F3
			break;
		// End:0x176
		case 4:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lDude_CanReceived4);
			// End:0x2F3
			break;
		// End:0x1D2
		case 5:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lDude_CanReceived5);
			// End:0x2F3
			break;
		// End:0x22E
		case 6:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lDude_CanReceived6);
			// End:0x2F3
			break;
		// End:0x28A
		case 7:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lDude_CanReceived7);
			// End:0x2F3
			break;
		// End:0x299
		case 8:
			__NFUN_113__('ActivateZackErrand');
			// End:0x2F3
			break;
		// End:0xFFFF
		default:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lDude_CanReceived_SeeZack2);
			// End:0x2F3
			break;
			break;
	}
	return;
}
