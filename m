Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797185287;
	b=GgWe9GK3tJjLgyRx6Ui9t7d4egnxj4rY7Pi9xaAX9RvF5JJSlpTCvo7APel2kXkjF4H0
	 riOsghwl8KGP84Mtm+kLESKXTIUHntT51xVS/8XjXH/ez4sA+xBKjaVe9yt0TfneErVkR
	 0UaYpRWYi/kiM9Ykvu4BCDkWjWUepDcZMD0HxG1VubvwALmPkwOUhEqe8uJh8pgC3/nke
	 uKLJADKBZvEPHtIjRfzByzLAY4EHrm4IHuZLUOAAqEOpPF/dvykgnE61thU1brv8kL3d7
	 9c+qrWw241R0RnjK/kfzXbRfgq9+s5gdKuPcThUMctYhHucd1ecUlSlMNhg2nZKqLdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797185287;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Zvuig8f5rKasEdD24ms+ffgzfGlBELizCzzkUoennCQ=;
	b=hp7q2Cf0+N6WRrfV59EFLWE7dc9f2ptx3Z0WKq6EyKw7nlt0JGHgfpdYSkCIAkzZvIMT
	 3GnQHH3fAPCPACuYETNtam1iHhrZHifaGGoVCMQZtA/YMlMwi4UTreNqKQzXRYxB8JAeE
	 OheuNiDDzBwYaxyTnBIXqOD9Q6G1nfjRICZe8t94kqRTbXHZaKePiIg1/69X2GdN6CVRl
	 O6a7zQJwC4CMrdJtiN4lTdhwVTqQqmVRNbglkoZ8w8gbW0MCUThhRjnss/UMvuhM/NXes
	 HpHB+5YMBhKVatK2OPHl5rFXTj+4Ghcb/uFvZYSBRkf9sSRjF7nnyTT5bbQXGa87EHg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GyziRAx+;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 831B2606A31D
	for <oe-kbuild@lists.linux.dev>; Sun, 13 Dec 2026 18:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 831B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GyziRAx+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797185286; x=1828721286;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=Zvuig8f5rKasEdD24ms+ffgzfGlBELizCzzkUoennCQ=;
  b=GyziRAx+urYMK0TKXlBBVujXvBxijJuEaLkcH/ZyU1Uy5GE35ve3f0ts
   vtucebZp6GFNsbprMf/AUpdYH+bpSglRkIkcwHEOG+GyFYuYJ3yMFmCev
   n/DSp55aVMTXmDM6ForbioQmxcRFGOpIdQgMSqrUYlcNAspUFRRPcWAM1
   m6mIeeVnUc/0qbAfJLpWOZXfjjah9/7FsQIDFSri/eLUmnaYCrQU0yuRU
   Vofy3yPVa/n8Be3MJ/cQE4MXXUqX7oo+mbI0BZru6XT0fOEL6CtxFGEM4
   D8IHu/Su10yEsWxH7a15/tgC8EqCYIFXpWvN1Z1WQFAC2CUELWAIFnKoa
   Q==;
X-CSE-ConnectionGUID: i8dC+YqXTTmwPBwMmhW4WA==
X-CSE-MsgGUID: HV4rOBckQ+C7oFukwntR2A==
X-IronPort-AV: E=McAfee;i="6800,10657,11995"; a="6184235"
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="6184235"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 13 Dec 2026 10:08:05 -0800
X-CSE-ConnectionGUID: ujFEe9iXTsylVfY2EuoGUw==
X-CSE-MsgGUID: 5dXnPcuVQ+mvqEDqxJrmwQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,98,1794902400"; 
   d="scan'208";a="16565752"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa007.fm.intel.com with ESMTP; 13 Dec 2026 10:08:04 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcnzO-00000000FC1-1LKO;
	Sun, 13 Dec 2026 18:08:02 +0000
Date: Mon, 14 Dec 2026 02:07:46 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: clang: error: clang frontend command failed due to signal
 (use -v to see invocation)
Message-ID: <20261214014426.6GuBCdLp-lkp@intel.com>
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
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: llvm@lists.linux.dev
BCC: lkp@intel.com

CC: linux-kernel@vger.kernel.org
TO: "Guan-Chun Wu" <409411716@gms.tku.edu.tw>
CC: "Theodore Ts'o" <tytso@mit.edu>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   09a36f3815fa2b8b490d085bd52abe1817fe9b25
commit: 3ca1d19c1971ac4f25478eafb741e726bf2d5954 ext4: improve str2hashbuf =
by processing 4-byte chunks and removing function pointers
date:   6 months ago
:::::: branch date: 15 hours ago
:::::: commit date: 6 months ago
config: hexagon-allmodconfig (https://download.01.org/0day-ci/archive/20261=
214/20261214014426.6GuBCdLp-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 105=
8f33daddaa906d7b2bc7de985b161428b1190)
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261214/20261214014426.6GuBCdLp-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 3ca1d19c1971 ("ext4: improve str2hashbuf by processing 4-byte chun=
ks and removing function pointers")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261214014426.6GuBCdLp-lkp@intel.com/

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
it=3Dpattern -fexperimental-late-parse-attributes -fdiagnostics-show-inlini=
ng-chain -fstrict-flex-arrays=3D3 -fno-strict-overflow -fno-stack-check -fn=
o-builtin-wcslen -Wall -Wextra -Wundef -Werror=3Dimplicit-function-declarat=
ion -Werror=3Dimplicit-int -Werror=3Dreturn-type -Werror=3Dstrict-prototype=
s -Wno-format-security -Wno-trigraphs -Wno-frame-address -Wno-address-of-pa=
cked-member -Wmissing-declarations -Wmissing-prototypes -Wframe-larger-than=
=3D1280 -Wno-format-overflow-non-kprintf -Wno-format-truncation-non-kprintf=
 -Wno-default-const-init-unsafe -Wno-type-limits -Wno-pointer-sign -Wcast-f=
unction-type -Wno-unterminated-string-initialization -Wimplicit-fallthrough=
 -Werror=3Ddate-time -Werror=3Dincompatible-pointer-types -Wenum-conversion=
 -Wunused -Wmissing-format-attribute -Wmissing-include-dirs -Wunused-const-=
variable -Wno-missing-field-initializers -Wno-shift-negative-value -Wno-enu=
m-enum-conversion -Wno-sign-compare -Wno-unused-parameter -DRANDSTRUCT -fra=
ndomize-layout-seed-file=3D./scripts/basic/randstruct.seed -fno-crash-diagn=
ostics -Wno-error=3Dreturn-type -Wreturn-type -funsigned-char -Wundef -fali=
gn-functions=3D64 -Ifs/ext4 -Ifs/ext4 -DMODULE -mlong-calls -DKBUILD_BASENA=
ME=3D\"hash\" -DKBUILD_MODNAME=3D\"ext4\" -D__KBUILD_MODNAME=3Dext4 -c -o f=
s/ext4/hash.o fs/ext4/hash.c
   1.	<eof> parser at end of file
   2.	Code generation
   3.	Running pass 'Function Pass Manager' on module 'fs/ext4/hash.c'.
   4.	Running pass 'Modulo Software Pipelining' on function '@__ext4fs_dirh=
ash'
    #0 0x000055d600f0f72a llvm::sys::PrintStackTrace(llvm::raw_ostream&, in=
t) (clang-24+0x43ae72a)
    #1 0x000055d600f0d304 llvm::sys::CleanupOnSignal(unsigned long) (clang-=
24+0x43ac304)
    #2 0x000055d600e35e60 CrashRecoverySignalHandler(int) CrashRecoveryCont=
ext.cpp:0:0
    #3 0x00007fe788e47d70 (/lib/x86_64-linux-gnu/libc.so.6+0x3fd70)
    #4 0x000055d6005f6567 llvm::ModuloScheduleExpander::generateProlog(unsi=
gned int, llvm::MachineBasicBlock*, llvm::DenseMap<llvm::Register, llvm::Re=
gister, llvm::DenseMapInfo<llvm::Register, void>, llvm::detail::DenseMapPai=
r<llvm::Register, llvm::Register>>*, llvm::SmallVectorImpl<llvm::MachineBas=
icBlock*>&) (clang-24+0x3a95567)
    #5 0x000055d6005f6b39 llvm::ModuloScheduleExpander::generatePipelinedLo=
op() (clang-24+0x3a95b39)
    #6 0x000055d6005a115d llvm::SwingSchedulerDAG::schedule() (clang-24+0x3=
a4015d)
    #7 0x000055d6005a209b (anonymous namespace)::MachinePipelinerImpl::swin=
gModuloScheduler(llvm::MachineLoop&) MachinePipeliner.cpp:0:0
    #8 0x000055d6005a31ac (anonymous namespace)::MachinePipelinerImpl::sche=
duleLoop(llvm::MachineLoop&) MachinePipeliner.cpp:0:0
    #9 0x000055d6005a22c1 (anonymous namespace)::MachinePipelinerImpl::sche=
duleLoop(llvm::MachineLoop&) MachinePipeliner.cpp:0:0
   #10 0x000055d6005a358f runMachinePipeliner(llvm::MachineFunction&, llvm:=
:function_ref<llvm::MachineLoopInfo const& ()>, llvm::function_ref<llvm::Li=
veIntervals& ()>, llvm::function_ref<llvm::AAResults& ()>, llvm::function_r=
ef<llvm::MachineOptimizationRemarkEmitter& ()>, llvm::function_ref<llvm::Re=
gisterClassInfo& ()>, llvm::function_ref<llvm::MachineDominatorTree* ()>) M=
achinePipeliner.cpp:0:0
   #11 0x000055d6005a370a llvm::MachinePipelinerLegacy::runOnMachineFunctio=
n(llvm::MachineFunction&) (clang-24+0x3a4270a)
   #12 0x000055d600246d64 llvm::MachineFunctionPass::runOnFunction(llvm::Fu=
nction&) (clang-24+0x36e5d64)
   #13 0x000055d6007cc7e9 llvm::FPPassManager::runOnFunction(llvm::Function=
&) (clang-24+0x3c6b7e9)
   #14 0x000055d6007ccc3c llvm::FPPassManager::runOnModule(llvm::Module&) (=
clang-24+0x3c6bc3c)
   #15 0x000055d6007cd7ce (anonymous namespace)::MPPassManager::runOnModule=
(llvm::Module&) LegacyPassManager.cpp:0:0
   #16 0x000055d6007ce0fc llvm::legacy::PassManagerImpl::run(llvm::Module&)=
 (clang-24+0x3c6d0fc)
   #17 0x000055d60276bd19 runCodeGenPipelineLegacy(llvm::TargetMachine&, ll=
vm::Module&, llvm::raw_pwrite_stream&, llvm::raw_pwrite_stream*, llvm::Code=
GenFileType, bool, llvm::ModuleSummaryIndex const*, bool) RunCodeGen.cpp:0:0
   #18 0x000055d60276be09 llvm::runCodeGenPipeline(llvm::TargetMachine&, ll=
vm::Module&, llvm::raw_pwrite_stream&, llvm::raw_pwrite_stream*, llvm::Code=
GenFileType, bool, bool, llvm::ModuleSummaryIndex const*, llvm::IntrusiveRe=
fCntPtr<llvm::vfs::FileSystem>) (clang-24+0x5c0ae09)
   #19 0x000055d6012d027e (anonymous namespace)::EmitAssemblyHelper::emitAs=
sembly(clang::BackendAction, std::unique_ptr<llvm::raw_pwrite_stream, std::=
default_delete<llvm::raw_pwrite_stream>>, clang::BackendConsumer*) BackendU=
til.cpp:0:0
   #20 0x000055d6012d07c2 clang::emitBackendOutput(clang::CompilerInstance&=
, clang::CodeGenOptions&, llvm::Module*, clang::BackendAction, llvm::Intrus=
iveRefCntPtr<llvm::vfs::FileSystem>, std::unique_ptr<llvm::raw_pwrite_strea=
m, std::default_delete<llvm::raw_pwrite_stream>>, clang::BackendConsumer*) =
(clang-24+0x476f7c2)
   #21 0x000055d601909da9 clang::BackendConsumer::HandleTranslationUnit(cla=
ng::ASTContext&) (clang-24+0x4da8da9)
   #22 0x000055d60335bb9c clang::ParseAST(clang::Sema&, bool, bool) (clang-=
24+0x67fab9c)
   #23 0x000055d601c6079e clang::FrontendAction::Execute() (clang-24+0x50ff=
79e)
   #24 0x000055d601bedbbe clang::CompilerInstance::ExecuteAction(clang::Fro=
ntendAction&) (clang-24+0x508cbbe)
   #25 0x000055d601d29030 clang::ExecuteCompilerInvocation(clang::CompilerI=
nstance*) (clang-24+0x51c8030)
   #26 0x000055d5fdb56ca0 cc1_main(llvm::ArrayRef<char const*>, char const*=
, void*) (clang-24+0xff5ca0)
   #27 0x000055d5fdb4ed23 ExecuteCC1Tool(llvm::SmallVectorImpl<char const*>=
&, llvm::ToolContext const&, llvm::IntrusiveRefCntPtr<llvm::vfs::FileSystem=
>) driver.cpp:0:0
   #28 0x000055d5fdb4ed67 int llvm::function_ref<int (llvm::SmallVectorImpl=
<char const*>&)>::callback_fn<clang_main(int, char**, llvm::ToolContext con=
st&)::'lambda'(llvm::SmallVectorImpl<char const*>&)>(long, llvm::SmallVecto=
rImpl<char const*>&) driver.cpp:0:0
   #29 0x000055d60198e859 void llvm::function_ref<void ()>::callback_fn<cla=
ng::driver::CC1Command::Execute(llvm::ArrayRef<std::optional<llvm::StringRe=
f>>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocato=
r<char>>*, bool*) const::'lambda'()>(long) Job.cpp:0:0
   #30 0x000055d600e36193 llvm::CrashRecoveryContext::RunSafely(llvm::funct=
ion_ref<void ()>) (clang-24+0x42d5193)
   #31 0x000055d60198fc8c clang::driver::CC1Command::Execute(llvm::ArrayRef=
<std::optional<llvm::StringRef>>, std::__cxx11::basic_string<char, std::cha=
r_traits<char>, std::allocator<char>>*, bool*) const (.part.0) Job.cpp:0:0
   #32 0x000055d60194b148 clang::driver::Compilation::ExecuteCommand(clang:=
:driver::Command const&, clang::driver::Command const*&, bool) const (clang=
-24+0x4dea148)
   #33 0x000055d60194e556 clang::driver::Compilation::ExecuteJobs(clang::dr=
iver::JobList const&, llvm::SmallVectorImpl<std::pair<int, clang::driver::C=
ommand const*>>&, bool) const (clang-24+0x4ded556)
   #34 0x000055d60196150c clang::driver::Driver::ExecuteCompilation(clang::=
driver::Compilation&, llvm::SmallVectorImpl<std::pair<int, clang::driver::C=
ommand const*>>&) (clang-24+0x4e0050c)
   #35 0x000055d5fdb539f6 clang_main(int, char**, llvm::ToolContext const&)=
 (clang-24+0xff29f6)
   #36 0x000055d5fdaff6cb main (clang-24+0xf9e6cb)
   #37 0x00007fe788e31ca8 (/lib/x86_64-linux-gnu/libc.so.6+0x29ca8)
   #38 0x00007fe788e31d65 __libc_start_main (/lib/x86_64-linux-gnu/libc.so.=
6+0x29d65)
   #39 0x000055d5fdb4e781 _start (clang-24+0xfed781)
>> clang: error: clang frontend command failed due to signal (use -v to see=
 invocation)
   /bin/bash: line 1: 811421 Segmentation fault      clang -Wp,-MMD,fs/ext4=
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
-calls -ftrivial-auto-var-init=3Dpattern -fexperimental-late-parse-attribut=
es -fdiagnostics-show-inlining-chain -fstrict-flex-arrays=3D3 -fno-strict-o=
verflow -fno-stack-check -fno-builtin-wcslen -Wall -Wextra -Wundef -Werror=
=3Dimplicit-function-declaration -Werror=3Dimplicit-int -Werror=3Dreturn-ty=
pe -Werror=3Dstrict-prototypes -Wno-format-security -Wno-trigraphs -Wno-fra=
me-address -Wno-address-of-packed-member -Wmissing-declarations -Wmissing-p=
rototypes -Wframe-larger-than=3D1280 -Wno-format-overflow-non-kprintf -Wno-=
format-truncation-non-kprintf -Wno-default-const-init-unsafe -Wno-type-limi=
ts -Wno-pointer-sign -Wcast-function-type -Wno-unterminated-string-initiali=
zation -Wimplicit-fallthrough -Werror=3Ddate-time -Werror=3Dincompatible-po=
inter-types -Wenum-conversion -Wunused -Wmissing-format-attribute -Wmissing=
-include-dirs -Wunused-const-variable -Wno-missing-field-initializers -Wno-=
shift-negative-value -Wno-enum-enum-conversion -Wno-sign-compare -Wno-unuse=
d-parameter -DRANDSTRUCT -frandomize-layout-seed-file=3D./scripts/basic/ran=
dstruct.seed -fno-crash-diagnostics -Wno-error=3Dreturn-type -Wreturn-type =
-funsigned-char -Wundef -falign-functions=3D64 -Ifs/ext4 -Ifs/ext4 -DMODULE=
 -mlong-calls -DKBUILD_BASENAME=3D'"hash"' -DKBUILD_MODNAME=3D'"ext4"' -D__=
KBUILD_MODNAME=3Dext4 -c -o fs/ext4/hash.o fs/ext4/hash.c
--
   PLEASE submit a bug report to https://github.com/llvm/llvm-project/issue=
s/ and include the crash backtrace and dumped files.
   Stack dump:
   0.	Program arguments: clang -Wp,-MMD,./.hash.o.d -nostdinc -Iarch/hexago=
n/include -Iarch/hexagon/include/generated -Iinclude -Iinclude -Iarch/hexag=
on/include/uapi -Iarch/hexagon/include/generated/uapi -Iinclude/uapi -Iincl=
ude/generated/uapi -include include/linux/compiler-version.h -include inclu=
de/linux/kconfig.h -include include/linux/compiler_types.h -D__KERNEL__ --t=
arget=3Dhexagon-linux-musl -fintegrated-as -Werror=3Dunknown-warning-option=
 -Werror=3Dignored-optimization-argument -Werror=3Doption-ignored -Werror=
=3Dunused-command-line-argument -Wundef -DKBUILD_EXTRA_WARN1 -fshort-wchar =
-funsigned-char -fno-common -fno-PIE -fno-strict-aliasing -std=3Dgnu11 -fms=
-anonymous-structs -Wno-gnu -Wno-microsoft-anon-tag -G0 -fno-short-enums -m=
long-calls -ffixed-r19 -DTHREADINFO_REG=3Dr19 -D__linux__ -fno-delete-null-=
pointer-checks -O2 -fno-stack-protector -fno-omit-frame-pointer -fno-optimi=
ze-sibling-calls -ftrivial-auto-var-init=3Dpattern -fexperimental-late-pars=
e-attributes -fdiagnostics-show-inlining-chain -fstrict-flex-arrays=3D3 -fn=
o-strict-overflow -fno-stack-check -fno-builtin-wcslen -Wall -Wextra -Wunde=
f -Werror=3Dimplicit-function-declaration -Werror=3Dimplicit-int -Werror=3Dr=
eturn-type -Werror=3Dstrict-prototypes -Wno-format-security -Wno-trigraphs =
-Wno-frame-address -Wno-address-of-packed-member -Wmissing-declarations -Wm=
issing-prototypes -Wframe-larger-than=3D1280 -Wno-format-overflow-non-kprin=
tf -Wno-format-truncation-non-kprintf -Wno-default-const-init-unsafe -Wno-t=
ype-limits -Wno-pointer-sign -Wcast-function-type -Wno-unterminated-string-=
initialization -Wimplicit-fallthrough -Werror=3Ddate-time -Werror=3Dincompa=
tible-pointer-types -Wenum-conversion -Wunused -Wmissing-format-attribute -=
Wmissing-include-dirs -Wunused-const-variable -Wno-missing-field-initialize=
rs -Wno-shift-negative-value -Wno-enum-enum-conversion -Wno-sign-compare -W=
no-unused-parameter -DRANDSTRUCT -frandomize-layout-seed-file=3Dscripts/bas=
ic/randstruct.seed -fno-crash-diagnostics -Wno-error=3Dreturn-type -Wreturn=
-type -funsigned-char -Wundef -falign-functions=3D64 -DMODULE -mlong-calls =
-DKBUILD_BASENAME=3D\"hash\" -DKBUILD_MODNAME=3D\"ext4\" -D__KBUILD_MODNAME=
=3Dext4 -c -o hash.o hash.c
   1.	<eof> parser at end of file
   2.	Code generation
   3.	Running pass 'Function Pass Manager' on module 'hash.c'.
   4.	Running pass 'Modulo Software Pipelining' on function '@__ext4fs_dirh=
ash'
    #0 0x0000564ef7ef472a llvm::sys::PrintStackTrace(llvm::raw_ostream&, in=
t) (clang-24+0x43ae72a)
    #1 0x0000564ef7ef2304 llvm::sys::CleanupOnSignal(unsigned long) (clang-=
24+0x43ac304)
    #2 0x0000564ef7e1ae60 CrashRecoverySignalHandler(int) CrashRecoveryCont=
ext.cpp:0:0
    #3 0x00007f5fd533ed70 (/lib/x86_64-linux-gnu/libc.so.6+0x3fd70)
    #4 0x0000564ef73ef10b llvm::SlotIndexes::renumberIndexes(llvm::ilist_it=
erator<llvm::ilist_detail::node_options<llvm::IndexListEntry, false, false,=
 void, false, void>, false, false>) (clang-24+0x38a910b)
    #5 0x0000564ef719bf42 llvm::LiveIntervals::insertMBBInMapsImpl(llvm::Ma=
chineBasicBlock*, bool) (clang-24+0x3655f42)
    #6 0x0000564ef75dbb83 llvm::ModuloScheduleExpander::generatePipelinedLo=
op() (clang-24+0x3a95b83)
    #7 0x0000564ef758615d llvm::SwingSchedulerDAG::schedule() (clang-24+0x3=
a4015d)
    #8 0x0000564ef758709b (anonymous namespace)::MachinePipelinerImpl::swin=
gModuloScheduler(llvm::MachineLoop&) MachinePipeliner.cpp:0:0
    #9 0x0000564ef75881ac (anonymous namespace)::MachinePipelinerImpl::sche=
duleLoop(llvm::MachineLoop&) MachinePipeliner.cpp:0:0
   #10 0x0000564ef75872c1 (anonymous namespace)::MachinePipelinerImpl::sche=
duleLoop(llvm::MachineLoop&) MachinePipeliner.cpp:0:0
   #11 0x0000564ef758858f runMachinePipeliner(llvm::MachineFunction&, llvm:=
:function_ref<llvm::MachineLoopInfo const& ()>, llvm::function_ref<llvm::Li=
veIntervals& ()>, llvm::function_ref<llvm::AAResults& ()>, llvm::function_r=
ef<llvm::MachineOptimizationRemarkEmitter& ()>, llvm::function_ref<llvm::Re=
gisterClassInfo& ()>, llvm::function_ref<llvm::MachineDominatorTree* ()>) M=
achinePipeliner.cpp:0:0
   #12 0x0000564ef758870a llvm::MachinePipelinerLegacy::runOnMachineFunctio=
n(llvm::MachineFunction&) (clang-24+0x3a4270a)
   #13 0x0000564ef722bd64 llvm::MachineFunctionPass::runOnFunction(llvm::Fu=
nction&) (clang-24+0x36e5d64)
   #14 0x0000564ef77b17e9 llvm::FPPassManager::runOnFunction(llvm::Function=
&) (clang-24+0x3c6b7e9)
   #15 0x0000564ef77b1c3c llvm::FPPassManager::runOnModule(llvm::Module&) (=
clang-24+0x3c6bc3c)
   #16 0x0000564ef77b27ce (anonymous namespace)::MPPassManager::runOnModule=
(llvm::Module&) LegacyPassManager.cpp:0:0
   #17 0x0000564ef77b30fc llvm::legacy::PassManagerImpl::run(llvm::Module&)=
 (clang-24+0x3c6d0fc)
   #18 0x0000564ef9750d19 runCodeGenPipelineLegacy(llvm::TargetMachine&, ll=
vm::Module&, llvm::raw_pwrite_stream&, llvm::raw_pwrite_stream*, llvm::Code=
GenFileType, bool, llvm::ModuleSummaryIndex const*, bool) RunCodeGen.cpp:0:0
   #19 0x0000564ef9750e09 llvm::runCodeGenPipeline(llvm::TargetMachine&, ll=
vm::Module&, llvm::raw_pwrite_stream&, llvm::raw_pwrite_stream*, llvm::Code=
GenFileType, bool, bool, llvm::ModuleSummaryIndex const*, llvm::IntrusiveRe=
fCntPtr<llvm::vfs::FileSystem>) (clang-24+0x5c0ae09)
   #20 0x0000564ef82b527e (anonymous namespace)::EmitAssemblyHelper::emitAs=
sembly(clang::BackendAction, std::unique_ptr<llvm::raw_pwrite_stream, std::=
default_delete<llvm::raw_pwrite_stream>>, clang::BackendConsumer*) BackendU=
til.cpp:0:0
   #21 0x0000564ef82b57c2 clang::emitBackendOutput(clang::CompilerInstance&=
, clang::CodeGenOptions&, llvm::Module*, clang::BackendAction, llvm::Intrus=
iveRefCntPtr<llvm::vfs::FileSystem>, std::unique_ptr<llvm::raw_pwrite_strea=
m, std::default_delete<llvm::raw_pwrite_stream>>, clang::BackendConsumer*) =
(clang-24+0x476f7c2)
   #22 0x0000564ef88eeda9 clang::BackendConsumer::HandleTranslationUnit(cla=
ng::ASTContext&) (clang-24+0x4da8da9)
   #23 0x0000564efa340b9c clang::ParseAST(clang::Sema&, bool, bool) (clang-=
24+0x67fab9c)
   #24 0x0000564ef8c4579e clang::FrontendAction::Execute() (clang-24+0x50ff=
79e)
   #25 0x0000564ef8bd2bbe clang::CompilerInstance::ExecuteAction(clang::Fro=
ntendAction&) (clang-24+0x508cbbe)
   #26 0x0000564ef8d0e030 clang::ExecuteCompilerInvocation(clang::CompilerI=
nstance*) (clang-24+0x51c8030)
   #27 0x0000564ef4b3bca0 cc1_main(llvm::ArrayRef<char const*>, char const*=
, void*) (clang-24+0xff5ca0)
   #28 0x0000564ef4b33d23 ExecuteCC1Tool(llvm::SmallVectorImpl<char const*>=
&, llvm::ToolContext const&, llvm::IntrusiveRefCntPtr<llvm::vfs::FileSystem=
>) driver.cpp:0:0
   #29 0x0000564ef4b33d67 int llvm::function_ref<int (llvm::SmallVectorImpl=
<char const*>&)>::callback_fn<clang_main(int, char**, llvm::ToolContext con=
st&)::'lambda'(llvm::SmallVectorImpl<char const*>&)>(long, llvm::SmallVecto=
rImpl<char const*>&) driver.cpp:0:0
   #30 0x0000564ef8973859 void llvm::function_ref<void ()>::callback_fn<cla=
ng::driver::CC1Command::Execute(llvm::ArrayRef<std::optional<llvm::StringRe=
f>>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocato=
r<char>>*, bool*) const::'lambda'()>(long) Job.cpp:0:0
   #31 0x0000564ef7e1b193 llvm::CrashRecoveryContext::RunSafely(llvm::funct=
ion_ref<void ()>) (clang-24+0x42d5193)
   #32 0x0000564ef8974c8c clang::driver::CC1Command::Execute(llvm::ArrayRef=
<std::optional<llvm::StringRef>>, std::__cxx11::basic_string<char, std::cha=
r_traits<char>, std::allocator<char>>*, bool*) const (.part.0) Job.cpp:0:0
   #33 0x0000564ef8930148 clang::driver::Compilation::ExecuteCommand(clang:=
:driver::Command const&, clang::driver::Command const*&, bool) const (clang=
-24+0x4dea148)
   #34 0x0000564ef8933556 clang::driver::Compilation::ExecuteJobs(clang::dr=
iver::JobList const&, llvm::SmallVectorImpl<std::pair<int, clang::driver::C=
ommand const*>>&, bool) const (clang-24+0x4ded556)
   #35 0x0000564ef894650c clang::driver::Driver::ExecuteCompilation(clang::=
driver::Compilation&, llvm::SmallVectorImpl<std::pair<int, clang::driver::C=
ommand const*>>&) (clang-24+0x4e0050c)
   #36 0x0000564ef4b389f6 clang_main(int, char**, llvm::ToolContext const&)=
 (clang-24+0xff29f6)
   #37 0x0000564ef4ae46cb main (clang-24+0xf9e6cb)
   #38 0x00007f5fd5328ca8 (/lib/x86_64-linux-gnu/libc.so.6+0x29ca8)
   #39 0x00007f5fd5328d65 __libc_start_main (/lib/x86_64-linux-gnu/libc.so.=
6+0x29d65)
   #40 0x0000564ef4b33781 _start (clang-24+0xfed781)
>> clang: error: clang frontend command failed due to signal (use -v to see=
 invocation)
   /bin/bash: line 1: 812057 Segmentation fault      clang -Wp,-MMD,./.hash=
.o.d -nostdinc -Iarch/hexagon/include -Iarch/hexagon/include/generated -Iin=
clude -Iinclude -Iarch/hexagon/include/uapi -Iarch/hexagon/include/generate=
d/uapi -Iinclude/uapi -Iinclude/generated/uapi -include include/linux/compi=
ler-version.h -include include/linux/kconfig.h -include include/linux/compi=
ler_types.h -D__KERNEL__ --target=3Dhexagon-linux-musl -fintegrated-as -Wer=
ror=3Dunknown-warning-option -Werror=3Dignored-optimization-argument -Werro=
r=3Doption-ignored -Werror=3Dunused-command-line-argument -Wundef -DKBUILD_=
EXTRA_WARN1 -fshort-wchar -funsigned-char -fno-common -fno-PIE -fno-strict-=
aliasing -std=3Dgnu11 -fms-anonymous-structs -Wno-gnu -Wno-microsoft-anon-t=
ag -G0 -fno-short-enums -mlong-calls -ffixed-r19 -DTHREADINFO_REG=3Dr19 -D_=
_linux__ -fno-delete-null-pointer-checks -O2 -fno-stack-protector -fno-omit=
-frame-pointer -fno-optimize-sibling-calls -ftrivial-auto-var-init=3Dpatter=
n -fexperimental-late-parse-attributes -fdiagnostics-show-inlining-chain -f=
strict-flex-arrays=3D3 -fno-strict-overflow -fno-stack-check -fno-builtin-w=
cslen -Wall -Wextra -Wundef -Werror=3Dimplicit-function-declaration -Werror=
=3Dimplicit-int -Werror=3Dreturn-type -Werror=3Dstrict-prototypes -Wno-form=
at-security -Wno-trigraphs -Wno-frame-address -Wno-address-of-packed-member=
 -Wmissing-declarations -Wmissing-prototypes -Wframe-larger-than=3D1280 -Wn=
o-format-overflow-non-kprintf -Wno-format-truncation-non-kprintf -Wno-defau=
lt-const-init-unsafe -Wno-type-limits -Wno-pointer-sign -Wcast-function-typ=
e -Wno-unterminated-string-initialization -Wimplicit-fallthrough -Werror=3Dd=
ate-time -Werror=3Dincompatible-pointer-types -Wenum-conversion -Wunused -W=
missing-format-attribute -Wmissing-include-dirs -Wunused-const-variable -Wn=
o-missing-field-initializers -Wno-shift-negative-value -Wno-enum-enum-conve=
rsion -Wno-sign-compare -Wno-unused-parameter -DRANDSTRUCT -frandomize-layo=
ut-seed-file=3Dscripts/basic/randstruct.seed -fno-crash-diagnostics -Wno-er=
ror=3Dreturn-type -Wreturn-type -funsigned-char -Wundef -falign-functions=
=3D64 -DMODULE -mlong-calls -DKBUILD_BASENAME=3D'"hash"' -DKBUILD_MODNAME=
=3D'"ext4"' -D__KBUILD_MODNAME=3Dext4 -c -o hash.o hash.c

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
