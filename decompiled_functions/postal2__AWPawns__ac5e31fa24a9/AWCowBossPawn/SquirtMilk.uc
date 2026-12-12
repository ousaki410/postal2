Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2315 Names Offset:64 Exports Count:2389 Exports Offset:664868 Imports Count:1087 Imports Offset:655174
GUID:585E84824AB52EE3B5F9CDA531726037
Generations Count:1
Performing command: 'obj decompile AWPawns.AWCowBossPawn.SquirtMilk'
function SquirtMilk()
{
	local name UseBone;

	// End:0x16E
	if(__NFUN_119__(BossMilkClass, none))
	{
		usecoords = GetBoneCoords(UseBone);
		milkproj = __NFUN_278__(BossMilkClass, self,, usecoords.Origin);
		// End:0x16E
		if(__NFUN_119__(milkproj, none))
		{
			__NFUN_264__(SquirtSound, 5,,,, GenPitch());
			// End:0xAD
			if(__NFUN_130__(__NFUN_119__(AWCowBossController(Controller), none), __NFUN_119__(AWCowBossController(Controller).Attacker, none)))
			{
				Dist = __NFUN_225__(__NFUN_216__(AWCowBossController(Controller).Attacker.Location, Location));				
			}
			else
			{
				Dist = __NFUN_174__(400.0000000, __NFUN_171__(__NFUN_195__(), float(400)));
			}
			milkproj.speed = __NFUN_174__(__NFUN_171__(__NFUN_195__(), __NFUN_175__(SquirtSpeedMax, SquirtSpeedMin)), SquirtSpeedMin);
			usetime = __NFUN_172__(Dist, milkproj.speed);
			zvel = __NFUN_171__(__NFUN_171__(-0.5000000, milkproj.Acceleration.Z), usetime);
			usev = __NFUN_213__(milkproj.speed, Vector(Rotation));
			usev.Z = zvel;
			milkproj.PrepVelocity(usev);
		}
	}
	return;
}
