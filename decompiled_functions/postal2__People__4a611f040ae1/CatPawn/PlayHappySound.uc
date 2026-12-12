Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1144 Names Offset:64 Exports Count:1301 Exports Offset:263546 Imports Count:594 Imports Offset:258245
GUID:F920C55D48D6FE3516F41C9FF715B4F8
Generations Count:1
Performing command: 'obj decompile People.CatPawn.PlayHappySound'
function PlayHappySound()
{
	local float randtype;

	randtype = __NFUN_195__();
	// End:0x2D
	if(__NFUN_176__(randtype, 0.3000000))
	{
		__NFUN_264__(Meow1, 5,,,, GenPitch());		
	}
	else
	{
		// End:0x52
		if(__NFUN_176__(randtype, 0.6000000))
		{
			__NFUN_264__(Meow2, 5,,,, GenPitch());			
		}
		else
		{
			__NFUN_264__(Meow3, 5,,,, GenPitch());
		}
	}
	return;
}
