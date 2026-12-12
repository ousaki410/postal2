Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:281 Names Offset:64 Exports Count:98 Exports Offset:32794 Imports Count:166 Imports Offset:31327
GUID:6B0DB2D945E09F9F2BBD13987A2BFE8B
Generations Count:1
Performing command: 'obj decompile P2R.ProtestSignWeapon.AttachToPawn'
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
	// End:0xE6
	if(__NFUN_129__(P.Controller.__NFUN_281__('ProtestToTarget')))
	{
		ThirdPersonActor.SetRelativeLocation(ThirdPersonRelativeLocation);
		ThirdPersonActor.SetRelativeRotation(ThirdPersonRelativeRotation);
	}
	// End:0x133
	if(__NFUN_119__(ProtestSkin, none))
	{
		// End:0x112
		if(__NFUN_119__(A, none))
		{
			A.Skins[0] = ProtestSkin;
		}
		// End:0x133
		if(__NFUN_119__(ThirdPersonActor, none))
		{
			ThirdPersonActor.Skins[0] = ProtestSkin;
		}
	}
	return;
}
