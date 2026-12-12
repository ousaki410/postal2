Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2WeaponAttachment.GetRandPitch'
simulated function GetRandPitch()
{
	local float ReturnValue;

	// End:0x31
	if(__NFUN_119__(WeapClass, none))
	{
		return __NFUN_174__(WeapClass.default.WeaponFirePitchStart, __NFUN_171__(__NFUN_195__(), WeapClass.default.WeaponFirePitchRand));		
	}
	else
	{
		return 1.0000000;
	}
	return;
}
