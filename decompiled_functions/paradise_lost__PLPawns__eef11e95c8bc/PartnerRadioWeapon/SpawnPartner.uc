Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerRadioWeapon.SpawnPartner'
function SpawnPartner()
{
	local @NULL SpawnLocation;

	Partner = __NFUN_278__(PartnerClass,,, SpawnLocation);
	// End:0x11A
	if(__NFUN_119__(Partner, none))
	{
		PartnerController = PartnerController(__NFUN_278__(Partner.ControllerClass));
		// End:0xA6
		if(__NFUN_119__(PartnerController, none))
		{
			PartnerController.Possess(Partner);
			PartnerController.Player = Pawn(Owner);
			PartnerController.PlayerController = Pawn(Owner).Controller;
			PartnerController.PlayerRadio = self;
		}
		// End:0xC3
		if(bHasPistol)
		{
			Partner.CreateInventoryByClass(Class'Inventory.PistolWeapon');
		}
		// End:0xE0
		if(bHasShotgun)
		{
			Partner.CreateInventoryByClass(Class'Inventory.ShotGunWeapon');
		}
		// End:0xFD
		if(bHasMachineGun)
		{
			Partner.CreateInventoryByClass(Class'Inventory.MachineGunWeapon');
		}
		// End:0x11A
		if(bHasSniperRifle)
		{
			Partner.CreateInventoryByClass(Class'Inventory.RifleWeapon');
		}
	}
	Partner.__NFUN_3970__(2);
	CurrentCommand = 1;
	MakeCommand();
	CurrentCommand = 5;
	MakeCommand();
	return;
}
