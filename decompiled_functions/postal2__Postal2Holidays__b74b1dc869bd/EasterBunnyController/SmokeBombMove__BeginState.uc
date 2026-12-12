Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1974 Names Offset:64 Exports Count:1765 Exports Offset:398894 Imports Count:748 Imports Offset:392249
GUID:33E6C9A9418BFEF843C0149DAF9F39F0
Generations Count:1
Performing command: 'obj decompile Postal2Holidays.EasterBunnyController.SmokeBombMove.BeginState'
function BeginState()
{
	LogDebug("Entered SmokeBombMove state...");
	bAttacking = true;
	bCanUseSmokeBomb = false;
	SmokeBombBoltOn = __NFUN_278__(Class'Postal2Game.BoltonPart');
	// End:0xA1
	if(__NFUN_119__(SmokeBombBoltOn, none))
	{
		SmokeBombBoltOn.SetStaticMesh(SmokeBombStaticMesh);
		SmokeBombBoltOn.SetDrawType(8);
		Pawn.AttachToBone(SmokeBombBoltOn, SmokeBombBone);
		SmokeBombBoltOn.SetRelativeLocation(SmokeBombOffset);
	}
	AddTimer(SmokeBombTeleport.MoveTime, 'SmokeBombFinished', false);
	AddTimer(SmokeBombTeleport.ReuseTime, 'EnableSmokeBomb', false);
	PlayAnimByDuration(SmokeBombAnim, SmokeBombTeleport.MoveTime, SmokeBombBlendTime);
	return;
}
