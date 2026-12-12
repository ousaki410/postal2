Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Weapon.PostNetBeginPlay'
simulated event PostNetBeginPlay()
{
	// End:0x12
	if(__NFUN_154__(int(Role), int(ROLE_Authority)))
	{
		return;
	}
	// End:0x41
	if(__NFUN_132__(__NFUN_114__(Instigator, none), __NFUN_114__(Instigator.Controller, none)))
	{
		SetHand(0.0000000);		
	}
	else
	{
		SetHand(Instigator.Controller.Handedness);
	}
	return;
}
