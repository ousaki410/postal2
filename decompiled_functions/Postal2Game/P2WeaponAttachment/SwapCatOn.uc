Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2WeaponAttachment.SwapCatOn'
simulated function SwapCatOn()
{
	local name BoneName;

	P = Pawn(Owner);
	// End:0xF6
	if(__NFUN_119__(P, none))
	{
		BoneName = P.GetWeaponBoneFor(P.Weapon);
		// End:0x4F
		if(__NFUN_254__(BoneName, 'None'))
		{
			return;
		}
		// End:0x97
		if(__NFUN_130__(__NFUN_130__(__NFUN_180__(CatOffset.X, float(0)), __NFUN_180__(CatOffset.Y, float(0))), __NFUN_180__(CatOffset.Z, float(0))))
		{
			GetCatOffset = MuzzleOffset;			
		}
		else
		{
			GetCatOffset = CatOffset;
		}
		CatSilencer3rd = __NFUN_278__(Class'Postal2Game.xCatSilencer', Owner);
		P.AttachToBone(CatSilencer3rd, BoneName);
		CatSilencer3rd.SetRelativeRotation(MuzzleRotationOffset);
		CatSilencer3rd.SetRelativeLocation(GetCatOffset);
	}
	return;
}
