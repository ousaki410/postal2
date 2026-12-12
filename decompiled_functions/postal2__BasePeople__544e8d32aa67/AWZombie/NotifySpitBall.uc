Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:3174 Names Offset:64 Exports Count:2569 Exports Offset:1768904 Imports Count:1455 Imports Offset:1755994
GUID:2756CA8B40DF69423A4ACA9564A682B6
Generations Count:1
Performing command: 'obj decompile BasePeople.AWZombie.NotifySpitBall'
function NotifySpitBall()
{
	local @NULL Loc;

	// End:0x1CA
	if(__NFUN_130__(__NFUN_129__(bDeleteMe), __NFUN_151__(Health, 0)))
	{
		// End:0x1B5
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
			vproj = __NFUN_278__(vomitclass, self,, Loc);
			// End:0x1B5
			if(__NFUN_119__(vproj, none))
			{
				// End:0xF4
				if(__NFUN_130__(__NFUN_119__(LambController(Controller), none), __NFUN_119__(LambController(Controller).Attacker, none)))
				{
					Dist = __NFUN_225__(__NFUN_216__(LambController(Controller).Attacker.Location, Location));					
				}
				else
				{
					Dist = __NFUN_174__(400.0000000, __NFUN_171__(__NFUN_195__(), float(400)));
				}
				vproj.speed = __NFUN_174__(__NFUN_171__(__NFUN_195__(), __NFUN_175__(SpitSpeedMax, SpitSpeedMin)), SpitSpeedMin);
				usetime = __NFUN_172__(Dist, vproj.speed);
				zvel = __NFUN_171__(__NFUN_171__(-0.5000000, vproj.Acceleration.Z), usetime);
				usev = __NFUN_213__(vproj.speed, Vector(Rotation));
				usev.Z = zvel;
				vproj.PrepVelocity(usev);
			}
		}
		Say(myDialog.lSpitting, true);
	}
	return;
}
