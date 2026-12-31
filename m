Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798683407;
	b=kYW70ytiKYYvhANvnjF8RP8NgivT81ZaKeJ1S3Q3U4qo1jzGl5e+WS7b+UDaTCzYMLn1
	 Lygus9cK/kMnJ6zW5urO3LUEUZQJv7gRuoc5BRT7fhAipHhH8ovVCC1Eu49H6RJmyJVGd
	 5QA0gIXf7NrRtLWAouLS6i3715ovByZ5WzsSJo3kSewakqAZ2LvcIo+xe3CWnxSmPLYVT
	 piywwNi2Cnpil/CnbdsIH0dzxtDjt5lNKS1gQnPYKN0QdMzR/DJdHPgdJd2LGpbLoMl5N
	 az2U6QCUcXeW1DFhFzv7gMIYLGKXuKm+KOPc9tLkzCOPbZ2i0zQbhjDjEx0PwxpDfug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798683407;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=OabInL6kv+gZNROJqy8A+krJQ3S/5fN1XsMDFJGPMgA=;
	b=T3KSXZYGGevARq1Dn2/tVPeyvHbB8tejGgfqAS1h/bVF43LBSTVYkjMy8pU5AiLgsMn9
	 pQzq6Jvnu03l8I2cEdXOHcalLRtz7R+9UvClivkSGFK6rxzm/j69wH4OWorOilvCXmk9e
	 XGr6m6H7/XDKUq0weT/4ZTE2sDQbfF8Oxo2sbHPBRaWBg4W44lFgGjjf/d2BTz1mZe7LI
	 4DcZQqW9gRllykNkbp98nUAyFnIlYbW0WcOz2QELbUnsXNqHSh8lgxCx9Yoi5gQgEfpkJ
	 uTInTkso7IiFNVLsRZyQ0n4whUvjt0WgApUr+hBrb4ZqpyWeR3h+9ATkUhSHdbQRKIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mqMxdzpA;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4238A606A684
	for <oe-kbuild@lists.linux.dev>; Thu, 31 Dec 2026 02:16:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4238A606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mqMxdzpA
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798683408; x=1830219408;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=OabInL6kv+gZNROJqy8A+krJQ3S/5fN1XsMDFJGPMgA=;
  b=mqMxdzpAaD9L+HY1ALSzL+wfsbZ+9iWZaAFCtEEbr85v53VlZKItslRJ
   4S7ccJctl93co9Y2qcLB+cgN2V0P6LbxyRdUUqRwidwj8+tCHmdk5YzA/
   0Xgz3Qy9DGmHfC1LG0GvycyE+WkpW+rkVJ+oYgLwUhVlXOde20ipbCKK2
   CLNjunVssNLqSpyZWd0NzwNqdCnboXhDoOVindDQRVnIdX4+HCSR4r4Le
   Z3RuY+TmWj08FxnHRWmPp57v1pI02qIv1XQQOVaKis/r+I4iVvrcFpRU/
   hdTh4KJ7xDZnk/Eu6+d7YbPKg05glQWkkpS+L6bz2IJ0oegJYKr+SWNhk
   Q==;
X-CSE-ConnectionGUID: VI30EH6JQSuZKQzDcXdD7g==
X-CSE-MsgGUID: SqGIVUh/R5K8dEWEkb2Elw==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7475857"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7475857"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 18:16:47 -0800
X-CSE-ConnectionGUID: AZIakMmDS7i2tGsnqm1JAA==
X-CSE-MsgGUID: SSSN9p1AQFGVldURk+e6Og==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20865746"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 30 Dec 2026 18:16:45 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj5id-000000000DN-1MzJ;
	Thu, 31 Dec 2026 02:16:43 +0000
Date: Thu, 31 Dec 2026 03:16:28 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: clang: error: clang frontend command failed due to signal
 (use -v to see invocation)
Message-ID: <20261231031546.tE877hKe-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Transfer-Encoding: quoted-printable

::::::=20
:::::: Manual check reason: "clang compiler bug"
:::::: Manual check reason: "too many reports for this commit"
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: llvm@lists.linux.dev
BCC: lkp@intel.com

CC: linux-kernel@vger.kernel.org
TO: "Guan-Chun Wu" <409411716@gms.tku.edu.tw>
CC: "Theodore Ts'o" <tytso@mit.edu>

Hi Guan-Chun,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   f69035c81d74357401522b7e4275fa6d7f482a85
commit: 3ca1d19c1971ac4f25478eafb741e726bf2d5954 ext4: improve str2hashbuf =
by processing 4-byte chunks and removing function pointers
date:   7 months ago
:::::: branch date: 25 hours ago
:::::: commit date: 7 months ago
config: hexagon-randconfig-2003-20261231 (https://download.01.org/0day-ci/a=
rchive/20261231/20261231031546.tE877hKe-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 98b=
2966e5ed3f91141d9dae4ebde87cb32d12a89)
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261231/20261231031546.tE877hKe-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 3ca1d19c1971 ("ext4: improve str2hashbuf by processing 4-byte chun=
ks and removing function pointers")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261231031546.tE877hKe-lkp@intel.com/

All errors (new ones prefixed by >>):

   PLEASE submit a bug report to https://github.com/llvm/llvm-project/issue=
s/ and include the crash backtrace and dumped files.
   Stack dump:
   0.	Program arguments: clang -Wp,-MMD,fs/ext4/.hash.o.d -nostdinc -Iarch/=
hexagon/include -I./arch/hexagon/include/generated -Iinclude -I./include -I=
arch/hexagon/include/uapi -I./arch/hexagon/include/generated/uapi -Iinclude=
/uapi -I./include/generated/uapi -include include/linux/compiler-version.h =
-include include/linux/kconfig.h -include include/linux/compiler_types.h -D=
__KERNEL__ --target=3Dhexagon-linux-musl -fintegrated-as -Werror=3Dunknown-=
warning-option -Werror=3Dignored-optimization-argument -Werror=3Doption-ign=
ored -Werror=3Dunused-command-line-argument -fmacro-prefix-map=3D=3D -Wunde=
f -DKBUILD_EXTRA_WARN1 -fshort-wchar -funsigned-char -fno-common -fno-PIE -=
fno-strict-aliasing -std=3Dgnu11 -fms-anonymous-structs -Wno-gnu -Wno-micro=
soft-anon-tag -G0 -fno-short-enums -mlong-calls -ffixed-r19 -DTHREADINFO_RE=
G=3Dr19 -D__linux__ -fno-delete-null-pointer-checks -O2 -fno-stack-protecto=
r -fno-omit-frame-pointer -fno-optimize-sibling-calls -ftrivial-auto-var-in=
it=3Dzero -fexperimental-late-parse-attributes -fno-stack-clash-protection =
-fdiagnostics-show-inlining-chain -fstrict-flex-arrays=3D3 -fno-strict-over=
flow -fno-stack-check -fno-builtin-wcslen -Wall -Wextra -Wundef -Werror=3Di=
mplicit-function-declaration -Werror=3Dimplicit-int -Werror=3Dreturn-type -=
Werror=3Dstrict-prototypes -Wno-format-security -Wno-trigraphs -Wno-frame-a=
ddress -Wno-address-of-packed-member -Wmissing-declarations -Wmissing-proto=
types -Wno-format-overflow-non-kprintf -Wno-format-truncation-non-kprintf -=
Wno-default-const-init-unsafe -Wno-type-limits -Wno-pointer-sign -Wcast-fun=
ction-type -Wno-unterminated-string-initialization -Wimplicit-fallthrough -=
Werror=3Ddate-time -Werror=3Dincompatible-pointer-types -Wenum-conversion -=
Wunused -Wmissing-format-attribute -Wmissing-include-dirs -Wunused-const-va=
riable -Wno-missing-field-initializers -Wno-shift-negative-value -Wno-enum-=
enum-conversion -Wno-sign-compare -Wno-unused-parameter -DRANDSTRUCT -frand=
omize-layout-seed-file=3D./scripts/basic/randstruct.seed -fno-crash-diagnos=
tics -Wno-error=3Dreturn-type -Wreturn-type -funsigned-char -Wundef -falign=
-functions=3D64 -Ifs/ext4 -Ifs/ext4 -DKBUILD_MODFILE=3D\"fs/ext4/ext4\" -DK=
BUILD_BASENAME=3D\"hash\" -DKBUILD_MODNAME=3D\"ext4\" -D__KBUILD_MODNAME=3De=
xt4 -c -o fs/ext4/hash.o fs/ext4/hash.c
   1.	<eof> parser at end of file
   2.	Code generation
   3.	Running pass 'Function Pass Manager' on module 'fs/ext4/hash.c'.
   4.	Running pass 'Modulo Software Pipelining' on function '@ext4fs_dirhas=
h'
    #0 0x000055b70b2aafca llvm::sys::PrintStackTrace(llvm::raw_ostream&, in=
t) (clang-24+0x43f7fca)
    #1 0x000055b70b2a8ba4 llvm::sys::CleanupOnSignal(unsigned long) (clang-=
24+0x43f5ba4)
    #2 0x000055b70b1ea560 CrashRecoverySignalHandler(int) CrashRecoveryCont=
ext.cpp:0:0
    #3 0x00007f28ac2d0d70 (/lib/x86_64-linux-gnu/libc.so.6+0x3fd70)
    #4 0x000055b70a9a6de7 llvm::ModuloScheduleExpander::generateProlog(unsi=
gned int, llvm::MachineBasicBlock*, llvm::DenseMap<llvm::Register, llvm::Re=
gister, llvm::DenseMapInfo<llvm::Register, void>, llvm::detail::DenseMapPai=
r<llvm::Register, llvm::Register>>*, llvm::SmallVectorImpl<llvm::MachineBas=
icBlock*>&) (clang-24+0x3af3de7)
    #5 0x000055b70a9a73b9 llvm::ModuloScheduleExpander::generatePipelinedLo=
op() (clang-24+0x3af43b9)
    #6 0x000055b70a95099d llvm::SwingSchedulerDAG::schedule() (clang-24+0x3=
a9d99d)
    #7 0x000055b70a9518db (anonymous namespace)::MachinePipelinerImpl::swin=
gModuloScheduler(llvm::MachineLoop&) MachinePipeliner.cpp:0:0
    #8 0x000055b70a9529dc (anonymous namespace)::MachinePipelinerImpl::sche=
duleLoop(llvm::MachineLoop&) MachinePipeliner.cpp:0:0
    #9 0x000055b70a951b01 (anonymous namespace)::MachinePipelinerImpl::sche=
duleLoop(llvm::MachineLoop&) MachinePipeliner.cpp:0:0
   #10 0x000055b70a952daf runMachinePipeliner(llvm::MachineFunction&, llvm:=
:function_ref<llvm::MachineLoopInfo const& ()>, llvm::function_ref<llvm::Li=
veIntervals& ()>, llvm::function_ref<llvm::AAResults& ()>, llvm::function_r=
ef<llvm::MachineOptimizationRemarkEmitter& ()>, llvm::function_ref<llvm::Re=
gisterClassInfo& ()>, llvm::function_ref<llvm::MachineDominatorTree* ()>) M=
achinePipeliner.cpp:0:0
   #11 0x000055b70a952f2a llvm::MachinePipelinerLegacy::runOnMachineFunctio=
n(llvm::MachineFunction&) (clang-24+0x3a9ff2a)
   #12 0x000055b70a5f8dd4 llvm::MachineFunctionPass::runOnFunction(llvm::Fu=
nction&) (clang-24+0x3745dd4)
   #13 0x000055b70ab7efa9 llvm::FPPassManager::runOnFunction(llvm::Function=
&) (clang-24+0x3ccbfa9)
   #14 0x000055b70ab7f3fc llvm::FPPassManager::runOnModule(llvm::Module&) (=
clang-24+0x3ccc3fc)
   #15 0x000055b70ab7ff8e (anonymous namespace)::MPPassManager::runOnModule=
(llvm::Module&) LegacyPassManager.cpp:0:0
   #16 0x000055b70ab808bc llvm::legacy::PassManagerImpl::run(llvm::Module&)=
 (clang-24+0x3ccd8bc)
   #17 0x000055b70cabf519 runCodeGenPipelineLegacy(llvm::TargetMachine&, ll=
vm::Module&, llvm::raw_pwrite_stream&, llvm::raw_pwrite_stream*, llvm::Code=
GenFileType, bool, llvm::ModuleSummaryIndex const*, bool) RunCodeGen.cpp:0:0
   #18 0x000055b70cabf609 llvm::runCodeGenPipeline(llvm::TargetMachine&, ll=
vm::Module&, llvm::raw_pwrite_stream&, llvm::raw_pwrite_stream*, llvm::Code=
GenFileType, bool, bool, llvm::ModuleSummaryIndex const*, llvm::IntrusiveRe=
fCntPtr<llvm::vfs::FileSystem>) (clang-24+0x5c0c609)
   #19 0x000055b70b679fde (anonymous namespace)::EmitAssemblyHelper::emitAs=
sembly(clang::BackendAction, std::unique_ptr<llvm::raw_pwrite_stream, std::=
default_delete<llvm::raw_pwrite_stream>>, clang::BackendConsumer*) BackendU=
til.cpp:0:0
   #20 0x000055b70b67a4d4 clang::emitBackendOutput(clang::CompilerInstance&=
, clang::CodeGenOptions&, llvm::Module*, clang::BackendAction, llvm::Intrus=
iveRefCntPtr<llvm::vfs::FileSystem>, std::unique_ptr<llvm::raw_pwrite_strea=
m, std::default_delete<llvm::raw_pwrite_stream>>, clang::BackendConsumer*) =
(clang-24+0x47c74d4)
   #21 0x000055b70bca0329 clang::BackendConsumer::HandleTranslationUnit(cla=
ng::ASTContext&) (clang-24+0x4ded329)
   #22 0x000055b70d6ca81c clang::ParseAST(clang::Sema&, bool, bool) (clang-=
24+0x681781c)
   #23 0x000055b70bfbd61e clang::FrontendAction::Execute() (clang-24+0x510a=
61e)
   #24 0x000055b70bf4d19e clang::CompilerInstance::ExecuteAction(clang::Fro=
ntendAction&) (clang-24+0x509a19e)
   #25 0x000055b70c07ddc8 clang::ExecuteCompilerInvocation(clang::CompilerI=
nstance*) (clang-24+0x51cadc8)
   #26 0x000055b707eb06c0 cc1_main(llvm::ArrayRef<char const*>, char const*=
, void*) (clang-24+0xffd6c0)
   #27 0x000055b707ea9ec3 ExecuteCC1Tool(llvm::SmallVectorImpl<char const*>=
&, llvm::ToolContext const&, llvm::IntrusiveRefCntPtr<llvm::vfs::FileSystem=
>) driver.cpp:0:0
   #28 0x000055b707ea9f07 int llvm::function_ref<int (llvm::SmallVectorImpl=
<char const*>&)>::callback_fn<clang_main(int, char**, llvm::ToolContext con=
st&)::'lambda'(llvm::SmallVectorImpl<char const*>&)>(long, llvm::SmallVecto=
rImpl<char const*>&) driver.cpp:0:0
   #29 0x000055b70bd1fcb9 void llvm::function_ref<void ()>::callback_fn<cla=
ng::driver::CC1Command::Execute(llvm::ArrayRef<std::optional<llvm::StringRe=
f>>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocato=
r<char>>*, bool*) const::'lambda'()>(long) Job.cpp:0:0
   #30 0x000055b70b1ea893 llvm::CrashRecoveryContext::RunSafely(llvm::funct=
ion_ref<void ()>) (clang-24+0x4337893)
   #31 0x000055b70bd2118c clang::driver::CC1Command::Execute(llvm::ArrayRef=
<std::optional<llvm::StringRef>>, std::__cxx11::basic_string<char, std::cha=
r_traits<char>, std::allocator<char>>*, bool*) const (.part.0) Job.cpp:0:0
   #32 0x000055b70bcddf29 clang::driver::Compilation::ExecuteCommand(clang:=
:driver::Command const&, clang::driver::Command const*&, bool) const (clang=
-24+0x4e2af29)
   #33 0x000055b70bce0856 clang::driver::Compilation::ExecuteJobs(clang::dr=
iver::JobList const&, llvm::SmallVectorImpl<std::pair<int, clang::driver::C=
ommand const*>>&, bool) const (clang-24+0x4e2d856)
   #34 0x000055b70bcf283c clang::driver::Driver::ExecuteCompilation(clang::=
driver::Compilation&, llvm::SmallVectorImpl<std::pair<int, clang::driver::C=
ommand const*>>&) (clang-24+0x4e3f83c)
   #35 0x000055b707eacd4d clang_main(int, char**, llvm::ToolContext const&)=
 (clang-24+0xff9d4d)
   #36 0x000055b707e6a6bb main (clang-24+0xfb76bb)
   #37 0x00007f28ac2baca8 (/lib/x86_64-linux-gnu/libc.so.6+0x29ca8)
   #38 0x00007f28ac2bad65 __libc_start_main (/lib/x86_64-linux-gnu/libc.so.=
6+0x29d65)
   #39 0x000055b707ea9921 _start (clang-24+0xff6921)
>> clang: error: clang frontend command failed due to signal (use -v to see=
 invocation)
   /bin/bash: line 1: 232277 Segmentation fault      clang -Wp,-MMD,fs/ext4=
/.hash.o.d -nostdinc -Iarch/hexagon/include -I./arch/hexagon/include/genera=
ted -Iinclude -I./include -Iarch/hexagon/include/uapi -I./arch/hexagon/incl=
ude/generated/uapi -Iinclude/uapi -I./include/generated/uapi -include inclu=
de/linux/compiler-version.h -include include/linux/kconfig.h -include inclu=
de/linux/compiler_types.h -D__KERNEL__ --target=3Dhexagon-linux-musl -finte=
grated-as -Werror=3Dunknown-warning-option -Werror=3Dignored-optimization-a=
rgument -Werror=3Doption-ignored -Werror=3Dunused-command-line-argument -fm=
acro-prefix-map=3D=3D -Wundef -DKBUILD_EXTRA_WARN1 -fshort-wchar -funsigned=
-char -fno-common -fno-PIE -fno-strict-aliasing -std=3Dgnu11 -fms-anonymous=
-structs -Wno-gnu -Wno-microsoft-anon-tag -G0 -fno-short-enums -mlong-calls=
 -ffixed-r19 -DTHREADINFO_REG=3Dr19 -D__linux__ -fno-delete-null-pointer-ch=
ecks -O2 -fno-stack-protector -fno-omit-frame-pointer -fno-optimize-sibling=
-calls -ftrivial-auto-var-init=3Dzero -fexperimental-late-parse-attributes =
-fno-stack-clash-protection -fdiagnostics-show-inlining-chain -fstrict-flex=
-arrays=3D3 -fno-strict-overflow -fno-stack-check -fno-builtin-wcslen -Wall=
 -Wextra -Wundef -Werror=3Dimplicit-function-declaration -Werror=3Dimplicit=
-int -Werror=3Dreturn-type -Werror=3Dstrict-prototypes -Wno-format-security=
 -Wno-trigraphs -Wno-frame-address -Wno-address-of-packed-member -Wmissing-=
declarations -Wmissing-prototypes -Wno-format-overflow-non-kprintf -Wno-for=
mat-truncation-non-kprintf -Wno-default-const-init-unsafe -Wno-type-limits =
-Wno-pointer-sign -Wcast-function-type -Wno-unterminated-string-initializat=
ion -Wimplicit-fallthrough -Werror=3Ddate-time -Werror=3Dincompatible-point=
er-types -Wenum-conversion -Wunused -Wmissing-format-attribute -Wmissing-in=
clude-dirs -Wunused-const-variable -Wno-missing-field-initializers -Wno-shi=
ft-negative-value -Wno-enum-enum-conversion -Wno-sign-compare -Wno-unused-p=
arameter -DRANDSTRUCT -frandomize-layout-seed-file=3D./scripts/basic/randst=
ruct.seed -fno-crash-diagnostics -Wno-error=3Dreturn-type -Wreturn-type -fu=
nsigned-char -Wundef -falign-functions=3D64 -Ifs/ext4 -Ifs/ext4 -DKBUILD_MO=
DFILE=3D'"fs/ext4/ext4"' -DKBUILD_BASENAME=3D'"hash"' -DKBUILD_MODNAME=3D'"=
ext4"' -D__KBUILD_MODNAME=3Dext4 -c -o fs/ext4/hash.o fs/ext4/hash.c

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
