Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.PerformLongPunch.Notify_StartAttack'
function Notify_StartAttack()
{
	local int i;

	global.Notify_StartAttack();
	newRot = MyPawn.Rotation;
	__NFUN_161__(newRot.Yaw, 512);
	MyPawn.__NFUN_299__(newRot);
	i = 15;
	J0x44:

	// End:0x82 [Loop If]
	if(__NFUN_152__(i, 22))
	{
		MyPawn.ActivateAttack(i, LongPunchDamage, LongPunchMomentum, LongPunchDamageType, LongPunchHitSound);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x44;
	}
	return;
}
