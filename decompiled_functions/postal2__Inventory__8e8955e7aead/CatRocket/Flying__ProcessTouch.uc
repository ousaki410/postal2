Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.CatRocket.Flying.ProcessTouch'
simulated function ProcessTouch()
{
	local @NULL Other;

	Other.TakeDamage(15, Instigator, Location, __NFUN_213__(Mass, Velocity), Class'BaseFX.SmashDamage');
	hitpawn = P2Pawn(Other);
	// End:0xE1
	if(__NFUN_119__(hitpawn, none))
	{
		pcont = PersonController(hitpawn.Controller);
		// End:0x90
		if(__NFUN_119__(pcont, none))
		{
			pcont.SetAttacker(Instigator);
			pcont.CheckToPuke(, true);
		}
		ADanger = __NFUN_278__(Class'Postal2Game.DeadCatHitGuyMarker',,, HitLocation);
		ADanger.CreatorPawn = P2Pawn(Instigator);
		ADanger.OriginActor = hitpawn;
		ADanger.NotifyAndDie();
	}
	// End:0x104
	if(__NFUN_119__(Window(Other), none))
	{
		Other.Bump(self);		
	}
	else
	{
		// End:0x135
		if(__NFUN_119__(Other, Instigator))
		{
			Explode(HitLocation, __NFUN_226__(__NFUN_216__(HitLocation, Other.Location)));
		}
	}
	return;
}
