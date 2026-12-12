Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1788 Names Offset:64 Exports Count:2564 Exports Offset:639624 Imports Count:510 Imports Offset:635175
GUID:EFA8C23B42DDEB610035EDBA2136ED6E
Generations Count:1
Performing command: 'obj decompile FX.PipeSmokeFPS.SetDirection'
function SetDirection()
{
	local @NULL addspeed;

	usedir = Vector(Rotation);
	Emitters[0].StartLocationOffset = __NFUN_213__(20.0000000, usedir);
	__NFUN_184__(Emitters[0].StartLocationOffset.Z, pheight);
	usevel = __NFUN_213__(20.0000000, usedir);
	Emitters[0].StartVelocityRange.X.Max = __NFUN_174__(__NFUN_174__(usevel.X, 3.0000000), addspeed.X);
	Emitters[0].StartVelocityRange.X.Min = __NFUN_174__(__NFUN_175__(usevel.X, 3.0000000), addspeed.X);
	Emitters[0].StartVelocityRange.Y.Max = __NFUN_174__(__NFUN_174__(usevel.Y, 3.0000000), addspeed.Y);
	Emitters[0].StartVelocityRange.Y.Min = __NFUN_174__(__NFUN_175__(usevel.Y, 3.0000000), addspeed.Y);
	Emitters[0].StartVelocityRange.Z.Max = __NFUN_174__(__NFUN_174__(usevel.Z, 3.0000000), addspeed.Z);
	Emitters[0].StartVelocityRange.Z.Min = __NFUN_174__(__NFUN_175__(usevel.Z, 3.0000000), addspeed.Z);
	return;
}
