Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Armor.PrioritizeArmor'
function PrioritizeArmor()
{
	local int Damage;

	// End:0x32
	if(__NFUN_119__(Inventory, none))
	{
		FirstArmor = Inventory.PrioritizeArmor(Damage, DamageType, HitLocation);		
	}
	else
	{
		FirstArmor = none;
	}
	// End:0x4D
	if(__NFUN_114__(FirstArmor, none))
	{
		NextArmor = none;
		return self;
	}
	// End:0x7E
	if(__NFUN_150__(FirstArmor.ArmorPriority(DamageType), ArmorPriority(DamageType)))
	{
		NextArmor = FirstArmor;
		return self;
	}
	InsertAfter = FirstArmor;
	J0x89:

	// End:0xE3 [Loop If]
	if(__NFUN_130__(__NFUN_119__(InsertAfter.NextArmor, none), __NFUN_151__(InsertAfter.NextArmor.ArmorPriority(DamageType), ArmorPriority(DamageType))))
	{
		InsertAfter = InsertAfter.NextArmor;
		// [Loop Continue]
		goto J0x89;
	}
	NextArmor = InsertAfter.NextArmor;
	InsertAfter.NextArmor = self;
	return FirstArmor;
	return;
}
