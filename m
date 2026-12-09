Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796782472;
	b=vhtrqYbSNRBU7t5woyDJfFgE7YYufl5NT9+YSNzpvclhYAqB4kQSy1r/ekoFt34jir2q
	 FJw0g82JlgmH4TW1ZTbqPqBUx/8PVNt53PcmWcWvwsAjEKx2Q6jLShASmIoLeYezCKT7e
	 Og5UtU3yWlMQRSH1zHjokTXK9Bvh64REdrS4rdUM7r5E/+6jAQgabzUdzTxK5RNqvF47o
	 PU4MsUTCq66F8kHOjkfKzaNGjPl1YNLrQZdAtvpHawwvUZQ06o048yd0C7JIH90RP70+V
	 sWBJKk9EEPchpq+kAK/DSMkjM9nFjeQaoWuOy3K6mYGMe09+iDU7kOkPj9qsNXIG7bw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796782472;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=PL6T8xpqyHXgxBFigZJ9xYbLM6iNu1rwL47mFmFjrnE=;
	b=DVofDzPhuGp0sl3PBGRHRItiV+6K4SCVEVlCh0Ih/h8QBsNK1OSTuNs7BGM3O5NCp8WL
	 9r1WQuQdMizZgQIyLLHt9RTYFMs4XxUp9VLg4VzxRovr65cqnxlRobsJ7WGhDD7sSF9ES
	 OiEkTN3TcVkjj5nhccT4dRABZN5de3A8YYC9JXug/Wm3iWczUpbgcX1gRJ6ll2r3ykulU
	 43lh/M2npUfpbPzVdUIxfqTcCI11E52P0Ib72n6xJJISrPCX2idNvTHPVFcrVogG+Wtgp
	 k9jclXZGSpRdJlKmdOUf9ZftowoUv383WXwr4ypFbkKOyQxJOvvMFgHWMwUyL39WmDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cE9MCh3g;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1B523606A32D
	for <oe-kbuild@lists.linux.dev>; Wed,  9 Dec 2026 02:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1B523606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cE9MCh3g
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796782474; x=1828318474;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=PL6T8xpqyHXgxBFigZJ9xYbLM6iNu1rwL47mFmFjrnE=;
  b=cE9MCh3gTTcKyoPut58kEjN+bbZmHvVUTo3eR3Q6hM8xAaaYR3miI5jG
   wU7/xv5d1m6ZalvZgS1sDYMIsqnQhAkAz8nw9IBlGm52kcEpc3sxALl3D
   UPrA8791nK5XBujj6cpa8Q089o5skcZF0og3524Jzb3i0qtYvBIpAeuLC
   +cGhZ9SIb9VOBI9HhzkxWT93yjUuGhIS6ercjTqAilmiQBoRFwQocSL5D
   WpRP3Vq9VH/ZHcIvYHkxDCgzlGEFgu95DwRoXsELK2HXDTFCwIhb5cOhY
   tVwWNzMG1+0wPQb0OzQsJvsKCe47GmyX6hA+qd7Kwvf6obtN9dd+HIlEF
   g==;
X-CSE-ConnectionGUID: HA0FqoHkTU6hZMZHQs9yqA==
X-CSE-MsgGUID: mjV65tK7T1ib60nuBiXiqw==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5670099"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5670099"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 18:14:32 -0800
X-CSE-ConnectionGUID: gyW7BzMGQ1ma9lugk40KDw==
X-CSE-MsgGUID: AhPXRD/OQCaeJPd3hxKd1A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15170475"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 08 Dec 2026 18:14:28 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb7CM-0000000018N-3257;
	Wed, 09 Dec 2026 02:14:26 +0000
Date: Wed, 09 Dec 2026 03:14:01 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [kkdwivedi:reclaim-ext 154/284] clang: error: clang frontend
 command failed due to signal (use -v to see invocation)
Message-ID: <20261209030921.jgny8JSD-lkp@intel.com>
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

TO: Kumar Kartikeya Dwivedi <memxor@gmail.com>

tree:   https://github.com/kkdwivedi/linux reclaim-ext
head:   7b3df4b9e6e02b335d7d18fef7920dc36cec2d8a
commit: 4e561bc86e89b4f4e7c18f85a78f91f9e3dff2e5 [154/284] bpf: Let a compu=
tation graph state the capability of its programs
:::::: branch date: 17 hours ago
:::::: commit date: 2 days ago
config: hexagon-randconfig-2001-20261209 (https://download.01.org/0day-ci/a=
rchive/20261209/20261209030921.jgny8JSD-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project b9b=
8ea93d1f01285c8f56e5ea0f8cf9fe60df900)
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261209/20261209030921.jgny8JSD-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261209030921.jgny8JSD-lkp@intel.com/

All errors (new ones prefixed by >>):

   PLEASE submit a bug report to https://github.com/llvm/llvm-project/issue=
s/ and include the crash backtrace and dumped files.
   Stack dump:
   0.	Program arguments: clang -Wp,-MMD,kernel/bpf/.verifier.o.d -nostdinc =
-Iarch/hexagon/include -I./arch/hexagon/include/generated -Iinclude -I./inc=
lude -Iarch/hexagon/include/uapi -I./arch/hexagon/include/generated/uapi -I=
include/uapi -I./include/generated/uapi -include include/linux/compiler-ver=
sion.h -include include/linux/kconfig.h -include include/linux/compiler_typ=
es.h -D__KERNEL__ --target=3Dhexagon-linux-musl -fintegrated-as -Werror=3Du=
nknown-warning-option -Werror=3Dignored-optimization-argument -Werror=3Dopt=
ion-ignored -Werror=3Dunused-command-line-argument -fmacro-prefix-map=3D=3D =
-Wundef -DKBUILD_EXTRA_WARN1 -fshort-wchar -funsigned-char -fno-common -fno=
-PIE -fno-strict-aliasing -std=3Dgnu11 -fms-anonymous-structs -Wno-gnu -Wno=
-microsoft-anon-tag -G0 -fno-short-enums -mlong-calls -ffixed-r19 -DTHREADI=
NFO_REG=3Dr19 -D__linux__ -fno-delete-null-pointer-checks -O2 -fno-stack-pr=
otector -fno-omit-frame-pointer -fno-optimize-sibling-calls -ftrivial-auto-=
var-init=3Dpattern -fexperimental-late-parse-attributes -fdiagnostics-show-=
inlining-chain -fstrict-flex-arrays=3D3 -fno-strict-overflow -fno-stack-che=
ck -fno-builtin-wcslen -Wall -Wextra -Wundef -Werror=3Dimplicit-function-de=
claration -Werror=3Dimplicit-int -Werror=3Dreturn-type -Werror=3Dstrict-pro=
totypes -Wno-format-security -Wno-trigraphs -Wno-frame-address -Wno-address=
-of-packed-member -Wmissing-declarations -Wmissing-prototypes -Wno-format-o=
verflow-non-kprintf -Wno-format-truncation-non-kprintf -Wno-default-const-i=
nit-unsafe -Wno-type-limits -Wno-pointer-sign -Wcast-function-type -Wno-unt=
erminated-string-initialization -Wimplicit-fallthrough -Werror=3Ddate-time =
-Werror=3Dincompatible-pointer-types -Wenum-conversion -Wunused -Wmissing-f=
ormat-attribute -Wmissing-include-dirs -Wunused-const-variable -Wno-missing=
-field-initializers -Wno-shift-negative-value -Wno-enum-enum-conversion -Wn=
o-sign-compare -Wno-unused-parameter -g -gdwarf-5 -fno-var-tracking -DRANDS=
TRUCT -frandomize-layout-seed-file=3D./scripts/basic/randstruct.seed -fno-c=
rash-diagnostics -Wno-error=3Dreturn-type -Wreturn-type -funsigned-char -Wu=
ndef -falign-functions=3D64 -Ikernel/bpf -Ikernel/bpf -DKBUILD_MODFILE=3D\"=
kernel/bpf/verifier\" -DKBUILD_BASENAME=3D\"verifier\" -DKBUILD_MODNAME=3D\=
"verifier\" -D__KBUILD_MODNAME=3Dverifier -c -o kernel/bpf/verifier.o kerne=
l/bpf/verifier.c
   1.	<eof> parser at end of file
   2.	Code generation
   3.	Running pass 'Function Pass Manager' on module 'kernel/bpf/verifier.c=
'.
   4.	Running pass 'Register Coalescer' on function '@bpf_check_attach_targ=
et'
    #0 0x000055d40b3fbd2a llvm::sys::PrintStackTrace(llvm::raw_ostream&, in=
t) (clang-24+0x4398d2a)
    #1 0x000055d40b3f9904 llvm::sys::CleanupOnSignal(unsigned long) (clang-=
24+0x4396904)
    #2 0x000055d40b323800 CrashRecoverySignalHandler(int) CrashRecoveryCont=
ext.cpp:0:0
    #3 0x00007f0bc61ffd70 (/lib/x86_64-linux-gnu/libc.so.6+0x3fd70)
    #4 0x000055d40a6a5e95 llvm::LiveIntervals::shrinkSubRangeToUses(llvm::L=
iveInterval::SubRange&, llvm::Register, llvm::ArrayRef<std::pair<llvm::Slot=
Index, llvm::LaneBitmask>>) (clang-24+0x3642e95)
    #5 0x000055d40a6a6550 llvm::LiveIntervals::shrinkToUses(llvm::LiveInter=
val*, llvm::SmallVectorImpl<llvm::MachineInstr*>*, llvm::LaneBitmask) (clan=
g-24+0x3643550)
    #6 0x000055d40a898416 (anonymous namespace)::RegisterCoalescer::copyCoa=
lesceWorkList(llvm::MutableArrayRef<llvm::MachineInstr*>) RegisterCoalescer=
.cpp:0:0
    #7 0x000055d40a89b007 (anonymous namespace)::RegisterCoalescer::run(llv=
m::MachineFunction&) (.part.0) RegisterCoalescer.cpp:0:0
    #8 0x000055d40a89c1d6 (anonymous namespace)::RegisterCoalescerLegacy::r=
unOnMachineFunction(llvm::MachineFunction&) RegisterCoalescer.cpp:0:0
    #9 0x000055d40a732324 llvm::MachineFunctionPass::runOnFunction(llvm::Fu=
nction&) (clang-24+0x36cf324)
   #10 0x000055d40acb85e9 llvm::FPPassManager::runOnFunction(llvm::Function=
&) (clang-24+0x3c555e9)
   #11 0x000055d40acb8a3c llvm::FPPassManager::runOnModule(llvm::Module&) (=
clang-24+0x3c55a3c)
   #12 0x000055d40acb95ce (anonymous namespace)::MPPassManager::runOnModule=
(llvm::Module&) LegacyPassManager.cpp:0:0
   #13 0x000055d40acb9efc llvm::legacy::PassManagerImpl::run(llvm::Module&)=
 (clang-24+0x3c56efc)
   #14 0x000055d40c5f1f79 runCodeGenPipelineLegacy(llvm::TargetMachine&, ll=
vm::Module&, llvm::raw_pwrite_stream&, llvm::raw_pwrite_stream*, llvm::Code=
GenFileType, bool, llvm::ModuleSummaryIndex const*, bool) RunCodeGen.cpp:0:0
   #15 0x000055d40c5f2069 llvm::runCodeGenPipeline(llvm::TargetMachine&, ll=
vm::Module&, llvm::raw_pwrite_stream&, llvm::raw_pwrite_stream*, llvm::Code=
GenFileType, bool, bool, llvm::ModuleSummaryIndex const*, llvm::IntrusiveRe=
fCntPtr<llvm::vfs::FileSystem>) (clang-24+0x558f069)
   #16 0x000055d40b7d5e1e (anonymous namespace)::EmitAssemblyHelper::emitAs=
sembly(clang::BackendAction, std::unique_ptr<llvm::raw_pwrite_stream, std::=
default_delete<llvm::raw_pwrite_stream>>, clang::BackendConsumer*) BackendU=
til.cpp:0:0
   #17 0x000055d40b7d634a clang::emitBackendOutput(clang::CompilerInstance&=
, clang::CodeGenOptions&, llvm::Module*, clang::BackendAction, llvm::Intrus=
iveRefCntPtr<llvm::vfs::FileSystem>, std::unique_ptr<llvm::raw_pwrite_strea=
m, std::default_delete<llvm::raw_pwrite_stream>>, clang::BackendConsumer*) =
(clang-24+0x477334a)
   #18 0x000055d40be058e9 clang::BackendConsumer::HandleTranslationUnit(cla=
ng::ASTContext&) (clang-24+0x4da28e9)
   #19 0x000055d40f0ae89c clang::ParseAST(clang::Sema&, bool, bool) (clang-=
24+0x804b89c)
   #20 0x000055d40c15ba9e clang::FrontendAction::Execute() (clang-24+0x50f8=
a9e)
   #21 0x000055d40c0e9f7e clang::CompilerInstance::ExecuteAction(clang::Fro=
ntendAction&) (clang-24+0x5086f7e)
   #22 0x000055d40c224990 clang::ExecuteCompilerInvocation(clang::CompilerI=
nstance*) (clang-24+0x51c1990)
   #23 0x000055d408059260 cc1_main(llvm::ArrayRef<char const*>, char const*=
, void*) (clang-24+0xff6260)
   #24 0x000055d4080512c3 ExecuteCC1Tool(llvm::SmallVectorImpl<char const*>=
&, llvm::ToolContext const&, llvm::IntrusiveRefCntPtr<llvm::vfs::FileSystem=
>) driver.cpp:0:0
   #25 0x000055d408051307 int llvm::function_ref<int (llvm::SmallVectorImpl=
<char const*>&)>::callback_fn<clang_main(int, char**, llvm::ToolContext con=
st&)::'lambda'(llvm::SmallVectorImpl<char const*>&)>(long, llvm::SmallVecto=
rImpl<char const*>&) driver.cpp:0:0
   #26 0x000055d40be89e99 void llvm::function_ref<void ()>::callback_fn<cla=
ng::driver::CC1Command::Execute(llvm::ArrayRef<std::optional<llvm::StringRe=
f>>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocato=
r<char>>*, bool*) const::'lambda'()>(long) Job.cpp:0:0
   #27 0x000055d40b323b33 llvm::CrashRecoveryContext::RunSafely(llvm::funct=
ion_ref<void ()>) (clang-24+0x42c0b33)
   #28 0x000055d40be8b2cc clang::driver::CC1Command::Execute(llvm::ArrayRef=
<std::optional<llvm::StringRef>>, std::__cxx11::basic_string<char, std::cha=
r_traits<char>, std::allocator<char>>*, bool*) const (.part.0) Job.cpp:0:0
   #29 0x000055d40be46c88 clang::driver::Compilation::ExecuteCommand(clang:=
:driver::Command const&, clang::driver::Command const*&, bool) const (clang=
-24+0x4de3c88)
   #30 0x000055d40be4a096 clang::driver::Compilation::ExecuteJobs(clang::dr=
iver::JobList const&, llvm::SmallVectorImpl<std::pair<int, clang::driver::C=
ommand const*>>&, bool) const (clang-24+0x4de7096)
   #31 0x000055d40be5cc4c clang::driver::Driver::ExecuteCompilation(clang::=
driver::Compilation&, llvm::SmallVectorImpl<std::pair<int, clang::driver::C=
ommand const*>>&) (clang-24+0x4df9c4c)
   #32 0x000055d408055fb6 clang_main(int, char**, llvm::ToolContext const&)=
 (clang-24+0xff2fb6)
   #33 0x000055d407fff16b main (clang-24+0xf9c16b)
   #34 0x00007f0bc61e9ca8 (/lib/x86_64-linux-gnu/libc.so.6+0x29ca8)
   #35 0x00007f0bc61e9d65 __libc_start_main (/lib/x86_64-linux-gnu/libc.so.=
6+0x29d65)
   #36 0x000055d408050d21 _start (clang-24+0xfedd21)
>> clang: error: clang frontend command failed due to signal (use -v to see=
 invocation)
   /bin/bash: line 1: 3618259 Segmentation fault      clang -Wp,-MMD,kernel=
/bpf/.verifier.o.d -nostdinc -Iarch/hexagon/include -I./arch/hexagon/includ=
e/generated -Iinclude -I./include -Iarch/hexagon/include/uapi -I./arch/hexa=
gon/include/generated/uapi -Iinclude/uapi -I./include/generated/uapi -inclu=
de include/linux/compiler-version.h -include include/linux/kconfig.h -inclu=
de include/linux/compiler_types.h -D__KERNEL__ --target=3Dhexagon-linux-mus=
l -fintegrated-as -Werror=3Dunknown-warning-option -Werror=3Dignored-optimi=
zation-argument -Werror=3Doption-ignored -Werror=3Dunused-command-line-argu=
ment -fmacro-prefix-map=3D=3D -Wundef -DKBUILD_EXTRA_WARN1 -fshort-wchar -f=
unsigned-char -fno-common -fno-PIE -fno-strict-aliasing -std=3Dgnu11 -fms-a=
nonymous-structs -Wno-gnu -Wno-microsoft-anon-tag -G0 -fno-short-enums -mlo=
ng-calls -ffixed-r19 -DTHREADINFO_REG=3Dr19 -D__linux__ -fno-delete-null-po=
inter-checks -O2 -fno-stack-protector -fno-omit-frame-pointer -fno-optimize=
-sibling-calls -ftrivial-auto-var-init=3Dpattern -fexperimental-late-parse-=
attributes -fdiagnostics-show-inlining-chain -fstrict-flex-arrays=3D3 -fno-=
strict-overflow -fno-stack-check -fno-builtin-wcslen -Wall -Wextra -Wundef =
-Werror=3Dimplicit-function-declaration -Werror=3Dimplicit-int -Werror=3Dre=
turn-type -Werror=3Dstrict-prototypes -Wno-format-security -Wno-trigraphs -=
Wno-frame-address -Wno-address-of-packed-member -Wmissing-declarations -Wmi=
ssing-prototypes -Wno-format-overflow-non-kprintf -Wno-format-truncation-no=
n-kprintf -Wno-default-const-init-unsafe -Wno-type-limits -Wno-pointer-sign=
 -Wcast-function-type -Wno-unterminated-string-initialization -Wimplicit-fa=
llthrough -Werror=3Ddate-time -Werror=3Dincompatible-pointer-types -Wenum-c=
onversion -Wunused -Wmissing-format-attribute -Wmissing-include-dirs -Wunus=
ed-const-variable -Wno-missing-field-initializers -Wno-shift-negative-value=
 -Wno-enum-enum-conversion -Wno-sign-compare -Wno-unused-parameter -g -gdwa=
rf-5 -fno-var-tracking -DRANDSTRUCT -frandomize-layout-seed-file=3D./script=
s/basic/randstruct.seed -fno-crash-diagnostics -Wno-error=3Dreturn-type -Wr=
eturn-type -funsigned-char -Wundef -falign-functions=3D64 -Ikernel/bpf -Ike=
rnel/bpf -DKBUILD_MODFILE=3D'"kernel/bpf/verifier"' -DKBUILD_BASENAME=3D'"v=
erifier"' -DKBUILD_MODNAME=3D'"verifier"' -D__KBUILD_MODNAME=3Dverifier -c =
-o kernel/bpf/verifier.o kernel/bpf/verifier.c

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
