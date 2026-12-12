Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1783 Names Offset:64 Exports Count:2587 Exports Offset:521314 Imports Count:540 Imports Offset:516491
GUID:F79D127D4537CB7FA5CE8591F0693E10
Generations Count:1
Performing command: 'obj decompile MultiBase.Bot.Possess'
function Possess()
{
	local @NULL aPawn;

	// End:0x73
	if(__NFUN_119__(MpPawn(aPawn), none))
	{
		// End:0x43
		if(__NFUN_123__(MpPawn(aPawn).default.VoiceType, ""))
		{
			VoiceType = MpPawn(aPawn).default.VoiceType;
		}
		// End:0x73
		if(__NFUN_123__(VoiceType, ""))
		{
			PlayerReplicationInfo.VoiceType = Class<VoicePack>(DynamicLoadObject(VoiceType, Class'Core.Class'));
		}
	}
	SetPeripheralVision();
	// End:0x9A
	if(__NFUN_180__(Skill, float(7)))
	{
		RotationRate.Yaw = 100000;		
	}
	else
	{
		RotationRate.Yaw = int(__NFUN_174__(float(30000), __NFUN_171__(float(4000), Skill)));
	}
	bCanDuck = __NFUN_179__(Skill, float(5));
	Pawn.SetMovementPhysics();
	// End:0x106
	if(__NFUN_154__(int(Pawn.Physics), int(1)))
	{
		Pawn.__NFUN_3970__(2);
	}
	__NFUN_117__('NotifyBump');
	super.Possess(aPawn);
	return;
}
