Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Inventory.AttachToPawn'
simulated function AttachToPawn()
{
	local @NULL P;

	// End:0x33
	if(__NFUN_114__(ThirdPersonActor, none))
	{
		ThirdPersonActor = __NFUN_278__(AttachmentClass, Owner);
		InventoryAttachment(ThirdPersonActor).InitFor(self);
	}
	BoneName = P.GetWeaponBoneFor(self);
	// End:0x86
	if(__NFUN_254__(BoneName, 'None'))
	{
		ThirdPersonActor.__NFUN_267__(P.Location);
		ThirdPersonActor.__NFUN_298__(P);		
	}
	else
	{
		P.AttachToBone(ThirdPersonActor, BoneName);
	}
	ThirdPersonActor.SetRelativeLocation(ThirdPersonRelativeLocation);
	ThirdPersonActor.SetRelativeRotation(ThirdPersonRelativeRotation);
	return;
}
