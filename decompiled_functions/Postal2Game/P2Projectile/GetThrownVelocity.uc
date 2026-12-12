Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2Projectile.GetThrownVelocity'
simulated function GetThrownVelocity()
{
	local @NULL P;

	V = Vector(R);
	// End:0x33
	if(__NFUN_119__(P, none))
	{
		veldot = __NFUN_219__(P.Velocity, V);
	}
	// End:0x4B
	if(__NFUN_176__(veldot, float(0)))
	{
		veldot = 0.0000000;
	}
	__NFUN_221__(V, __NFUN_174__(__NFUN_171__(veldot, ThrowMod), speed));
	__NFUN_184__(V.Z, TossZ);
	return V;
	return;
}
