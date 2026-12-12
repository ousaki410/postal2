Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerController.Idle.BeginState'
function BeginState()
{
	__NFUN_280__(IdleThinkInterval, true);
	StopFiring();
	Focus = none;
	// End:0x62
	if(__NFUN_218__(PreviousStateLookDir, vect(0.0000000, 0.0000000, 0.0000000)))
	{
		FocalPoint = __NFUN_215__(Pawn.Location, __NFUN_213__(256.0000000, PreviousStateLookDir));
		PreviousStateLookDir = vect(0.0000000, 0.0000000, 0.0000000);
	}
	AttackTarget = none;
	AttackRange = 0.0000000;
	CheckPlayerInventory();
	CheckPartnerInventory();
	SupplyPickup = CheckForSupplies();
	// End:0xAE
	if(__NFUN_130__(__NFUN_119__(SupplyPickup, none), IsActorReachable(SupplyPickup)))
	{
		__NFUN_113__('ExpressItemInterest');
	}
	return;
}
