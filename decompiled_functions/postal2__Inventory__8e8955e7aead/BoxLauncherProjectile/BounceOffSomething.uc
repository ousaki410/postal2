Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:2797 Names Offset:64 Exports Count:3809 Exports Offset:1059983 Imports Count:1273 Imports Offset:1048817
GUID:4D57CC8F4686380CF8634AAD1641EB36
Generations Count:1
Performing command: 'obj decompile Inventory.BoxLauncherProjectile.BounceOffSomething'
function BounceOffSomething()
{
	local @NULL HitNormal;

	Velocity = __NFUN_215__(__NFUN_216__(Velocity, __NFUN_212__(__NFUN_213__(__NFUN_174__(__NFUN_195__(), float(2)), HitNormal), __NFUN_219__(Velocity, HitNormal))), __NFUN_213__(__NFUN_175__(__NFUN_195__(), 0.5000000), __NFUN_220__(Velocity, HitNormal)));
	__NFUN_299__(Rotator(Velocity));
	__NFUN_264__(BounceSound, 1,,, TransientSoundRadius, GetRandPitch());
	return;
}
