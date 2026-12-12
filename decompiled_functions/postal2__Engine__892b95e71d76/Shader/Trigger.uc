Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Shader.Trigger'
function Trigger()
{
	local @NULL Other;

	// End:0x24
	if(__NFUN_119__(Diffuse, none))
	{
		Diffuse.Trigger(Other, EventInstigator);
	}
	// End:0x48
	if(__NFUN_119__(Opacity, none))
	{
		Opacity.Trigger(Other, EventInstigator);
	}
	// End:0x6C
	if(__NFUN_119__(Specular, none))
	{
		Specular.Trigger(Other, EventInstigator);
	}
	// End:0x90
	if(__NFUN_119__(SpecularityMask, none))
	{
		SpecularityMask.Trigger(Other, EventInstigator);
	}
	// End:0xB4
	if(__NFUN_119__(SelfIllumination, none))
	{
		SelfIllumination.Trigger(Other, EventInstigator);
	}
	// End:0xD8
	if(__NFUN_119__(SelfIlluminationMask, none))
	{
		SelfIlluminationMask.Trigger(Other, EventInstigator);
	}
	// End:0xFC
	if(__NFUN_119__(FallbackMaterial, none))
	{
		FallbackMaterial.Trigger(Other, EventInstigator);
	}
	return;
}
