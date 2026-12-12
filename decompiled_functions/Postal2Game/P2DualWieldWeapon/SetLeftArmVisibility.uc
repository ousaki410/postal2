Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2DualWieldWeapon.SetLeftArmVisibility'
function SetLeftArmVisibility()
{
	local int i;

	// End:0x1D
	if(bDualWielding)
	{
		SetBoneScale(0, 0.0000000, LeftHandBoneName);		
	}
	else
	{
		SetBoneScale(0, 1.0000000, LeftHandBoneName);
	}
	// End:0x4A
	if(__NFUN_119__(RightWeapon, none))
	{
		SetBoneScale(0, 0.0000000, LeftHandBoneName);
	}
	// End:0xB4
	if(__NFUN_119__(LeftWeapon, none))
	{
		i = 0;
		J0x5C:

		// End:0xB4 [Loop If]
		if(__NFUN_150__(i, Skins.Length))
		{
			// End:0xAA
			if(__NFUN_114__(default.Skins[i], Class'Postal2Game.P2Player'.default.DefaultHandsTexture))
			{
				LeftWeapon.Skins[i] = Skins[i];
			}
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0x5C;
		}
	}
	return;
}
