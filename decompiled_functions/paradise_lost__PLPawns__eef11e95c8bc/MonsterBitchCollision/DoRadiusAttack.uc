Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitchCollision.DoRadiusAttack'
function DoRadiusAttack()
{
	local float UseRadius;

	// End:0x0D
	if(__NFUN_154__(DamageDealt, 0))
	{
		return;
	}
	// End:0x191
	foreach __NFUN_312__(Class'Engine.Pawn', P, UseRadius, Location)
	{
		// End:0xF7
		if(bScale)
		{
			Dist = __NFUN_225__(__NFUN_216__(P.Location, Location));
			usedam = __NFUN_171__(float(DamageDealt), __NFUN_172__(__NFUN_175__(UseRadius, Dist), UseRadius));
			Dir = __NFUN_216__(P.Location, MyPawn.Location);
			UseMom = __NFUN_213__(MomentumMag, Dir);
			UseMom = __NFUN_212__(UseMom, __NFUN_172__(__NFUN_175__(UseRadius, Dist), UseRadius));
			MyPawn.DamageThisActor(P, int(usedam), MyPawn, Location, UseMom, MyDamageType);
			// End:0x190
			continue;
		}
		Dist = __NFUN_225__(__NFUN_216__(P.Location, Location));
		Dir = __NFUN_226__(__NFUN_216__(P.Location, MyPawn.Location));
		UseMom = __NFUN_213__(MomentumMag, Dir);
		UseMom.Z = __NFUN_186__(UseMom.Z);
		MyPawn.DamageThisActor(P, DamageDealt, MyPawn, Location, UseMom, MyDamageType);		
	}	
	return;
}
