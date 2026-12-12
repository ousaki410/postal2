Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:1368 Names Offset:64 Exports Count:902 Exports Offset:265383 Imports Count:682 Imports Offset:259328
GUID:5D239C30454734A0B97F0CB0DFF18C97
Generations Count:1
Performing command: 'obj decompile AWPStuff.PitchforkWeapon.AttachFPPart'
simulated function AttachFPPart()
{
	local @NULL PC;

	P = Pawn(Owner);
	PC = PlayerController(P.Controller);
	// End:0x95
	if(__NFUN_130__(__NFUN_130__(__NFUN_130__(__NFUN_119__(FPAttachmentClass, none), P.IsLocallyControlled()), __NFUN_119__(PC, none)), __NFUN_129__(PC.bBehindView)))
	{
		// End:0x85
		if(__NFUN_114__(FPAttachment, none))
		{
			FPAttachment = __NFUN_278__(FPAttachmentClass, self);
		}
		AttachToBone(FPAttachment, FPAttachmentBone);
	}
	// End:0xD0
	if(__NFUN_130__(__NFUN_119__(FPAttachment, none), __NFUN_254__(FPAttachment.AttachmentBone, 'None')))
	{
		FPAttachment.Skins[0] = InvisSkinTex;
	}
	return;
}
