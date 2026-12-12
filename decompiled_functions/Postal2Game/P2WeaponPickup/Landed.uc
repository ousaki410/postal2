Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2WeaponPickup.Landed'
event Landed()
{
	local @NULL HitNormal;

	super(Pickup).Landed(HitNormal);
	HandleBounceEffects(HitNormal);
	// End:0x45
	if(__NFUN_130__(__NFUN_119__(P2Pawn(Instigator), none), P2Pawn(Instigator).bPlayer))
	{
		CallDog();
	}
	__NFUN_3970__(0);
	bAlwaysRelevant = true;
	bOnlyReplicateHidden = true;
	// End:0x131
	if(__NFUN_130__(__NFUN_129__(bDeleteMe), __NFUN_176__(__NFUN_195__(), ZombieSearchFreq)))
	{
		keepdist = ZombieCheckRad;
		// End:0x115
		foreach __NFUN_310__(Class'Postal2Game.P2MoCapPawn', invp, ZombieCheckRad)
		{
			// End:0x114
			if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(invp, none), __NFUN_129__(invp.bDeleteMe)), invp.bZombie), invp.SeeWeaponDrop(self)))
			{
				CheckDist = __NFUN_225__(__NFUN_216__(invp.Location, Location));
				// End:0x114
				if(__NFUN_176__(CheckDist, keepdist))
				{
					keepp = invp;
				}
			}			
		}		
		// End:0x131
		if(__NFUN_119__(keepp, none))
		{
			keepp.WeaponDropped(self);
		}
	}
	P2GameInfo(Level.Game).NotifyPickupDropped(self);
	return;
}
