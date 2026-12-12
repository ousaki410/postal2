Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchController.PerformInhaleAttack.Notify_StartAttack'
function Notify_StartAttack()
{
	local int i;

	global.Notify_StartAttack();
	i = 5;
	J0x0E:

	// End:0x4D [Loop If]
	if(__NFUN_152__(i, 6))
	{
		MyPawn.ActivateAttack(i, 0, 0.0000000, MyPawn.InhaleEventDamageType, none);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x0E;
	}
	// End:0x13F
	if(__NFUN_119__(InhaleEffect, none))
	{
		Effect = __NFUN_278__(InhaleEffect,,, MyPawn.CollisionParts[17].part.Location);
		// End:0x13F
		if(__NFUN_119__(Effect, none))
		{
			MyPawn.AttachToBone(Effect, 'mouf');
			Effect.SetRelativeRotation(InhaleRelRot);
			// End:0xFA
			if(__NFUN_119__(InhaleSound, none))
			{
				Effect.__NFUN_264__(InhaleSound, 3, MyPawn.TransientSoundVolume,, MyPawn.TransientSoundRadius);
			}
			MyInhaleEmitter = Effect;
			Effect.MyBitch = self;
			usecoords = MyPawn.GetBoneCoords('mouf');
			InhaleOrigin = usecoords.Origin;
		}
	}
	return;
}
