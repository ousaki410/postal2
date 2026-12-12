Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2MoCapPawn.TakeDamage'
function TakeDamage()
{
	local int Damage;

	super.TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
	// End:0x118
	if(__NFUN_130__(__NFUN_258__(DamageType, Class'BaseFX.ElectricalDamage'), __NFUN_119__(P2Player(instigatedBy.Controller), none)))
	{
		TestClass = Class<Inventory>(DynamicLoadObject("Inventory.CopClothesInv", Class'Core.Class'));
		// End:0x118
		if(__NFUN_130__(__NFUN_114__(P2Player(instigatedBy.Controller).CurrentClothes, TestClass), __NFUN_129__(bPlayerTazedMe)))
		{
			bPlayerTazedMe = true;
			// End:0x118
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				PlayerController(instigatedBy.Controller).GetEntryLevel().GetAchievementManager().UpdateStatInt(PlayerController(instigatedBy.Controller), 'BystandersTazed', 1, true);
			}
		}
	}
	// End:0x1B1
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_151__(Damage, 0), WasCrotchHit(HitLocation, Momentum)), __NFUN_119__(PersonController(Controller), none)), __NFUN_258__(DamageType, Class'BaseFX.KickingDamage')))
	{
		PersonController(Controller).TookNutShot(P2Pawn(instigatedBy));
		// End:0x1B1
		if(__NFUN_119__(P2Player(instigatedBy.Controller), none))
		{
			P2Player(instigatedBy.Controller).ScoredNutShot(self);
		}
	}
	return;
}
