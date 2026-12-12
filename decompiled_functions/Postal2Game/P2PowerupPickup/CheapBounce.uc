Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2PowerupPickup.CheapBounce'
function CheapBounce()
{
	local @NULL Other;

	// End:0x1C2
	if(__NFUN_130__(__NFUN_119__(Pickup(Other), none), bAllowMovement))
	{
		bAlwaysRelevant = false;
		bOnlyReplicateHidden = false;
		HitNormal = __NFUN_226__(__NFUN_216__(Other.Location, Location));
		BounceVel = HitNormal;
		__NFUN_184__(BounceVel.Z, 1.0000000);
		BounceVel = __NFUN_213__(__NFUN_174__(__NFUN_171__(__NFUN_195__(), float(150)), float(150)), BounceVel);
		__NFUN_3970__(2);
		bBounced = false;
		Velocity = __NFUN_211__(BounceVel);
		Velocity.Z = __NFUN_186__(Velocity.Z);
		// End:0x1C2
		if(__NFUN_132__(__NFUN_132__(__NFUN_130__(__NFUN_119__(P2PowerupPickup(Other), none), P2PowerupPickup(Other).bAllowMovement), __NFUN_130__(__NFUN_119__(P2AmmoPickup(Other), none), P2AmmoPickup(Other).bAllowMovement)), __NFUN_130__(__NFUN_119__(P2WeaponPickup(Other), none), P2WeaponPickup(Other).bAllowMovement)))
		{
			Other.bAlwaysRelevant = false;
			Pickup(Other).bOnlyReplicateHidden = false;
			Other.bBounce = false;
			Other.__NFUN_3970__(2);
			Other.__NFUN_113__('Pickup');
			Other.Velocity = BounceVel;
			Other.Velocity.Z = __NFUN_186__(Other.Velocity.Z);
		}
	}
	return;
}
