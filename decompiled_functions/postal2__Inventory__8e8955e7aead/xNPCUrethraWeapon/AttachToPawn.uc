Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.xNPCUrethraWeapon.AttachToPawn'
simulated function AttachToPawn()
{
	local @NULL P;

	// End:0xD2
	if(__NFUN_119__(AttachmentClass, none))
	{
		// End:0x3E
		if(__NFUN_114__(ThirdPersonActor, none))
		{
			ThirdPersonActor = __NFUN_278__(AttachmentClass, Owner);
			InventoryAttachment(ThirdPersonActor).InitFor(self);
		}
		BoneName = P.GetWeaponBoneFor(self);
		// End:0x91
		if(__NFUN_254__(BoneName, 'None'))
		{
			ThirdPersonActor.__NFUN_267__(P.Location);
			ThirdPersonActor.__NFUN_298__(P);			
		}
		else
		{
			P.AttachToBone(ThirdPersonActor, 'MALE01 pelvis');
		}
		ThirdPersonActor.SetRelativeLocation(ThirdPersonRelativeLocation);
		ThirdPersonActor.SetRelativeRotation(ThirdPersonRelativeRotation);
	}
	return;
}
