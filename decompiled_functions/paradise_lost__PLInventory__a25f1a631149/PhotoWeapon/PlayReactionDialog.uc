Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1490 Names Offset:64 Exports Count:1032 Exports Offset:284865 Imports Count:777 Imports Offset:278043
GUID:2147C3F44E521B283136AFA8AFB13A42
Generations Count:1
Performing command: 'obj decompile PLInventory.PhotoWeapon.PlayReactionDialog'
simulated function PlayReactionDialog()
{
	switch(AmmoType.AmmoAmount)
	{
		// End:0x6C
		case 2:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lPhoto_DudeReact1);
			// End:0x292
			break;
		// End:0xC8
		case 3:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lPhoto_DudeReact2);
			// End:0x292
			break;
		// End:0x124
		case 4:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lPhoto_DudeReact3);
			// End:0x292
			break;
		// End:0x180
		case 5:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lPhoto_DudeReact4);
			// End:0x292
			break;
		// End:0x1DC
		case 6:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lPhoto_DudeReact5);
			// End:0x292
			break;
		// End:0x238
		case 7:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lPhoto_DudeReact6);
			// End:0x292
			break;
		// End:0xFFFF
		default:
			P2Player(Instigator.Controller).MyPawn.Say(P2Player(Instigator.Controller).MyPawn.myDialog.lPhoto_DudeReact7);
			// End:0x292
			break;
			break;
	}
	return;
}
