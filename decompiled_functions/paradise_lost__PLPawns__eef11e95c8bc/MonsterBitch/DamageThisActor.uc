Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.MonsterBitch.DamageThisActor'
singular function DamageThisActor()
{
	local @NULL Victim;

	// End:0x2D
	if(__NFUN_132__(__NFUN_114__(Pawn(Victim), none), __NFUN_152__(Pawn(Victim).Health, 0)))
	{
		return;
	}
	// End:0x4E
	if(__NFUN_132__(__NFUN_114__(Victim, none), Victim.bDeleteMe))
	{
		return;
	}
	// End:0x5B
	if(__NFUN_114__(Victim, self))
	{
		return;
	}
	i = 0;
	J0x62:

	// End:0x93 [Loop If]
	if(__NFUN_150__(i, DamagedActors.Length))
	{
		// End:0x89
		if(__NFUN_114__(DamagedActors[i], Victim))
		{
			return;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x62;
	}
	Victim.TakeDamage(Damage, EventInstigator, HitLocation, vect(0.0000000, 0.0000000, 0.0000000), DamageType);
	// End:0x184
	if(__NFUN_130__(__NFUN_119__(Pawn(Victim), none), __NFUN_177__(__NFUN_225__(Momentum), float(0))))
	{
		newloc = Victim.Location;
		__NFUN_184__(newloc.Z, __NFUN_246__(__NFUN_171__(Momentum.Z, float(2)), 0.0000000, 512.0000000));
		Victim.__NFUN_267__(newloc);
		Victim.__NFUN_3970__(2);
		__NFUN_223__(Victim.Velocity, Momentum);
		dlog(__NFUN_168__("Target velocity set to", string(Victim.Velocity)));
	}
	DamagedActors.Insert(0, 1);
	DamagedActors[0] = Victim;
	return;
}
