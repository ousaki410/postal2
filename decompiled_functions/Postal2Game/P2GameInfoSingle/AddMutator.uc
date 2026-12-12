Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.P2GameInfoSingle.AddMutator'
function AddMutator()
{
	local string mutname;

	mutClass = Class<Mutator>(DynamicLoadObject(mutname, Class'Core.Class'));
	// End:0x28
	if(__NFUN_114__(mutClass, none))
	{
		return;
	}
	// End:0xA5
	if(__NFUN_114__(Class<P2GameMod>(mutClass), none))
	{
		__NFUN_232__(__NFUN_168__(mutname, " - Cannot use Mutator as parent class for single-player game mods. Please use P2GameMod instead."));
		return;
	}
	super(GameInfo).AddMutator(mutname, bUserAdded);
	return;
}
