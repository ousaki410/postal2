Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:8732 Names Offset:64 Exports Count:15602 Exports Offset:3654715 Imports Count:1721 Imports Offset:3637550
GUID:D69125FC461714B9E9AA58A1DD61063A
Generations Count:1
Performing command: 'obj decompile Postal2Game.ErrandBase.CheckForValidErrandGoals'
function CheckForValidErrandGoals()
{
	local bool ReturnValue;

	// End:0x44
	if(__NFUN_154__(Goals.Length, 0))
	{
		__NFUN_232__(__NFUN_112__("ERROR: goal list must have at least one goal ", string(self)));
		return false;
	}
	return true;
	return;
}
