Package Version:118/2
Build:Unknown
Branch:UELib.Branch.DefaultEngineBranch
Package Flags:0x1:AllowDownload;
Names Count:5219 Names Offset:64 Exports Count:8112 Exports Offset:4965162 Imports Count:78 Imports Offset:4964468
GUID:DC7B79FD4600CD6EC62CA292007CE9F4
Generations Count:1
Performing command: 'obj decompile Engine.TestInfo.Tick'
function Tick()
{
	local float DeltaTime;

	__NFUN_231__(__NFUN_112__("time=", string(Level.TimeSeconds)));
	TestOptionalOut();
	TestNullContext(self);
	TestNullContext(none);
	TestSwitch();
	v1 = vect(1.0000000, 2.0000000, 3.0000000);
	v2 = vect(2.0000000, 4.0000000, 6.0000000);
	assert(__NFUN_218__(v1, v2));
	assert(__NFUN_129__(__NFUN_217__(v1, v2)));
	assert(__NFUN_217__(v1, vect(1.0000000, 2.0000000, 3.0000000)));
	assert(__NFUN_217__(v2, vect(2.0000000, 4.0000000, 6.0000000)));
	assert(__NFUN_218__(vect(1.0000000, 2.0000000, 5.0000000), v1));
	assert(__NFUN_217__(__NFUN_212__(v1, float(2)), v2));
	assert(__NFUN_217__(v1, __NFUN_214__(v2, float(2))));
	assert(__NFUN_180__(3.1400001, 3.1400001));
	assert(__NFUN_181__(3.1400001, float(2)));
	assert(__NFUN_122__("Tim", "Tim"));
	assert(__NFUN_123__("Tim", "Bob"));
	assert(__NFUN_217__(vect(1.0000000, 2.0000000, 3.0000000), vect(1.0000000, 2.0000000, 3.0000000)));
	assert(__NFUN_122__(GetPropertyText("sxx"), "Tim"));
	assert(__NFUN_123__(GetPropertyText("ppp"), "123"));
	assert(__NFUN_122__(GetPropertyText("bogus"), ""));
	xnum = 345;
	assert(__NFUN_122__(GetPropertyText("xnum"), "345"));
	SetPropertyText("xnum", "999");
	assert(__NFUN_154__(xnum, 999));
	assert(__NFUN_155__(xnum, 666));
	assert(__NFUN_242__(bTrue1, true));
	assert(__NFUN_242__(bFalse1, false));
	assert(__NFUN_242__(bTrue2, true));
	assert(__NFUN_242__(bFalse2, false));
	assert(__NFUN_242__(default.bTrue1, true));
	assert(__NFUN_242__(default.bFalse1, false));
	assert(__NFUN_242__(default.bTrue2, true));
	assert(__NFUN_242__(default.bFalse2, false));
	assert(__NFUN_242__(Class'Engine.TestInfo'.default.bTrue1, true));
	assert(__NFUN_242__(Class'Engine.TestInfo'.default.bFalse1, false));
	assert(__NFUN_242__(Class'Engine.TestInfo'.default.bTrue2, true));
	assert(__NFUN_242__(Class'Engine.TestInfo'.default.bFalse2, false));
	TC = Class;
	assert(__NFUN_242__(TC.default.bTrue1, true));
	assert(__NFUN_242__(TC.default.bFalse1, false));
	assert(__NFUN_242__(TC.default.bTrue2, true));
	assert(__NFUN_242__(TC.default.bFalse2, false));
	C = Class;
	assert(__NFUN_242__(Class<TestInfo>(C).default.bTrue1, true));
	assert(__NFUN_242__(Class<TestInfo>(C).default.bFalse1, false));
	assert(__NFUN_242__(Class<TestInfo>(C).default.bTrue2, true));
	assert(__NFUN_242__(Class<TestInfo>(C).default.bFalse2, false));
	assert(__NFUN_154__(default.xnum, 777));
	TestStatic(123);
	TC.static.TestStatic(123);
	Class<TestInfo>(C).static.TestStatic(123);
	bBool2 = RecurseTest();
	assert(__NFUN_242__(bBool2, false));
	TestStructBools();
	TestQ();
	__NFUN_231__("All tests passed");
	return;
}
