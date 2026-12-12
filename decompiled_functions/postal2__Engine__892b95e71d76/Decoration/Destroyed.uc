Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Decoration.Destroyed'
simulated function Destroyed()
{
	local @NULL dropped;

	// End:0x78
	if(__NFUN_154__(int(Role), int(ROLE_Authority)))
	{
		// End:0x53
		if(__NFUN_130__(__NFUN_119__(contents, none), __NFUN_129__(Level.bStartup)))
		{
			dropped = __NFUN_278__(contents);
			dropped.DropFrom(Location);
		}
		TriggerEvent(Event, self, none);
		// End:0x78
		if(bPushSoundPlaying)
		{
			__NFUN_264__(EndPushSound, 1, 0.0000000);
		}
	}
	// End:0x184
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_155__(int(Level.NetMode), int(NM_DedicatedServer)), __NFUN_129__(PhysicsVolume.bDestructive)), __NFUN_151__(NumFrags, 0)), __NFUN_119__(FragType, none)))
	{
		BaseSize = __NFUN_172__(__NFUN_171__(0.8000000, __NFUN_193__(__NFUN_171__(CollisionRadius, CollisionHeight))), float(NumFrags));
		i = 0;
		J0xEC:

		// End:0x184 [Loop If]
		if(__NFUN_150__(i, NumFrags))
		{
			S = __NFUN_278__(FragType, Owner,, __NFUN_215__(Location, __NFUN_213__(CollisionRadius, __NFUN_252__())));
			S.CalcVelocity(FragMomentum);
			// End:0x154
			if(__NFUN_119__(FragSkin, none))
			{
				S.Skins[0] = FragSkin;
			}
			S.SetDrawScale(__NFUN_171__(BaseSize, __NFUN_174__(0.5000000, __NFUN_171__(0.7000000, __NFUN_195__()))));
			__NFUN_165__(i);
			// [Loop Continue]
			goto J0xEC;
		}
	}
	super.Destroyed();
	return;
}
