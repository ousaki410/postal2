Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:814 Names Offset:64 Exports Count:1045 Exports Offset:270646 Imports Count:364 Imports Offset:267415
GUID:9ADC74D641D6AA267F19B489F5134FD9
Generations Count:1
Performing command: 'obj decompile AWInventory.GaryHeadWeapon.RemoveMe'
function RemoveMe()
{
	// End:0x127
	if(__NFUN_129__(bRemoved))
	{
		// End:0xC5
		if(__NFUN_154__(int(Level.NetMode), int(NM_Standalone)))
		{
			Instigator.Weapon = none;
			// End:0xA7
			if(__NFUN_119__(P2Player(Instigator.Controller), none))
			{
				P2Player(Instigator.Controller).SwitchToThisWeapon(int(P2Pawn(Instigator).HandsClass.default.InventoryGroup), int(P2Pawn(Instigator).HandsClass.default.GroupOffset), true);
			}
			Instigator.DeleteInventory(self);
			bRemoved = true;
			__NFUN_279__();			
		}
		else
		{
			// End:0xFC
			if(__NFUN_119__(P2Player(Instigator.Controller), none))
			{
				P2Player(Instigator.Controller).ClientSwitchToHands(true);
			}
			bRemoved = true;
			Instigator.DeleteInventory(self);
			__NFUN_272__(Instigator);
			LifeSpan = 1.1000000;
		}
	}
	return;
}
