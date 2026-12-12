Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2985 Names Offset:64 Exports Count:2045 Exports Offset:656770 Imports Count:1303 Imports Offset:645063
GUID:EFBBE645458266FF4121F9BB4FCC65C4
Generations Count:1
Performing command: 'obj decompile GameTypes.P2CheatManager.GonorrheaChaChaCha'
exec function GonorrheaChaChaCha()
{
	// End:0x22
	if(__NFUN_129__(RecordCheater("GonorrheaChaChaCha", true)))
	{
		return;
	}
	// End:0x97
	if(UrethraWeapon(P2Player(Outer).MyPawn.MyUrethra).IsInfected())
	{
		Outer.ClientMessage("VD cured");
		UrethraWeapon(P2Player(Outer).MyPawn.MyUrethra).MakeCured();		
	}
	else
	{
		Outer.ClientMessage("VD contracted");
		P2Player(Outer).MyPawn.CreateInventoryByClass(Class'Inventory.GonorrheaAmmoInv');
		UrethraWeapon(P2Player(Outer).MyPawn.MyUrethra).GiveAmmo(P2Player(Outer).MyPawn);
	}
	P2Player(Outer).CommentOnCheating();
	return;
}
