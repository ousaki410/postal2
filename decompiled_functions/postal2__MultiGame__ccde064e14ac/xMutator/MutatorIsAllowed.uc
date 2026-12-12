Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1334 Names Offset:64 Exports Count:1313 Exports Offset:230623 Imports Count:422 Imports Offset:226841
GUID:01D2E5AD449C698CC8F428BCC8627B0E
Generations Count:1
Performing command: 'obj decompile MultiGame.xMutator.MutatorIsAllowed'
function MutatorIsAllowed()
{
	local bool ReturnValue;

	return __NFUN_132__(__NFUN_129__(Level.IsDemoBuild()), __NFUN_114__(Class, Class'MultiGame.xMutator'));
	return;
}
