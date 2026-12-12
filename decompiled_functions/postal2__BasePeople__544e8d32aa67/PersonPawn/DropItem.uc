Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.PersonPawn.DropItem'
function DropItem()
{
	local Class ItemClass;

	// End:0x21D
	if(__NFUN_130__(__NFUN_119__(ItemClass, none), __NFUN_155__(DropAmount, 0)))
	{
		ThrowVelocity = Vector(Rotation);
		ThrowRotation = Rotation;
		ThrowRotation.Yaw = int(__NFUN_171__(__NFUN_195__(), float(65535)));
		__NFUN_229__(ThrowRotation, X, Y, Z);
		ThrowLocation = __NFUN_215__(__NFUN_215__(Location, __NFUN_213__(__NFUN_171__(0.3000000, CollisionRadius), X)), __NFUN_213__(CollisionRadius, Z));
		P = __NFUN_278__(ItemClass,,, ThrowLocation, ThrowRotation);
		// End:0xCB
		if(__NFUN_114__(P, none))
		{
			P = __NFUN_278__(ItemClass,,, Location, ThrowRotation);
		}
		// End:0x21D
		if(__NFUN_119__(P, none))
		{
			// End:0xF5
			if(__NFUN_119__(DropMesh, none))
			{
				P.SetStaticMesh(DropMesh);
			}
			// End:0x14F
			if(__NFUN_119__(Ammo(P), none))
			{
				// End:0x129
				if(__NFUN_151__(DropAmount, 0))
				{
					Ammo(P).AmmoAmount = DropAmount;
				}
				// End:0x14F
				if(__NFUN_119__(P2AmmoPickup(P), none))
				{
					P2AmmoPickup(P).bAllowMovement = true;
				}
			}
			// End:0x199
			if(__NFUN_119__(P2WeaponPickup(P), none))
			{
				// End:0x183
				if(__NFUN_151__(DropAmount, 0))
				{
					P2WeaponPickup(P).AmmoGiveCount = DropAmount;
				}
				P2WeaponPickup(P).bAllowMovement = true;
			}
			// End:0x1FB
			if(__NFUN_119__(P2PowerupPickup(P), none))
			{
				// End:0x1CF
				if(__NFUN_151__(DropAmount, 0))
				{
					P2PowerupPickup(P).AmountToAdd = float(DropAmount);
				}
				P2PowerupPickup(P).bAllowMovement = true;
				P2PowerupPickup(P).bRanomDrop = true;
			}
			P.__NFUN_3970__(2);
			P.Velocity = ThrowVelocity;
		}
	}
	return;
}
