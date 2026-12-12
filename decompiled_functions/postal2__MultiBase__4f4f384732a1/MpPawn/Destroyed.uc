Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.MpPawn.Destroyed'
simulated function Destroyed()
{
	local @NULL Inv;

	// End:0x1F5
	if(__NFUN_154__(int(Role), int(ROLE_Authority)))
	{
		Inv = Inventory;
		J0x1B:

		// End:0x1F5 [Loop If]
		if(__NFUN_119__(Inv, none))
		{
			Next = Inv.Inventory;
			// End:0x1E7
			if(__NFUN_130__(__NFUN_119__(P2PowerupInv(Inv), none), P2PowerupInv(Inv).bMustBeDropped))
			{
				userot = Rotation;
				// End:0x145
				if(P2PowerupInv(Inv).bThrowIndividually)
				{
					J0x85:

					// End:0x145 [Loop If]
					if(__NFUN_177__(P2PowerupInv(Inv).Amount, float(1)))
					{
						userot.Yaw = int(__NFUN_171__(__NFUN_195__(), float(65535)));
						Inv.Velocity = __NFUN_212__(Vector(userot), P2PowerupInv(Inv).GetTossMag());
						Inv.__NFUN_299__(userot);
						__NFUN_229__(userot, X, Y, Z);
						Inv.DropFrom(__NFUN_215__(__NFUN_215__(Location, __NFUN_213__(__NFUN_171__(0.3000000, CollisionRadius), X)), __NFUN_213__(CollisionRadius, Z)));
						// [Loop Continue]
						goto J0x85;
					}
				}
				userot.Yaw = int(__NFUN_171__(__NFUN_195__(), float(65535)));
				Inv.Velocity = __NFUN_212__(Vector(userot), P2PowerupInv(Inv).GetTossMag());
				Inv.__NFUN_299__(userot);
				__NFUN_229__(userot, X, Y, Z);
				Inv.DropFrom(__NFUN_215__(__NFUN_215__(Location, __NFUN_213__(__NFUN_171__(0.3000000, CollisionRadius), X)), __NFUN_213__(CollisionRadius, Z)));
			}
			Inv = Next;
			// [Loop Continue]
			goto J0x1B;
		}
	}
	super.Destroyed();
	return;
}
