Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Weapon.TweenDown'
simulated function TweenDown()
{
	local name Anim;

	// End:0x44
	if(__NFUN_130__(__NFUN_282__(), AnimIsInGroup(0, 'Select')))
	{
		GetAnimParams(0, Anim, frame, Rate);
		__NFUN_294__(Anim, __NFUN_171__(frame, 0.4000000));		
	}
	else
	{
		__NFUN_259__('Down', 1.0000000, 0.0500000);
	}
	return;
}
