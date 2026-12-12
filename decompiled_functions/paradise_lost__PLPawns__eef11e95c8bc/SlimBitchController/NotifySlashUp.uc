Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.SlimBitchController.NotifySlashUp'
function NotifySlashUp()
{
	// End:0xD4
	if(__NFUN_130__(IsCloseEnoughToHit(), IsInFacingAngle(PostalDude, FinisherUpwardSlashAngle)))
	{
		PostalDude.TakeDamage(int(FinisherUpwardSlashDamage), Pawn, PostalDude.Location, vect(0.0000000, 0.0000000, 0.0000000), SlashDamageType);
		bFinisherSlashHit = true;
		bCanUseFinisher = false;
		FinisherCurTime = 0.0000000;
		FinisherStart = PostalDude.Location;
		FinisherEnd = FinisherStart;
		__NFUN_184__(FinisherEnd.Z, FinisherHeight);
		PostalDude.__NFUN_3970__(4);
		PlayBodyHitSound();
		bFinisherInterp = true;
		AddTimer(FinisherCooldown, 'EnableFinisher', false);		
	}
	else
	{
		bFinisherSlashHit = false;
	}
	return;
}
