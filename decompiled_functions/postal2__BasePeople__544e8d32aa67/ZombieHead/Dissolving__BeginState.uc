Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.ZombieHead.Dissolving.BeginState'
function BeginState()
{
	local @NULL stpt;

	__NFUN_280__(DissolveTime, false);
	AmbientSound = DissolveSound;
	SoundRadius = 30.0000000;
	TransientSoundRadius = SoundRadius;
	SoundVolume = 255;
	TransientSoundVolume = float(SoundVolume);
	SoundPitch = byte(0.7500000);
	// End:0x85
	if(__NFUN_119__(dissolveclass, none))
	{
		stpt = Location;
		__NFUN_185__(stpt.Z, __NFUN_171__(0.5000000, default.CollisionHeight));
		MakeDissolvePuddle(stpt);
	}
	return;
}
