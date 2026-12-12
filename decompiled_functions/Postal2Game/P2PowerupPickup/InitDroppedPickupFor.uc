Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2PowerupPickup.InitDroppedPickupFor'
function InitDroppedPickupFor()
{
	local @NULL Inv;

	super.InitDroppedPickupFor(Inv);
	PrepForGrabbing();
	TransferStateBack(P2PowerupInv(Inv));
	// End:0x67
	if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Instigator, none), __NFUN_119__(Instigator.Controller, none)), Instigator.Controller.bIsPlayer))
	{
		bPersistent = true;
	}
	DropperController = Instigator.Controller;
	bAutoActivateOnce = false;
	bRecordAfterPickup = false;
	bAllowMovement = true;
	RespawnTime = 0.0000000;
	// End:0xDC
	if(__NFUN_132__(__NFUN_114__(Level.Game, none), __NFUN_129__(Level.Game.bIsSingleplayer)))
	{
		LifeSpan = 500.0000000;
	}
	// End:0x112
	if(P2PowerupInv(Inv).bThrowIndividually)
	{
		AmountToAdd = 1.0000000;
		TakeAmountFromInv(P2PowerupInv(Inv), 1);		
	}
	else
	{
		AmountToAdd = P2PowerupInv(Inv).Amount;
		P2PowerupInv(Inv).Amount = 0.0000000;
	}
	Inventory = none;
	return;
}
