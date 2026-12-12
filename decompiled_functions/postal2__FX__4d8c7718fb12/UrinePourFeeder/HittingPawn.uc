Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.UrinePourFeeder.HittingPawn'
function HittingPawn()
{
	local @NULL fpawn;

	// End:0x36
	if(__NFUN_119__(ScriptedController(fpawn.Controller), none))
	{
		ScriptedController(fpawn.Controller).ShortCircuit();
	}
	lambc = LambController(fpawn.Controller);
	// End:0x90
	if(__NFUN_119__(lambc, none))
	{
		lambc.HitWithFluid(MyType, HitLocation);
		lambc.BodyJuiceSquirtedOnMe(P2Pawn(MyOwner), false);		
	}
	else
	{
		// End:0xDC
		if(__NFUN_119__(P2Pawn(fpawn), none))
		{
			P2Pawn(fpawn).HitWithFluid(MyType, HitLocation);
			P2Pawn(fpawn).AttemptZombieRevival(P2Pawn(MyOwner));
		}
	}
	// End:0x1CE
	if(__NFUN_119__(fpawn.MyBodyFire, none))
	{
		MakeSteam();
		MySteam.__NFUN_267__(HitLocation);
		fpawn.MyBodyFire.TakeDamage(int(__NFUN_171__(0.0500000, Quantity)), Pawn(MyOwner), HitLocation, vect(0.0000000, 0.0000000, 0.0000000), Class'BaseFX.ExtinguishDamage');
		// End:0x1CE
		if(__NFUN_119__(PlayerController(Pawn(MyOwner).Controller), none))
		{
			// End:0x1CE
			if(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)))
			{
				PlayerController(Pawn(MyOwner).Controller).GetEntryLevel().EvaluateAchievement(PlayerController(Pawn(MyOwner).Controller), 'FireExtinguisher');
			}
		}
	}
	return;
}
