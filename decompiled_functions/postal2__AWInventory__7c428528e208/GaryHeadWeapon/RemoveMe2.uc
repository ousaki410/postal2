Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.GaryHeadWeapon.RemoveMe2'
function RemoveMe2()
{
	// End:0x6D
	if(__NFUN_129__(bRemoved))
	{
		// End:0x42
		if(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)))
		{
			Instigator.DeleteInventory(self);
			bRemoved = true;
			__NFUN_279__();			
		}
		else
		{
			bRemoved = true;
			Instigator.DeleteInventory(self);
			__NFUN_272__(Instigator);
			LifeSpan = 1.1000000;
		}
	}
	return;
}
