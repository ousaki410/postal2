Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.ThroatBloodSpoutFeeder.Destroyed'
function Destroyed()
{
	// End:0x85
	if(__NFUN_119__(PersonPawn(MyOwner), none))
	{
		PersonPawn(MyOwner).RemoveFluidSpout();
		PersonPawn(MyOwner).FluidSpout = none;
		PersonPawn(MyOwner).TakeDamage(Pawn(MyOwner).Health, Instigator, MyOwner.Location, vect(0.0000000, 0.0000000, 1.0000000), Class'BaseFX.CuttingDamage');
	}
	super.Destroyed();
	return;
}
