Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;0x4:ServerSideOnly;
Names Count:3769 Names Offset:64 Exports Count:5641 Exports Offset:1367140 Imports Count:953 Imports Offset:1358603
GUID:BF2D848840C2048D4C696786C6E5E1C8
Generations Count:1
Performing command: 'obj decompile Shell.CharacterWindow.Created'
function Created()
{
	local @NULL PC;

	PC = Root.ViewportOwner.Actor;
	// End:0x66
	if(__NFUN_114__(Character, none))
	{
		Character = PC.__NFUN_278__(Class<MpMenuPawn>(DynamicLoadObject("MultiStuff.MpMenuPawn", Class'Core.Class')), PC);
	}
	Character.__NFUN_260__('s_base1');
	NextAnimTime = __NFUN_174__(CurrentTime, AnimChangeInterval);
	return;
}
