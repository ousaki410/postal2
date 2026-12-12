Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.DualCatableWeapon.Idle.Tick'
function Tick()
{
	local float DeltaTime;

	super(Actor).Tick(DeltaTime);
	// End:0xD9
	if(__NFUN_154__(CatOnGun, 1))
	{
		// End:0x41
		if(bMoaning)
		{
			__NFUN_185__(TimeMoan, DeltaTime);
			// End:0x3E
			if(__NFUN_178__(TimeMoan, float(0)))
			{
				ResetMoanVals();
			}			
		}
		else
		{
			__NFUN_184__(TimeMoan, DeltaTime);
			// End:0xD9
			if(__NFUN_177__(TimeMoan, TimeTillMoan))
			{
				bMoaning = true;
				// End:0x7A
				if(__NFUN_178__(__NFUN_195__(), 0.5000000))
				{
					soundI = 0;					
				}
				else
				{
					soundI = int(__NFUN_171__(__NFUN_195__(), 3.0000000));
				}
				Instigator.PlayOwnedSound(CatMoanSound[soundI], 1, 1.0000000, false, 1000.0000000, __NFUN_174__(0.9600000, __NFUN_171__(__NFUN_195__(), 0.0800000)));
				TimeMoan = GetSoundDuration(CatMoanSound[soundI]);
			}
		}
	}
	return;
}
