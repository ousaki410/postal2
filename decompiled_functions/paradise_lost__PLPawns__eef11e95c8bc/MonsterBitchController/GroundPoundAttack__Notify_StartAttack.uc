Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.GroundPoundAttack.Notify_StartAttack'
function Notify_StartAttack()
{
	local int i;

	global.Notify_StartAttack();
	i = 9;
	J0x0E:

	// End:0x4C [Loop If]
	if(__NFUN_152__(i, 14))
	{
		MyPawn.ActivateAttack(i, GroundPoundDamage, GroundPoundMomentum, GroundPoundDamageType, GroundPoundHitSound);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0E;
	}
	i = 17;
	J0x54:

	// End:0x92 [Loop If]
	if(__NFUN_152__(i, 22))
	{
		MyPawn.ActivateAttack(i, GroundPoundDamage, GroundPoundMomentum, GroundPoundDamageType, GroundPoundHitSound);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x54;
	}
	return;
}
