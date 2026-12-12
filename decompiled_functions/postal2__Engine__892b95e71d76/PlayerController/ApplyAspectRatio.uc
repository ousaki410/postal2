Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.ApplyAspectRatio'
function ApplyAspectRatio()
{
	local float FOV;

	Res = GetResolution();
	AspectRatio = __NFUN_172__(Res.X, Res.Y);
	FOVInRadians = __NFUN_171__(__NFUN_172__(3.1415927, float(180)), FOV);
	temp = __NFUN_190__(__NFUN_171__(__NFUN_171__(AspectRatio, 0.7500000), __NFUN_189__(__NFUN_172__(FOVInRadians, float(2)))));
	temp = __NFUN_171__(temp, float(2));
	temp = __NFUN_171__(__NFUN_172__(180.0000000, 3.1415927), temp);
	return temp;
	return;
}
