Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameMod.ReplaceActorWith'
final function ReplaceActorWith()
{
	local @NULL Other;

	// End:0x0E
	if(__NFUN_122__(aClassName, ""))
	{
		return none;
	}
	// End:0x46
	if(__NFUN_130__(Other.__NFUN_303__('Inventory'), __NFUN_217__(Other.Location, vect(0.0000000, 0.0000000, 0.0000000))))
	{
		return none;
	}
	aClass = Class<Actor>(DynamicLoadObject(aClassName, Class'Core.Class'));
	// End:0xB2
	if(__NFUN_119__(aClass, none))
	{
		A = __NFUN_278__(aClass, Other.Owner, Other.Tag, Other.Location, Other.Rotation);
	}
	// End:0xFD
	if(__NFUN_119__(A, none))
	{
		A.Event = Other.Event;
		A.Tag = Other.Tag;
		return A;
	}
	return none;
	return;
}
