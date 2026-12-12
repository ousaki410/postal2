Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2WeaponAttachment.GetEffectStart'
simulated function GetEffectStart()
{
	local @NULL Start;

	P = Pawn(Owner);
	PC = PlayerController(P.Controller);
	// End:0x87
	if(__NFUN_130__(__NFUN_130__(P.IsLocallyControlled(), __NFUN_119__(PC, none)), __NFUN_129__(PC.bBehindView)))
	{
		Start = __NFUN_215__(Instigator.Weapon.Location, EffectLocationOffset[1]);		
	}
	else
	{
		C = Instigator.GetBoneCoords(Instigator.GetWeaponBoneFor(none));
		__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
		Start = __NFUN_215__(__NFUN_215__(__NFUN_215__(C.Origin, __NFUN_212__(X, EffectLocationOffset[0].X)), __NFUN_212__(Y, EffectLocationOffset[0].Y)), __NFUN_212__(Z, EffectLocationOffset[0].Z));
	}
	Rot = Instigator.GetViewRotation();
	return;
}
