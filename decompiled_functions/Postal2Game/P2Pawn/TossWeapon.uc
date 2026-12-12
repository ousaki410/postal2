Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.TossWeapon'
function TossWeapon()
{
	local @NULL TossVel;

	// End:0x0D
	if(__NFUN_114__(Weapon, none))
	{
		return;
	}
	// End:0x5D
	if(__NFUN_132__(__NFUN_129__(Weapon.bCanThrow), __NFUN_130__(__NFUN_129__(P2Weapon(Weapon).bCanThrowMP), __NFUN_129__(Level.Game.bIsSingleplayer))))
	{
		return;
	}
	P2Weapon(Weapon).ForceEndFire();
	// End:0xB8
	if(__NFUN_180__(__NFUN_225__(TossVel), float(0)))
	{
		TossVel = Vector(Rotation);
		TossVel = __NFUN_213__(__NFUN_171__(__NFUN_195__(), float(127)), __NFUN_226__(TossVel));
		__NFUN_184__(TossVel.Z, __NFUN_171__(__NFUN_195__(), float(255)));
	}
	Weapon.Velocity = TossVel;
	__NFUN_229__(Rotation, X, Y, Z);
	Weapon.__NFUN_299__(Rotation);
	Weapon.DropFrom(__NFUN_215__(__NFUN_215__(Location, __NFUN_213__(__NFUN_171__(0.3000000, CollisionRadius), X)), __NFUN_213__(CollisionRadius, Z)));
	return;
}
