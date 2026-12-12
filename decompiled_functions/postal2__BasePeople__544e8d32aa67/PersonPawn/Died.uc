Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.Died'
function Died()
{
	local @NULL Killer;

	// End:0x25
	if(__NFUN_130__(__NFUN_119__(Killer, none), Killer.bIsPlayer))
	{
		PerformRandomDrops();
	}
	// End:0xCD
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_130__(P2GameInfoSingle(Level.Game).InNightmareMode(), __NFUN_119__(Killer, none)), Killer.Pawn.__NFUN_303__('DogPawn')), __NFUN_119__(LambController(Killer).Hero, none)), LambController(Killer).Hero.bPlayer), __NFUN_178__(__NFUN_195__(), __NFUN_171__(float(2), 0.1000000))))
	{
		invclass = Class'Inventory.DogTreatInv';
	}
	// End:0x10E
	if(__NFUN_119__(invclass, none))
	{
		newone = __NFUN_278__(invclass, self);
		P2PowerupInv(newone).AddAmount(1);
		TossThisInventory(Vector(Rotation), newone);
	}
	super(P2Pawn).Died(Killer, DamageType, HitLocation);
	return;
}
