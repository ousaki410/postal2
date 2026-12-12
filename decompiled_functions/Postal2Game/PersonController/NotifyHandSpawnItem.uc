Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.NotifyHandSpawnItem'
function NotifyHandSpawnItem()
{
	local @NULL rel;

	// End:0x39
	if(__NFUN_119__(MyPawn.ExchangeActor, none))
	{
		MyPawn.ExchangeActor.__NFUN_279__();
		MyPawn.ExchangeActor = none;
	}
	MyPawn.ExchangeActor = __NFUN_278__(Class'FPSGame.AnimNotifyActor', MyPawn,, MyPawn.Location);
	MyPawn.ExchangeActor.SetDrawType(InterestInventoryClass.default.PickupClass.default.DrawType);
	MyPawn.ExchangeActor.SetStaticMesh(InterestInventoryClass.default.PickupClass.default.StaticMesh);
	MyPawn.ExchangeActor.LinkMesh(InterestInventoryClass.default.PickupClass.default.Mesh);
	// End:0x128
	if(__NFUN_119__(MyPawn.ExchangeActor.Mesh, none))
	{
		MyPawn.ExchangeActor.__NFUN_260__('fall');
	}
	MyPawn.AttachToBone(MyPawn.ExchangeActor, 'MALE01 r hand');
	// End:0x21E
	if(__NFUN_132__(__NFUN_114__(Class<P2PowerupPickup>(InterestInventoryClass.default.PickupClass), none), __NFUN_129__(Class<P2PowerupPickup>(InterestInventoryClass.default.PickupClass).default.bNoReorientHandOver)))
	{
		MyPawn.ExchangeActor.SetDrawScale(0.5000000);
		rel.Pitch = 16000;
		rel.Roll = 16000;
		MyPawn.ExchangeActor.SetRelativeRotation(rel);
		Loc.X = 7.0000000;
		Loc.Y = -2.0000000;
		MyPawn.ExchangeActor.SetRelativeLocation(Loc);
	}
	return;
}
