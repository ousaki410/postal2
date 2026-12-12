Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.Dissolving.BeginState'
function BeginState()
{
	local @NULL usecoords;

	__NFUN_280__(DissolveTime, false);
	AmbientSound = DissolveSound;
	SoundRadius = 30.0000000;
	TransientSoundRadius = SoundRadius;
	SoundVolume = 255;
	TransientSoundVolume = float(SoundVolume);
	SoundPitch = byte(0.7500000);
	// End:0xFB
	if(__NFUN_119__(dissolveclass, none))
	{
		usecoords = GetBoneCoords('MALE01 neck');
		MakeDissolvePuddle(usecoords.Origin);
		usecoords = GetBoneCoords('MALE01 pelvis');
		MakeDissolvePuddle(usecoords.Origin);
		// End:0xCA
		if(__NFUN_154__(int(BoneArr[6]), 1))
		{
			usecoords = GetBoneCoords('MALE01 r calf');
			MakeDissolvePuddle(usecoords.Origin);
		}
		// End:0xFB
		if(__NFUN_154__(int(BoneArr[4]), 1))
		{
			usecoords = GetBoneCoords('MALE01 L Calf');
			MakeDissolvePuddle(usecoords.Origin);
		}
	}
	return;
}
