Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:754 Names Offset:64 Exports Count:603 Exports Offset:167208 Imports Count:315 Imports Offset:164446
GUID:CB346BEE48D661248F5864B94904ABA7
Generations Count:1
Performing command: 'obj decompile PLFX.FlamethrowerEmitter.Tick'
event Tick()
{
	local float DeltaTime;

	__NFUN_184__(DamageStack, __NFUN_171__(DeltaTime, DamageRate));
	// End:0x134
	if(__NFUN_179__(DamageStack, 1.0000000))
	{
		// End:0x133
		foreach __NFUN_312__(Class'Engine.Actor', Other, Range)
		{
			TargetDir = __NFUN_226__(__NFUN_216__(Other.Location, Location));
			MinAngle = __NFUN_175__(1.0000000, __NFUN_172__(angle, float(180)));
			// End:0x132
			if(__NFUN_179__(__NFUN_219__(TargetDir, Vector(Rotation)), MinAngle))
			{
				// End:0xF2
				if(__NFUN_130__(__NFUN_119__(FPSPawn(Other), none), __NFUN_114__(FPSPawn(Other).MyBodyFire, none)))
				{
					Other.TakeDamage(int(DamageStack), Pawn(Owner), Other.Location, vect(0.0000000, 0.0000000, 0.0000000), FireDamageType);
					// End:0x132
					continue;
				}
				Other.TakeDamage(int(DamageStack), Pawn(Owner), Other.Location, vect(0.0000000, 0.0000000, 0.0000000), ContinuousDamageType);
			}			
		}		
	}
	// End:0x153
	if(__NFUN_177__(DamageStack, 1.0000000))
	{
		DamageStack = __NFUN_173__(DamageStack, float(1));
	}
	return;
}
