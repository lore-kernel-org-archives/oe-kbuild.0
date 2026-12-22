Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797917254;
	b=rLW1AJmgEem/za1fKcJLqBMZwrWJiVom/G+psSZANl7d8Y59cvRkMS1pWMhthQdgIXXg
	 6nnhSV96wJwRmCI/EXgqziv2686aPiEZb4u2gigdm8kWUgVtbIuBgTMVzSRKl/eUoxPLQ
	 vFbJ5nrIY5/BuafLcnDtzgdco14kgcRTwqbo72GUYlNqyEo2M8613Kwm+0YvrnK/p2WWy
	 AHEKNueXkcevsWAmoXWIUnClBRXDT6JSA7+1I2gqO7nMmWHSbYZu+Ud6fOITQvJg7sL/Q
	 MCluFfchv+RBswhGim1gzZivU6CS8/LQRZTEw6O/ayzC5W5wY2d/UMEMc090THeHFxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797917254;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=mVh+bU11n17BSCJxx1TeNgCyhhgFkkMEI1aQyZA8RFg=;
	b=vIeievhj5SuqHfaF/uOj/FRx5c3qsHdik8ocq18Fx+fiGkqXrMadWgtBcTKRe8Ym0Nvu
	 bcJb/DJHBEbiBXkZ769NKDOTDSZqw8fuRm0VaIIdfO14ewtrzPLAT4R4gcQsGMrYj0YGg
	 8g1ExoMDeVd63YUK9h3FMtrTc/gz0Cbjd+pQg8hRIV3NPQTxwEM3CVHWYU/+U6AQY3AUC
	 8zFmlFhbBX5MDHPhpaFgnv3saY2DdBg5wRILjVgNsTMOhZcF6vTRJkTUFJNk7/R7CqRfK
	 A3kBO9dKnVz4eTC2ltQa0k5J66h9jMKWfkgyuQGNuFKoZdYjJ0Nw9r5mGJ48ZTPVGqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SIeNk1Fh;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0554F606A31A
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 05:27:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0554F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=SIeNk1Fh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797917253; x=1829453253;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=mVh+bU11n17BSCJxx1TeNgCyhhgFkkMEI1aQyZA8RFg=;
  b=SIeNk1FhUfVbfNlHqQL5axSrC/suCcoGE1CsG75v4e8EZ92cPi161bz1
   JAcErlBegj/8YPBBp2Rhi5IF9I4tV53EwDGTnI+umazKc26FqOAnapiaw
   Az0fi9Ku4src4gZFiRFgw8GdiOPctUfmF5gishPpBrbP2WaJsXcjzfvpB
   9gj14dp3zikXsXqcGmjEQcqm77hCgqHDI6KxBGMr2HLbgGaXD4JFm9Qkr
   YlDgD6X5UG00oolBzrYmZZPIVD2EGx4p95j+ATrSyGZXpni80XzPD4du9
   oSNM2ePXBAhL2FJa7+4BJxTBCFQ6bLE7/OVUNjlD6VMa2VTr2jU8XnNsp
   Q==;
X-CSE-ConnectionGUID: UQWUZdFMSECgyDAPZguVEQ==
X-CSE-MsgGUID: dNkTCR/aTSOsf+F1PIRdNA==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6903178"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6903178"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 21:27:32 -0800
X-CSE-ConnectionGUID: giXu0i+IRLqu0jJKBbV5Lg==
X-CSE-MsgGUID: 4hAp2+0ESfqAdpM/d4U0KA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18669436"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 21 Dec 2026 21:27:31 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfsPJ-000000000ff-0Skw;
	Tue, 22 Dec 2026 05:27:29 +0000
Date: Tue, 22 Dec 2026 06:26:44 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: clang: error: clang frontend command failed due to signal
 (use -v to see invocation)
Message-ID: <20261222062216.cdCgPQ5G-lkp@intel.com>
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

Hi Guan-Chun,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   c912c0c963de8cfd561de2f7711a06eb3a623f6c
commit: 3ca1d19c1971ac4f25478eafb741e726bf2d5954 ext4: improve str2hashbuf =
by processing 4-byte chunks and removing function pointers
date:   7 months ago
:::::: branch date: 4 hours ago
:::::: commit date: 7 months ago
config: hexagon-randconfig-2000-20261222 (https://download.01.org/0day-ci/a=
rchive/20261222/20261222062216.cdCgPQ5G-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 161=
05a325d310780517beb33f5376a812e6c4bc2)
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261222/20261222062216.cdCgPQ5G-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 3ca1d19c1971 ("ext4: improve str2hashbuf by processing 4-byte chun=
ks and removing function pointers")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261222062216.cdCgPQ5G-lkp@intel.com/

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
it=3Dzero -fexperimental-late-parse-attributes -fdiagnostics-show-inlining-=
chain -fstrict-flex-arrays=3D3 -fno-strict-overflow -fno-stack-check -fno-b=
uiltin-wcslen -Wall -Wextra -Wundef -Werror=3Dimplicit-function-declaration=
 -Werror=3Dimplicit-int -Werror=3Dreturn-type -Werror=3Dstrict-prototypes -=
Wno-format-security -Wno-trigraphs -Wno-frame-address -Wno-address-of-packe=
d-member -Wmissing-declarations -Wmissing-prototypes -Wno-format-overflow-n=
on-kprintf -Wno-format-truncation-non-kprintf -Wno-default-const-init-unsaf=
e -Wno-type-limits -Wno-pointer-sign -Wcast-function-type -Wno-unterminated=
-string-initialization -Wimplicit-fallthrough -Werror=3Ddate-time -Werror=
=3Dincompatible-pointer-types -Wenum-conversion -Wunused -Wmissing-format-a=
ttribute -Wmissing-include-dirs -Wunused-const-variable -Wno-missing-field-=
initializers -Wno-shift-negative-value -Wno-enum-enum-conversion -Wno-sign-=
compare -Wno-unused-parameter -gsplit-dwarf -g -gdwarf-4 -fno-var-tracking =
-gz=3Dzlib -DRANDSTRUCT -frandomize-layout-seed-file=3D./scripts/basic/rand=
struct.seed -fno-crash-diagnostics -Wno-error=3Dreturn-type -Wreturn-type -=
funsigned-char -Wundef -falign-functions=3D64 -Ifs/ext4 -Ifs/ext4 -DKBUILD_=
MODFILE=3D\"fs/ext4/ext4\" -DKBUILD_BASENAME=3D\"hash\" -DKBUILD_MODNAME=3D\=
"ext4\" -D__KBUILD_MODNAME=3Dext4 -c -o fs/ext4/hash.o fs/ext4/hash.c
   1.	<eof> parser at end of file
   2.	Code generation
   3.	Running pass 'Function Pass Manager' on module 'fs/ext4/hash.c'.
   4.	Running pass 'Modulo Software Pipelining' on function '@ext4fs_dirhas=
h'
    #0 0x00005602acb517ca llvm::sys::PrintStackTrace(llvm::raw_ostream&, in=
t) (clang-24+0x441b7ca)
    #1 0x00005602acb4f3a4 llvm::sys::CleanupOnSignal(unsigned long) (clang-=
24+0x44193a4)
    #2 0x00005602aca77920 CrashRecoverySignalHandler(int) CrashRecoveryCont=
ext.cpp:0:0
    #3 0x00007fe2338f3d70 (/lib/x86_64-linux-gnu/libc.so.6+0x3fd70)
    #4 0x00005602ac238927 llvm::ModuloScheduleExpander::generateProlog(unsi=
gned int, llvm::MachineBasicBlock*, llvm::DenseMap<llvm::Register, llvm::Re=
gister, llvm::DenseMapInfo<llvm::Register, void>, llvm::detail::DenseMapPai=
r<llvm::Register, llvm::Register>>*, llvm::SmallVectorImpl<llvm::MachineBas=
icBlock*>&) (clang-24+0x3b02927)
    #5 0x00005602ac238ef9 llvm::ModuloScheduleExpander::generatePipelinedLo=
op() (clang-24+0x3b02ef9)
    #6 0x00005602ac1e3176 llvm::SwingSchedulerDAG::schedule() (clang-24+0x3=
aad176)
    #7 0x00005602ac1e434b (anonymous namespace)::MachinePipelinerImpl::swin=
gModuloScheduler(llvm::MachineLoop&) MachinePipeliner.cpp:0:0
    #8 0x00005602ac1e545c (anonymous namespace)::MachinePipelinerImpl::sche=
duleLoop(llvm::MachineLoop&) MachinePipeliner.cpp:0:0
    #9 0x00005602ac1e4581 (anonymous namespace)::MachinePipelinerImpl::sche=
duleLoop(llvm::MachineLoop&) MachinePipeliner.cpp:0:0
   #10 0x00005602ac1e582f runMachinePipeliner(llvm::MachineFunction&, llvm:=
:function_ref<llvm::MachineLoopInfo const& ()>, llvm::function_ref<llvm::Li=
veIntervals& ()>, llvm::function_ref<llvm::AAResults& ()>, llvm::function_r=
ef<llvm::MachineOptimizationRemarkEmitter& ()>, llvm::function_ref<llvm::Re=
gisterClassInfo& ()>, llvm::function_ref<llvm::MachineDominatorTree* ()>) M=
achinePipeliner.cpp:0:0
   #11 0x00005602ac1e59aa llvm::MachinePipelinerLegacy::runOnMachineFunctio=
n(llvm::MachineFunction&) (clang-24+0x3aaf9aa)
   #12 0x00005602abe8b3d4 llvm::MachineFunctionPass::runOnFunction(llvm::Fu=
nction&) (clang-24+0x37553d4)
   #13 0x00005602ac40fae9 llvm::FPPassManager::runOnFunction(llvm::Function=
&) (clang-24+0x3cd9ae9)
   #14 0x00005602ac40ff3c llvm::FPPassManager::runOnModule(llvm::Module&) (=
clang-24+0x3cd9f3c)
   #15 0x00005602ac410ace (anonymous namespace)::MPPassManager::runOnModule=
(llvm::Module&) LegacyPassManager.cpp:0:0
   #16 0x00005602ac4113fc llvm::legacy::PassManagerImpl::run(llvm::Module&)=
 (clang-24+0x3cdb3fc)
   #17 0x00005602ae345859 runCodeGenPipelineLegacy(llvm::TargetMachine&, ll=
vm::Module&, llvm::raw_pwrite_stream&, llvm::raw_pwrite_stream*, llvm::Code=
GenFileType, bool, llvm::ModuleSummaryIndex const*, bool) RunCodeGen.cpp:0:0
   #18 0x00005602ae345949 llvm::runCodeGenPipeline(llvm::TargetMachine&, ll=
vm::Module&, llvm::raw_pwrite_stream&, llvm::raw_pwrite_stream*, llvm::Code=
GenFileType, bool, bool, llvm::ModuleSummaryIndex const*, llvm::IntrusiveRe=
fCntPtr<llvm::vfs::FileSystem>) (clang-24+0x5c0f949)
   #19 0x00005602acf0e2de (anonymous namespace)::EmitAssemblyHelper::emitAs=
sembly(clang::BackendAction, std::unique_ptr<llvm::raw_pwrite_stream, std::=
default_delete<llvm::raw_pwrite_stream>>, clang::BackendConsumer*) BackendU=
til.cpp:0:0
   #20 0x00005602acf0e7d4 clang::emitBackendOutput(clang::CompilerInstance&=
, clang::CodeGenOptions&, llvm::Module*, clang::BackendAction, llvm::Intrus=
iveRefCntPtr<llvm::vfs::FileSystem>, std::unique_ptr<llvm::raw_pwrite_strea=
m, std::default_delete<llvm::raw_pwrite_stream>>, clang::BackendConsumer*) =
(clang-24+0x47d87d4)
   #21 0x00005602ad532869 clang::BackendConsumer::HandleTranslationUnit(cla=
ng::ASTContext&) (clang-24+0x4dfc869)
   #22 0x00005602aef484dc clang::ParseAST(clang::Sema&, bool, bool) (clang-=
24+0x68124dc)
   #23 0x00005602ad84cb5e clang::FrontendAction::Execute() (clang-24+0x5116=
b5e)
   #24 0x00005602ad7dc71e clang::CompilerInstance::ExecuteAction(clang::Fro=
ntendAction&) (clang-24+0x50a671e)
   #25 0x00005602ad90b1e8 clang::ExecuteCompilerInvocation(clang::CompilerI=
nstance*) (clang-24+0x51d51e8)
   #26 0x00005602a9740e60 cc1_main(llvm::ArrayRef<char const*>, char const*=
, void*) (clang-24+0x100ae60)
   #27 0x00005602a973a663 ExecuteCC1Tool(llvm::SmallVectorImpl<char const*>=
&, llvm::ToolContext const&, llvm::IntrusiveRefCntPtr<llvm::vfs::FileSystem=
>) driver.cpp:0:0
   #28 0x00005602a973a6a7 int llvm::function_ref<int (llvm::SmallVectorImpl=
<char const*>&)>::callback_fn<clang_main(int, char**, llvm::ToolContext con=
st&)::'lambda'(llvm::SmallVectorImpl<char const*>&)>(long, llvm::SmallVecto=
rImpl<char const*>&) driver.cpp:0:0
   #29 0x00005602ad5b1e19 void llvm::function_ref<void ()>::callback_fn<cla=
ng::driver::CC1Command::Execute(llvm::ArrayRef<std::optional<llvm::StringRe=
f>>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocato=
r<char>>*, bool*) const::'lambda'()>(long) Job.cpp:0:0
   #30 0x00005602aca77c53 llvm::CrashRecoveryContext::RunSafely(llvm::funct=
ion_ref<void ()>) (clang-24+0x4341c53)
   #31 0x00005602ad5b324c clang::driver::CC1Command::Execute(llvm::ArrayRef=
<std::optional<llvm::StringRef>>, std::__cxx11::basic_string<char, std::cha=
r_traits<char>, std::allocator<char>>*, bool*) const (.part.0) Job.cpp:0:0
   #32 0x00005602ad570429 clang::driver::Compilation::ExecuteCommand(clang:=
:driver::Command const&, clang::driver::Command const*&, bool) const (clang=
-24+0x4e3a429)
   #33 0x00005602ad572d56 clang::driver::Compilation::ExecuteJobs(clang::dr=
iver::JobList const&, llvm::SmallVectorImpl<std::pair<int, clang::driver::C=
ommand const*>>&, bool) const (clang-24+0x4e3cd56)
   #34 0x00005602ad584cdc clang::driver::Driver::ExecuteCompilation(clang::=
driver::Compilation&, llvm::SmallVectorImpl<std::pair<int, clang::driver::C=
ommand const*>>&) (clang-24+0x4e4ecdc)
   #35 0x00005602a973d4cd clang_main(int, char**, llvm::ToolContext const&)=
 (clang-24+0x10074cd)
   #36 0x00005602a96ee1fb main (clang-24+0xfb81fb)
   #37 0x00007fe2338ddca8 (/lib/x86_64-linux-gnu/libc.so.6+0x29ca8)
   #38 0x00007fe2338ddd65 __libc_start_main (/lib/x86_64-linux-gnu/libc.so.=
6+0x29d65)
   #39 0x00005602a973a0c1 _start (clang-24+0x10040c1)
>> clang: error: clang frontend command failed due to signal (use -v to see=
 invocation)
   /bin/bash: line 1: 227476 Segmentation fault      clang -Wp,-MMD,fs/ext4=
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
enum-conversion -Wno-sign-compare -Wno-unused-parameter -gsplit-dwarf -g -g=
dwarf-4 -fno-var-tracking -gz=3Dzlib -DRANDSTRUCT -frandomize-layout-seed-f=
ile=3D./scripts/basic/randstruct.seed -fno-crash-diagnostics -Wno-error=3Dr=
eturn-type -Wreturn-type -funsigned-char -Wundef -falign-functions=3D64 -If=
s/ext4 -Ifs/ext4 -DKBUILD_MODFILE=3D'"fs/ext4/ext4"' -DKBUILD_BASENAME=3D'"=
hash"' -DKBUILD_MODNAME=3D'"ext4"' -D__KBUILD_MODNAME=3Dext4 -c -o fs/ext4/=
hash.o fs/ext4/hash.c

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
