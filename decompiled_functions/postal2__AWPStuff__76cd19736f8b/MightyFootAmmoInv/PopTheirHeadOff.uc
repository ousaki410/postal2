Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.MightyFootAmmoInv.PopTheirHeadOff'
function PopTheirHeadOff()
{
	local @NULL Victim;

	// End:0x172
	if(__NFUN_119__(PersonPawn(Victim), none))
	{
		PVict = PersonPawn(Victim);
		// End:0x172
		if(__NFUN_130__(__NFUN_114__(PVict.FluidSpout, none), P2GameInfo(Level.Game).AllowBloodSpouts()))
		{
			// End:0xDA
			if(__NFUN_119__(Head(PVict.myHead).PukeStream, none))
			{
				PVict.FluidSpout = __NFUN_278__(Class'FX.PukePourFeeder', PVict,, Location);
				PVict.FluidSpout.SetFluidType(Head(PVict.myHead).PukeStream.MyType);				
			}
			else
			{
				PVict.FluidSpout = __NFUN_278__(Class'BasePeople.BloodSpoutFeeder', PVict,, Location);
			}
			PVict.FluidSpout.MyOwner = self;
			PVict.FluidSpout.SetStartSpeeds(100.0000000, 10.0000000);
			PVict.AttachToBone(PVict.FluidSpout, PVict.'MALE01 head');
			PVict.SnapSpout(true);
		}
	}
	i = 0;
	J0x179:

	// End:0x2D5 [Loop If]
	if(__NFUN_150__(i, 3))
	{
		// End:0x1A8
		if(__NFUN_114__(Victim.myHead, none))
		{
			Victim.SetupHead();
		}
		Victim.DetachFromBone(Victim.myHead);
		Head(Victim.myHead).StopPuking();
		Head(Victim.myHead).StopDripping();
		Victim.myHead.SetupAfterDetach();
		HeadBloodTrail = __NFUN_278__(Class'FX.BloodChunksDripping', Victim);
		HeadBloodTrail.Emitters[0].RespawnDeadParticles = false;
		HeadBloodTrail.__NFUN_298__(Victim);
		Victim.myHead.__NFUN_113__('Dead');
		Victim.myHead.GiveMomentum(Momentum);
		headeffects = __NFUN_278__(Class'FX.PoppedHeadEffects',,, HitLocation);
		headeffects.SetRelativeMotion(Momentum, Velocity);
		Victim.DissociateHead(false);
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x179;
	}
	return;
}
