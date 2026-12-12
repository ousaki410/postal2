Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.ZackWardController.Timer'
function Timer()
{
	local @NULL Inv;

	// End:0x148
	if(__NFUN_119__(ZackWard, none))
	{
		// End:0x119
		if(__NFUN_151__(ZackWard.BaseEquipment.Length, 0))
		{
			ZackWard.AddDefaultInventory();
			Inv = Pawn.FindInventoryType(ZackWard.BaseEquipment[0].WeaponClass);
			DualWieldWeapon = P2DualWieldWeapon(Inv);
			// End:0xC7
			if(__NFUN_130__(__NFUN_119__(Inv, none), __NFUN_119__(Weapon(Inv), none)))
			{
				Weapon(Inv).TraceAccuracy = FireAccuracy;
				Pawn.PendingWeapon = Weapon(Inv);
				Pawn.ChangedWeapon();
			}
			// End:0x119
			if(__NFUN_119__(DualWieldWeapon, none))
			{
				DualWieldWeapon.SetupDualWielding();
				DualWieldWeapon.__NFUN_113__('ToggleDualWielding');
				// End:0x119
				if(__NFUN_119__(DualWieldWeapon.LeftWeapon, none))
				{
					LeftWeapon = DualWieldWeapon.LeftWeapon;
				}
			}
		}
		ZackWard.ZackWardController = self;
		// End:0x148
		if(__NFUN_119__(LeftWeapon, none))
		{
			ZackWard.LeftWeapon = LeftWeapon;
		}
	}
	// End:0x175
	foreach __NFUN_313__(Class'Engine.Pawn', Player)
	{
		// End:0x174
		if(__NFUN_119__(PlayerController(Player.Controller), none))
		{
			// End:0x175
			break;
		}		
	}	
	MaxBurstCount = int(RandRange(BurstCount.Min, BurstCount.Max));
	Pawn.__NFUN_3970__(2);
	__NFUN_113__('FiringDown');
	return;
}
