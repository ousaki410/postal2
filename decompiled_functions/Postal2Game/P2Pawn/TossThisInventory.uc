Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.TossThisInventory'
function TossThisInventory()
{
	local @NULL TossVel;

	debuglog(__NFUN_168__("toss this inventory", string(thisinv)));
	// End:0x31
	if(__NFUN_114__(thisinv, none))
	{
		return false;
	}
	ThisWeap = P2Weapon(thisinv);
	// End:0xA6
	if(__NFUN_119__(ThisWeap, none))
	{
		// End:0x97
		if(__NFUN_132__(__NFUN_129__(ThisWeap.bCanThrow), __NFUN_130__(__NFUN_129__(ThisWeap.bCanThrowMP), __NFUN_129__(Level.Game.bIsSingleplayer))))
		{
			return false;
		}
		ThisWeap.ForceEndFire();
	}
	// End:0x121
	if(__NFUN_119__(P2PowerupInv(thisinv), none))
	{
		debuglog(__NFUN_168__(string(P2PowerupInv(thisinv).bCanThrow), string(P2PowerupInv(thisinv).Amount)));
		// End:0x121
		if(__NFUN_132__(__NFUN_129__(P2PowerupInv(thisinv).bCanThrow), __NFUN_178__(P2PowerupInv(thisinv).Amount, float(0))))
		{
			return false;
		}
	}
	thisinv.Velocity = TossVel;
	userot = Rotation;
	userot.Yaw = int(__NFUN_171__(__NFUN_195__(), float(65535)));
	__NFUN_229__(userot, X, Y, Z);
	thisinv.__NFUN_299__(userot);
	thisinv.DropFrom(__NFUN_215__(__NFUN_215__(Location, __NFUN_213__(__NFUN_171__(0.3000000, CollisionRadius), X)), __NFUN_213__(CollisionRadius, Z)));
	return true;
	return;
}
