Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowPawn.PlayDyingAnim'
function PlayDyingAnim()
{
	local Class DamageType;

	SetNormalRotationRate();
	AnimBlendParams(2, 0.0000000);
	AnimBlendParams(12, 0.0000000);
	__NFUN_259__(GetAnimDeath(), 1.4000000, 0.1500000);
	return;
}
