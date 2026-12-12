Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5247 Names Offset:64 Exports Count:5344 Exports Offset:1493104 Imports Count:2134 Imports Offset:1474028
GUID:82C902B8469BFC16F0302194611E18AC
Generations Count:1
Performing command: 'obj decompile PLPawns.PLZombie.NotifySpitBall'
function NotifySpitBall()
{
	local @NULL Loc;

	// End:0x28B
	if(__NFUN_130__(__NFUN_129__(bDeleteMe), __NFUN_151__(Health, 0)))
	{
		// End:0x276
		if(__NFUN_119__(vomitclass, none))
		{
			// End:0x40
			if(bHasHead)
			{
				headloc = GetBoneCoords('MALE01 head');				
			}
			else
			{
				headloc = GetBoneCoords('MALE01 neck');
			}
			Loc = headloc.Origin;
			Loc = __NFUN_215__(__NFUN_213__(float(15), Vector(Rotation)), Loc);
			vproj = PLVomitProjectile(__NFUN_278__(vomitclass, self,, Loc));
			// End:0x276
			if(__NFUN_119__(vproj, none))
			{
				vproj.speed = __NFUN_174__(__NFUN_171__(__NFUN_195__(), __NFUN_175__(SpitSpeedMax, SpitSpeedMin)), SpitSpeedMin);
				// End:0xEF
				if(__NFUN_119__(LambController(Controller), none))
				{
					Attacker = LambController(Controller).Attacker;
				}
				// End:0x1CA
				if(__NFUN_130__(__NFUN_130__(__NFUN_119__(Attacker, none), __NFUN_548__(Location, Attacker.Location)), Controller.__NFUN_533__(Attacker)))
				{
					TargetPos = Attacker.Location;
					TargetVel = Attacker.Velocity;
					Dist = __NFUN_225__(__NFUN_216__(TargetPos, Location));
					userot = GetProjectileTrajectory(Location, TargetPos, vproj.speed, TargetVel, 0, vproj.Acceleration.Z, bVomitLeadsTarget);
					usev = __NFUN_213__(vproj.speed, Vector(userot));					
				}
				else
				{
					Dist = __NFUN_174__(400.0000000, __NFUN_171__(__NFUN_195__(), float(400)));
					userot = Rotation;
					usetime = __NFUN_172__(Dist, vproj.speed);
					zvel = __NFUN_171__(__NFUN_171__(-0.5000000, vproj.Acceleration.Z), usetime);
					usev = __NFUN_213__(vproj.speed, Vector(userot));
					__NFUN_184__(usev.Z, zvel);
				}
				vproj.SetupThrown(usev, VomitDamage);
			}
		}
		Say(myDialog.lSpitting, true);
	}
	return;
}
