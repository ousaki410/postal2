Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Pawn.CalcDrawOffset'
simulated function CalcDrawOffset()
{
	local @NULL Inv;

	// End:0x3D
	if(__NFUN_114__(P2Player(Controller), none))
	{
		return __NFUN_215__(__NFUN_276__(Inv.PlayerViewOffset, Rotation), __NFUN_213__(BaseEyeHeight, vect(0.0000000, 0.0000000, 1.0000000)));
	}
	DrawOffset = __NFUN_276__(__NFUN_213__(__NFUN_171__(__NFUN_172__(0.9000000, Weapon.DisplayFOV), float(100)), ModifiedPlayerViewOffset(Inv)), GetViewRotation());
	// End:0x93
	if(__NFUN_129__(IsLocallyControlled()))
	{
		__NFUN_184__(DrawOffset.Z, BaseEyeHeight);		
	}
	else
	{
		__NFUN_184__(DrawOffset.Z, EyeHeight);
		// End:0xD6
		if(P2Player(Controller).bWeaponBob)
		{
			__NFUN_223__(DrawOffset, WeaponBob(Inv.BobDamping));
		}
		__NFUN_223__(DrawOffset, CameraShake());
	}
	return DrawOffset;
	return;
}
