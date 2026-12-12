Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.PlayerController.ClientVoiceMessage'
function ClientVoiceMessage()
{
	local @NULL Sender;

	// End:0x39
	if(__NFUN_132__(__NFUN_132__(__NFUN_114__(Sender, none), __NFUN_114__(Sender.VoiceType, none)), __NFUN_114__(Player.Console, none)))
	{
		return;
	}
	V = __NFUN_278__(Sender.VoiceType, self);
	// End:0x7F
	if(__NFUN_119__(V, none))
	{
		V.ClientInitialize(Sender, Recipient, messagetype, MessageID);
	}
	return;
}
