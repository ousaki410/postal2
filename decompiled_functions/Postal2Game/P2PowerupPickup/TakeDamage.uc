Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2PowerupPickup.TakeDamage'
function TakeDamage()
{
	local int Dam;

	// End:0xC4
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(bAllowMovement, __NFUN_129__(P2GameInfo(Level.Game).InNightmareMode())), __NFUN_177__(__NFUN_225__(Momentum), float(0))), __NFUN_151__(Dam, 0)))
	{
		bAlwaysRelevant = false;
		bOnlyReplicateHidden = false;
		// End:0x7C
		if(__NFUN_258__(DamageType, Class'BaseFX.ExplodedDamage'))
		{
			Momentum = __NFUN_214__(Momentum, float(2));
		}
		__NFUN_3970__(2);
		bBounced = false;
		Velocity = __NFUN_214__(Momentum, Mass);
		// End:0xC4
		if(__NFUN_176__(Velocity.Z, float(0)))
		{
			Velocity.Z = __NFUN_186__(Velocity.Z);
		}
	}
	return;
}
