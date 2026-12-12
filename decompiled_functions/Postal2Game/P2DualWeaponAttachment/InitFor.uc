Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2DualWeaponAttachment.InitFor'
function InitFor()
{
	local @NULL i;

	super.InitFor(i);
	// End:0x121
	if(__NFUN_130__(__NFUN_119__(Pawn(Owner), none), __NFUN_119__(MuzzleFlashClass, none)))
	{
		MuzzleFlash3rd = __NFUN_278__(MuzzleFlashClass, Owner);
		BoneName = Pawn(Owner).GetWeaponBoneFor(i);
		// End:0x97
		if(__NFUN_254__(BoneName, 'None'))
		{
			MuzzleFlash3rd.__NFUN_267__(Owner.Location);
			MuzzleFlash3rd.__NFUN_298__(Owner);			
		}
		else
		{
			Owner.AttachToBone(MuzzleFlash3rd, BoneName);
		}
		LocationOffset = MuzzleOffset;
		// End:0xF9
		if(__NFUN_130__(__NFUN_119__(P2DualWieldWeapon(i), none), __NFUN_119__(P2DualWieldWeapon(i).RightWeapon, none)))
		{
			__NFUN_182__(LocationOffset.Z, float(-1));
		}
		MuzzleFlash3rd.SetRelativeRotation(MuzzleRotationOffset);
		MuzzleFlash3rd.SetRelativeLocation(LocationOffset);
	}
	bStasis = true;
	// End:0x14F
	if(__NFUN_119__(Weapon(Owner), none))
	{
		Weapon(Owner).FlashCount = 0;
	}
	// End:0x16B
	if(__NFUN_119__(Instigator, none))
	{
		Instigator.FlashCount = 0;
	}
	return;
}
