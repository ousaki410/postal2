Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2WeaponAttachment.PostBeginPlay'
simulated function PostBeginPlay()
{
	local name BoneName;

	super(Actor).PostBeginPlay();
	P = Pawn(Owner);
	// End:0xE2
	if(__NFUN_130__(__NFUN_119__(P, none), __NFUN_119__(MuzzleFlashClass, none)))
	{
		MuzzleFlash3rd = __NFUN_278__(MuzzleFlashClass, Owner);
		BoneName = P.GetWeaponBoneFor(P.Weapon);
		// End:0xA1
		if(__NFUN_254__(BoneName, 'None'))
		{
			MuzzleFlash3rd.__NFUN_267__(P.Location);
			MuzzleFlash3rd.__NFUN_298__(P);			
		}
		else
		{
			P.AttachToBone(MuzzleFlash3rd, BoneName);
		}
		MuzzleFlash3rd.SetRelativeRotation(MuzzleRotationOffset);
		MuzzleFlash3rd.SetRelativeLocation(MuzzleOffset);
	}
	bStasis = true;
	// End:0x110
	if(__NFUN_119__(Weapon(Owner), none))
	{
		Weapon(Owner).FlashCount = 0;
	}
	// End:0x12C
	if(__NFUN_119__(Instigator, none))
	{
		Instigator.FlashCount = 0;
	}
	return;
}
