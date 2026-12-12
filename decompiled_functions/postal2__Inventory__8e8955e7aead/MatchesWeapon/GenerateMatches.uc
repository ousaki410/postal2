Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.MatchesWeapon.GenerateMatches'
function GenerateMatches()
{
	local @NULL HitLocation;

	i = int(__NFUN_175__(float(0), 2.0000000));
	J0x12:

	// End:0x213 [Loop If]
	if(__NFUN_178__(float(i), 2.0000000))
	{
		j = int(__NFUN_175__(float(0), 2.0000000));
		J0x35:

		// End:0x209 [Loop If]
		if(__NFUN_178__(float(j), 2.0000000))
		{
			__NFUN_229__(Instigator.GetViewRotation(), X, Y, Z);
			StartTrace = GetFireStart(X, Y, Z);
			AdjustedAim = Instigator.AdjustAim(AmmoType, StartTrace, int(__NFUN_171__(float(2), aimerror)));
			AdjustedAim.Yaw = int(__NFUN_175__(__NFUN_174__(float(__NFUN_146__(AdjustedAim.Yaw, int(__NFUN_172__(float(__NFUN_144__(2048, j)), 2.0000000)))), __NFUN_171__(__NFUN_195__(), float(1024))), float(__NFUN_145__(1024, 2))));
			AdjustedAim.Pitch = int(__NFUN_175__(__NFUN_174__(float(__NFUN_146__(AdjustedAim.Pitch, int(__NFUN_172__(float(__NFUN_144__(2048, i)), 2.0000000)))), __NFUN_171__(__NFUN_195__(), float(1024))), float(__NFUN_145__(1024, 2))));
			HitActor = __NFUN_277__(HitLocation, HitNormal, Instigator.Location, StartTrace, true);
			// End:0x1FF
			if(__NFUN_132__(__NFUN_114__(HitActor, none), __NFUN_130__(__NFUN_129__(HitActor.bStatic), __NFUN_129__(HitActor.bWorldGeometry))))
			{
				thematch = __NFUN_278__(Class'FX.FireMatch', Instigator,, StartTrace, AdjustedAim);
				// End:0x1FF
				if(__NFUN_119__(thematch, none))
				{
					// End:0x1FF
					if(__NFUN_119__(HitActor, none))
					{
						HitActor.Touch(thematch);
						thematch.Touch(HitActor);
					}
				}
			}
			__NFUN_165__(j);
			// [Loop Continue]
			goto J0x35;
		}
		__NFUN_165__(i);
		// [Loop Continue]
		goto J0x12;
	}
	return;
}
