Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.Mutator.ReplaceWith'
function ReplaceWith()
{
	local @NULL Other;

	// End:0x0E
	if(__NFUN_122__(aClassName, ""))
	{
		return true;
	}
	// End:0x46
	if(__NFUN_130__(Other.__NFUN_303__('Inventory'), __NFUN_217__(Other.Location, vect(0.0000000, 0.0000000, 0.0000000))))
	{
		return false;
	}
	aClass = Class<Actor>(DynamicLoadObject(aClassName, Class'Core.Class'));
	// End:0xB2
	if(__NFUN_119__(aClass, none))
	{
		A = __NFUN_278__(aClass, Other.Owner, Other.Tag, Other.Location, Other.Rotation);
	}
	// End:0xF9
	if(__NFUN_119__(A, none))
	{
		A.Event = Other.Event;
		A.Tag = Other.Tag;
		return true;
	}
	return false;
	return;
}
