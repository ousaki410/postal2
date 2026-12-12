Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.GameInfo.GetDefaultPlayerClass'
function GetDefaultPlayerClass()
{
	local @NULL C;

	PC = PlayerController(C);
	// End:0x70
	if(__NFUN_130__(__NFUN_119__(PC, none), __NFUN_129__(bIsSingleplayer)))
	{
		PawnClassName = PC.GetDefaultURL("Class");
		PawnClass = Class<Pawn>(DynamicLoadObject(PawnClassName, Class'Core.Class'));
		// End:0x70
		if(__NFUN_119__(PawnClass, none))
		{
			return PawnClass;
		}
	}
	return Class<Pawn>(DynamicLoadObject(DefaultPlayerClassName, Class'Core.Class'));
	return;
}
