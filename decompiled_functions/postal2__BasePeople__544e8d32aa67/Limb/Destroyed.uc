Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.Limb.Destroyed'
function Destroyed()
{
	// End:0x21
	if(__NFUN_119__(BloodFlow, none))
	{
		BloodFlow.SelfDestroy();
		BloodFlow = none;
	}
	// End:0x42
	if(__NFUN_119__(MyPartFire, none))
	{
		MyPartFire.SelfDestroy();
		MyPartFire = none;
	}
	// End:0x63
	if(__NFUN_119__(MyPartChem, none))
	{
		MyPartChem.SelfDestroy();
		MyPartChem = none;
	}
	// End:0x84
	if(__NFUN_119__(LimbDrips, none))
	{
		LimbDrips.SelfDestroy();
		LimbDrips = none;
	}
	super(Actor).Destroyed();
	return;
}
