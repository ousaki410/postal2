Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.FireTorsoEmitter.WaitAfterFade.BeginState'
simulated function BeginState()
{
	local int i;

	i = 0;
	J0x07:

	// End:0x54 [Loop If]
	if(__NFUN_150__(i, Emitters.Length))
	{
		Emitters[i].RespawnDeadParticles = false;
		SuperSpriteEmitter(Emitters[i]).AllowParticleSpawn = false;
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x07;
	}
	// End:0x78
	if(__NFUN_119__(P2Pawn(MyPawn), none))
	{
		P2Pawn(MyPawn).StopAllDripping();
	}
	// End:0x94
	if(__NFUN_119__(MyPawn, none))
	{
		MyPawn.bExtraFlammable = false;
	}
	return;
}
