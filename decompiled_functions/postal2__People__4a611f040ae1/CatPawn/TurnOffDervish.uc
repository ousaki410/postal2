Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.CatPawn.TurnOffDervish'
function TurnOffDervish()
{
	LinkMesh(default.Mesh);
	StopDust();
	StopBloodMist();
	AccelRate = default.AccelRate;
	GroundSpeed = default.GroundSpeed;
	__NFUN_3970__(2);
	// End:0x50
	if(__NFUN_119__(AmbientSound, none))
	{
		__NFUN_264__(DervishEndSound, 0,,,, GenPitch());
	}
	AmbientSound = none;
	SoundVolume = default.SoundVolume;
	SoundRadius = default.SoundRadius;
	TakeDamageModifier = default.TakeDamageModifier;
	return;
}
