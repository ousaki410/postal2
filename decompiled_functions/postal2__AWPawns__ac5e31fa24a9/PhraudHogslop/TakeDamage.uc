Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.PhraudHogslop.TakeDamage'
function TakeDamage()
{
	local int Damage;

	HealthOld = Health;
	super(AWPerson).TakeDamage(Damage, instigatedBy, HitLocation, Momentum, DamageType);
	diff = __NFUN_147__(HealthOld, Health);
	// End:0x87
	if(__NFUN_151__(diff, 0))
	{
		MoneysInv = __NFUN_278__(Class'Inventory.MoneyInv', self);
		MoneysInv.AddAmount(diff);
		TossMom = __NFUN_226__(Momentum);
		TossThisInventory(TossMom, MoneysInv);
	}
	return;
}
