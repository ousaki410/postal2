Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ThrowWeapon'
function ThrowWeapon()
{
	// End:0x1B
	if(__NFUN_154__(int(Level.NetMode), int(NM_Client)))
	{
		return;
	}
	// End:0x50
	if(__NFUN_132__(__NFUN_114__(MyPawn.Weapon, none), __NFUN_129__(MyPawn.Weapon.bCanThrow)))
	{
		return;
	}
	MyPawn.WeapChangeDist = 0.0000000;
	MyPawn.Weapon.bTossedOut = true;
	MyPawn.TossWeapon(__NFUN_215__(__NFUN_212__(Vector(Rotation), float(500)), vect(0.0000000, 0.0000000, 220.0000000)));
	// End:0xC6
	if(__NFUN_114__(MyPawn.Weapon, none))
	{
		SwitchToBestWeapon();
	}
	MyPawn.EvaluateWeapons();
	return;
}
