Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.ServerThrowWeapon'
function ServerThrowWeapon()
{
	local @NULL TossVel;

	// End:0x1F
	if(__NFUN_129__(Pawn.Weapon.bCanThrow))
	{
		return;
	}
	Pawn.Weapon.bTossedOut = true;
	TossVel = Vector(GetViewRotation());
	TossVel = __NFUN_215__(__NFUN_212__(TossVel, __NFUN_174__(__NFUN_219__(Pawn.Velocity, TossVel), float(500))), vect(0.0000000, 0.0000000, 200.0000000));
	Pawn.TossWeapon(TossVel);
	ClientSwitchToBestWeapon();
	return;
}
