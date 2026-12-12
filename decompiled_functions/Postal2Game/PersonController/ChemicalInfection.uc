Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.PersonController.ChemicalInfection'
function ChemicalInfection()
{
	local @NULL Doer;

	// End:0x199
	if(__NFUN_114__(MyPawn.MyBodyChem, none))
	{
		// End:0x3B
		if(__NFUN_130__(__NFUN_119__(Doer, Pawn), __NFUN_119__(Doer, none)))
		{
			SetAttacker(Doer);
		}
		MyPawn.SetInfected(Doer);
		MyPawn.DropBoltons(MyPawn.Velocity);
		// End:0x199
		if(__NFUN_177__(MyPawn.TakesChemDamage, float(0)))
		{
			// End:0x143
			if(__NFUN_132__(__NFUN_180__(MyPawn.TakesChemDamage, 1.0000000), __NFUN_129__(MyPawn.bHasViolentWeapon)))
			{
				// End:0x100
				if(__NFUN_176__(__NFUN_171__(0.0500000, MyPawn.HealthMax), float(MyPawn.Health)))
				{
					MyPawn.Health = int(__NFUN_171__(0.0500000, MyPawn.HealthMax));
				}
				ThrowWeapon();
				PickRandomDest(__NFUN_171__(2.0000000, float(70)));
				// End:0x12A
				if(__NFUN_281__('LegMotionToTarget'))
				{
					bPreserveMotionValues = true;
				}
				SetNextState('PrepDeathCrawl');
				GotoStateSave('RunFromAnthrax');				
			}
			else
			{
				DangerPos = MyPawn.Location;
				GenSafeRangeMin();
				// End:0x187
				if(__NFUN_130__(__NFUN_119__(Doer, none), __NFUN_119__(Doer, MyPawn)))
				{
					SetNextState('ShootAtAttacker');					
				}
				else
				{
					SetNextState('Thinking');
				}
				__NFUN_113__('DoPuking');
			}
		}
	}
	return;
}
