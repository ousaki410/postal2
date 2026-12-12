Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.DogPawn.PlayCatchProjectile'
function PlayCatchProjectile()
{
	AnimBlendParams(2, 0.0000000);
	__NFUN_259__(GetAnimPounce(), 3.0000000, 0.1000000);
	__NFUN_264__(BitingSounds[__NFUN_167__(2)], 5,,,, GenPitch());
	GroundSpeed = PounceSpeed;
	return;
}
