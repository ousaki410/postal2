Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:570 Names Offset:64 Exports Count:242 Exports Offset:81079 Imports Count:412 Imports Offset:77399
GUID:082F2B314BF23459F6B366A67DFE0B03
Generations Count:1
Performing command: 'obj decompile MultiStuff.MpFemale.GetWeaponBoneFor'
function GetWeaponBoneFor()
{
	local @NULL i;

	// End:0x19
	if(__NFUN_119__(UrethraWeapon(i), none))
	{
		return 'MALE01 pelvis';		
	}
	else
	{
		return super(PersonPawn).GetWeaponBoneFor(i);
	}
	return;
}
