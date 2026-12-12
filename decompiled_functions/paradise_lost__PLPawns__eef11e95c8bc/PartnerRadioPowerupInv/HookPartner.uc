Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerRadioPowerupInv.HookPartner'
function HookPartner()
{
	// End:0x14
	foreach __NFUN_313__(Class'PLPawns.PartnerPawn', OurPartner)
	{
		// End:0x14
		break;		
	}	
	// End:0x22
	if(__NFUN_114__(OurPartner, none))
	{
		return;
	}
	// End:0x3D
	if(__NFUN_114__(PartnerController(OurPartner.Controller), none))
	{
		return;
	}
	OurController = PartnerController(OurPartner.Controller);
	OurController.Player = Pawn(Owner);
	OurController.PlayerController = Pawn(Owner).Controller;
	OurPartner.CreateInventoryByClass(Class'Inventory.ShotGunWeapon');
	OurPartner.__NFUN_3970__(2);
	MakeCommand(7);
	MakeCommand(6);
	MakeCommand(4);
	MakeCommand(1);
	PartnerState = 1;
	P2Player(Instigator.Controller).UpdateHudInvHints();
	__NFUN_113__('None');
	return;
}
