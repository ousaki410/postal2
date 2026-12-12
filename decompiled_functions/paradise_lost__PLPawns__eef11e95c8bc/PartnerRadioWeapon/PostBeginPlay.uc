Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PartnerRadioWeapon.PostBeginPlay'
simulated function PostBeginPlay()
{
	super.PostBeginPlay();
	PartnerSpawnCurTime = 0.0000000;
	SetBoneScale(0, 0.0000000, 'MESH_Grenade');
	RadioBoltOn = __NFUN_278__(Class'PLPawns.PartnerRadioBoltOn');
	// End:0x4B
	if(__NFUN_119__(RadioBoltOn, none))
	{
		AttachToBone(RadioBoltOn, RadioBoltonBone);
	}
	return;
}
