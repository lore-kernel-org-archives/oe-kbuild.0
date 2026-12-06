Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556537;
	b=2MxPCyw5vyWj3dTHIbu1uKiUasrVdebIEsNUovYTUhOyfbC/zrdeTetjyCafNdj68qVo
	 SMyP68LhJvnCB0hfnAbdKrNTHEEaGEu+aJPJmTrmI6Eh5Unh9+xWmh1lOQ/EjM5aoyLD2
	 RNtijugpFMWj1x6VVnbhsg/dUGEamkAtF3TWV8YKRL1/JDaUk6Fai9q0HFiLlWFrOMIqb
	 lMgk+BCRUzBA8Lx99keqGvbIiktt+U3AFDA1wKnAgGW0WDQZUE0kir4nJrfRUuIXylCN2
	 3W3tZiRG6RVq8+6NMkiCXH528LaR0sHrpscOwCKCTOfkfETamQcME6JjRA7TUHwaibw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556537;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=SCrawZl6hrAY9kBk14B96kzfwztR3GzDV2GkJ2J3QIE=;
	b=F153JbtZ73icQEBUSAHDCFiwFa0Jfkvu4JaQzfv/ZfRM7SF+r9Bva3IZfd+xaZtQxCXf
	 XQ+WLqFn9icTGtxErQJBoMn48SSCdrfMFu6RXGpupp2UEEPbr9iSlB/Uk4+hsQOhSlKiF
	 NvBkwdr0G5syflW0tASMO02Wl1jeL1/f+QAJyu50D51xK+4uFY3NxjS4NgQV7Wxy6F5I6
	 7yDGvU2NJIytrSeyBVNOF0JDCSJUp/loxG5kfw8fijpTjcK4hooC2j1pM1yf6Qkspq/Jt
	 nku9DSMDC6vcE75j3iJ65QA+l0c+CzL/YYpBccZEDqUtUNc47bXC4Rea1lXqogQo99w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UaR4g2iy;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 072A4606A335
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:28:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 072A4606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UaR4g2iy
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556537; x=1828092537;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=SCrawZl6hrAY9kBk14B96kzfwztR3GzDV2GkJ2J3QIE=;
  b=UaR4g2iy/bLELZPGIXAGIBVBE3Jl3KNX0m30AGHVa7UxHAxfffDmilJy
   lV70xB4HfCbeKZ3N4Mk/sRLCPUnaksF/HjOjojlJaUEkBdCbWJHr4bQuC
   wfZsnvI21QWOzUZ7JClt/sxcKBA6sbEruNrREySwvyvGBD3EXrmhNk1i9
   dPCOj2ayU2wFp7F7A1XM02qQydr74mKJi8mnIV1LxYxIOhSy3ne77znU3
   w25iYrHskizHF5+HJfG2xjc2fJl4GTCF8OUhIAZz7HvAOBbJP8dUrZYpv
   qxeB/iOSQExLDz5J8qUlGhkg368RgHtKzPo6+ojF9rM5NVkpctUTH2TH3
   w==;
X-CSE-ConnectionGUID: zoAk8VrlQbGN41qNY5vRYQ==
X-CSE-MsgGUID: daWn9RFRSRGea+bwlL66iA==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5498692"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5498692"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:28:55 -0800
X-CSE-ConnectionGUID: dlGz6s4+SauFDAhZ9eBfSQ==
X-CSE-MsgGUID: Z7rYNvgWQh6HGq4vM4FKDQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14804094"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 06 Dec 2026 03:28:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAQG-000000004vc-0rxC;
	Sun, 06 Dec 2026 11:28:52 +0000
Date: Sun, 06 Dec 2026 12:28:46 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [btrfs:pr/1630 10/110] clang: error: clang frontend command
 failed with exit code 139 (use -v to see invocation)
Message-ID: <20261205104558.KLrvJAVy-lkp@intel.com>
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

TO: Qu Wenruo <wqu@suse.com>
CC: David Sterba <dsterba@suse.com>
CC: Johannes Thumshirn <johannes.thumshirn@wdc.com>

tree:   https://github.com/btrfs/linux.git pr/1630
head:   14c2fa7e3ddfa035a7c1521050bd8d94c3d37f05
commit: 0ada640dbab83fd4f65f85845262d8f8eaaf84c3 [10/110] btrfs: reduce the=
 width of num_stripes and sub_stripes
:::::: branch date: 12 hours ago
:::::: commit date: 5 days ago
config: powerpc-randconfig-2002-20261205 (https://download.01.org/0day-ci/a=
rchive/20261205/20261205104558.KLrvJAVy-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f022=
7cb60147a26a1eeb4fb06e3b505e9c7261)
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261205/20261205104558.KLrvJAVy-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205104558.KLrvJAVy-lkp@intel.com/

All errors (new ones prefixed by >>):

   PLEASE submit a bug report to https://github.com/llvm/llvm-project/issue=
s/ and include the crash backtrace, preprocessed source, and associated run=
 script.
   Stack dump:
   0.	Program arguments: clang -Wp,-MMD,fs/btrfs/.scrub.o.d -nostdinc -Iarc=
h/powerpc/include -I./arch/powerpc/include/generated -Iinclude -I./include =
-Iarch/powerpc/include/uapi -I./arch/powerpc/include/generated/uapi -Iinclu=
de/uapi -I./include/generated/uapi -include include/linux/compiler-version.=
h -include include/linux/kconfig.h -include include/linux/compiler_types.h =
-D__KERNEL__ --target=3Dpowerpc64le-linux-gnu -fintegrated-as -Werror=3Dunk=
nown-warning-option -Werror=3Dignored-optimization-argument -Werror=3Doptio=
n-ignored -Werror=3Dunused-command-line-argument -mbig-endian -m32 -I arch/=
powerpc -DHAVE_AS_ATHIGH=3D1 -fmacro-prefix-map=3D=3D -Wundef -DKBUILD_EXTR=
A_WARN1 -fshort-wchar -funsigned-char -fno-common -fno-PIE -fno-strict-alia=
sing -std=3Dgnu11 -fms-extensions -Wno-gnu -Wno-microsoft-anon-tag -msoft-f=
loat -mcpu=3DG4 -mno-prefixed -mno-pcrel -mno-altivec -mno-vsx -mno-mma -mn=
o-spe -fno-asynchronous-unwind-tables -mbig-endian -fno-delete-null-pointer=
-checks -O2 -fstack-protector-strong -fomit-frame-pointer -falign-functions=
=3D4 -fstrict-flex-arrays=3D3 -fno-strict-overflow -fno-stack-check -fno-bu=
iltin-wcslen -Wall -Wextra -Wundef -Werror=3Dimplicit-function-declaration =
-Werror=3Dimplicit-int -Werror=3Dreturn-type -Werror=3Dstrict-prototypes -W=
no-format-security -Wno-trigraphs -Wno-frame-address -Wno-address-of-packed=
-member -Wmissing-declarations -Wmissing-prototypes -Wframe-larger-than=3D8=
192 -Wno-format-overflow-non-kprintf -Wno-format-truncation-non-kprintf -Wn=
o-type-limits -Wno-pointer-sign -Wcast-function-type -Wimplicit-fallthrough=
 -Werror=3Ddate-time -Werror=3Dincompatible-pointer-types -Wenum-conversion=
 -Wunused -Wmissing-format-attribute -Wmissing-include-dirs -Wunused-const-=
variable -Wno-missing-field-initializers -Wno-shift-negative-value -Wno-enu=
m-enum-conversion -Wno-sign-compare -Wno-unused-parameter -fno-crash-diagno=
stics -Wno-error=3Dreturn-type -Wreturn-type -funsigned-char -Wundef -falig=
n-functions=3D64 -mstack-protector-guard=3Dtls -mstack-protector-guard-reg=
=3Dr2 -mstack-protector-guard-offset=3D1256 -Wextra -Wunused -Wno-unused-pa=
rameter -Wmissing-declarations -Wmissing-format-attribute -Wmissing-prototy=
pes -Wold-style-definition -Wmissing-include-dirs -Wunused-but-set-variable=
 -Wunused-const-variable -Wno-missing-field-initializers -Wno-sign-compare =
-Wno-shift-negative-value -fsanitize=3Dkernel-address -mllvm -asan-mapping-=
offset=3D0xe0000000 -mllvm -asan-instrumentation-with-call-threshold=3D1000=
0 -mllvm -asan-stack=3D0 -mllvm -asan-globals=3D1 -mllvm -asan-kernel-mem-i=
ntrinsic-prefix=3D1 -fdebug-info-for-profiling -mllvm -enable-fs-discrimina=
tor=3Dtrue -mllvm -improved-fs-discriminator=3Dtrue -gmlt -Ifs/btrfs -Ifs/b=
trfs -DMODULE -DKBUILD_BASENAME=3D\"scrub\" -DKBUILD_MODNAME=3D\"btrfs\" -D=
__KBUILD_MODNAME=3Dbtrfs -c -o fs/btrfs/scrub.o fs/btrfs/scrub.c
   1.	<eof> parser at end of file
   2.	Code generation
   3.	Running pass 'Function Pass Manager' on module 'fs/btrfs/scrub.c'.
   4.	Running pass 'Greedy Register Allocator' on function '@scrub_stripe'
    #0 0x000055a3eb17ddfb llvm::sys::PrintStackTrace(llvm::raw_ostream&, in=
t) (clang-20+0x3d3edfb)
    #1 0x000055a3eb17bd94 llvm::sys::CleanupOnSignal(unsigned long) (clang-=
20+0x3d3cd94)
    #2 0x000055a3eb0cc1d8 CrashRecoverySignalHandler(int) CrashRecoveryCont=
ext.cpp:0:0
    #3 0x00007fa380083d70 (/lib/x86_64-linux-gnu/libc.so.6+0x3fd70)
    #4 0x000055a3ea907537 (anonymous namespace)::HoistSpillHelper::getVisit=
Orders(llvm::MachineBasicBlock*, llvm::SmallPtrSet<llvm::MachineInstr*, 16u=
>&, llvm::SmallVectorImpl<llvm::DomTreeNodeBase<llvm::MachineBasicBlock>*>&=
, llvm::SmallVectorImpl<llvm::MachineInstr*>&, llvm::DenseMap<llvm::DomTree=
NodeBase<llvm::MachineBasicBlock>*, unsigned int, llvm::DenseMapInfo<llvm::=
DomTreeNodeBase<llvm::MachineBasicBlock>*, void>, llvm::detail::DenseMapPai=
r<llvm::DomTreeNodeBase<llvm::MachineBasicBlock>*, unsigned int>>&, llvm::D=
enseMap<llvm::DomTreeNodeBase<llvm::MachineBasicBlock>*, llvm::MachineInstr=
*, llvm::DenseMapInfo<llvm::DomTreeNodeBase<llvm::MachineBasicBlock>*, void=
>, llvm::detail::DenseMapPair<llvm::DomTreeNodeBase<llvm::MachineBasicBlock=
>*, llvm::MachineInstr*>>&) InlineSpiller.cpp:0:0
    #5 0x000055a3ea9083bd (anonymous namespace)::HoistSpillHelper::runHoist=
Spills(llvm::LiveInterval&, llvm::VNInfo&, llvm::SmallPtrSet<llvm::MachineI=
nstr*, 16u>&, llvm::SmallVectorImpl<llvm::MachineInstr*>&, llvm::DenseMap<l=
lvm::MachineBasicBlock*, unsigned int, llvm::DenseMapInfo<llvm::MachineBasi=
cBlock*, void>, llvm::detail::DenseMapPair<llvm::MachineBasicBlock*, unsign=
ed int>>&) InlineSpiller.cpp:0:0
    #6 0x000055a3ea910271 (anonymous namespace)::HoistSpillHelper::hoistAll=
Spills() InlineSpiller.cpp:0:0
    #7 0x000055a3ea96a0dc llvm::RegAllocBase::postOptimization() (clang-20+=
0x352b0dc)
    #8 0x000055a3ea745495 llvm::RAGreedy::runOnMachineFunction(llvm::Machin=
eFunction&) (clang-20+0x3306495)
    #9 0x000055a3ea5aab06 llvm::MachineFunctionPass::runOnFunction(llvm::Fu=
nction&) (.part.0) MachineFunctionPass.cpp:0:0
   #10 0x000055a3eab003c9 llvm::FPPassManager::runOnFunction(llvm::Function=
&) (clang-20+0x36c13c9)
   #11 0x000055a3eab0057c llvm::FPPassManager::runOnModule(llvm::Module&) (=
clang-20+0x36c157c)
   #12 0x000055a3eaaff78c llvm::legacy::PassManagerImpl::run(llvm::Module&)=
 (clang-20+0x36c078c)
   #13 0x000055a3eb41621f clang::emitBackendOutput(clang::CompilerInstance&=
, clang::CodeGenOptions&, llvm::StringRef, llvm::Module*, clang::BackendAct=
ion, llvm::IntrusiveRefCntPtr<llvm::vfs::FileSystem>, std::unique_ptr<llvm:=
:raw_pwrite_stream, std::default_delete<llvm::raw_pwrite_stream>>, clang::B=
ackendConsumer*) (clang-20+0x3fd721f)
   #14 0x000055a3eba6dcc0 clang::BackendConsumer::HandleTranslationUnit(cla=
ng::ASTContext&) (clang-20+0x462ecc0)
   #15 0x000055a3ed44a8ec clang::ParseAST(clang::Sema&, bool, bool) (clang-=
20+0x600b8ec)
   #16 0x000055a3ebd53fd1 clang::FrontendAction::Execute() (clang-20+0x4914=
fd1)
   #17 0x000055a3ebcc962b clang::CompilerInstance::ExecuteAction(clang::Fro=
ntendAction&) (clang-20+0x488a62b)
   #18 0x000055a3ebe21ae7 clang::ExecuteCompilerInvocation(clang::CompilerI=
nstance*) (clang-20+0x49e2ae7)
   #19 0x000055a3e848e0c0 cc1_main(llvm::ArrayRef<char const*>, char const*=
, void*) (clang-20+0x104f0c0)
   #20 0x000055a3e8486d1a ExecuteCC1Tool(llvm::SmallVectorImpl<char const*>=
&, llvm::ToolContext const&) driver.cpp:0:0
   #21 0x000055a3ebaba959 void llvm::function_ref<void ()>::callback_fn<cla=
ng::driver::CC1Command::Execute(llvm::ArrayRef<std::optional<llvm::StringRe=
f>>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocato=
r<char>>*, bool*) const::'lambda'()>(long) Job.cpp:0:0
   #22 0x000055a3eb0cc5a3 llvm::CrashRecoveryContext::RunSafely(llvm::funct=
ion_ref<void ()>) (clang-20+0x3c8d5a3)
   #23 0x000055a3ebabace9 clang::driver::CC1Command::Execute(llvm::ArrayRef=
<std::optional<llvm::StringRef>>, std::__cxx11::basic_string<char, std::cha=
r_traits<char>, std::allocator<char>>*, bool*) const (.part.0) Job.cpp:0:0
   #24 0x000055a3eba7f31c clang::driver::Compilation::ExecuteCommand(clang:=
:driver::Command const&, clang::driver::Command const*&, bool) const (clang=
-20+0x464031c)
   #25 0x000055a3eba80319 clang::driver::Compilation::ExecuteJobs(clang::dr=
iver::JobList const&, llvm::SmallVectorImpl<std::pair<int, clang::driver::C=
ommand const*>>&, bool) const (clang-20+0x4641319)
   #26 0x000055a3eba9303c clang::driver::Driver::ExecuteCompilation(clang::=
driver::Compilation&, llvm::SmallVectorImpl<std::pair<int, clang::driver::C=
ommand const*>>&) (clang-20+0x465403c)
   #27 0x000055a3e848b01e clang_main(int, char**, llvm::ToolContext const&)=
 (clang-20+0x104c01e)
   #28 0x000055a3e8357503 main (clang-20+0xf18503)
   #29 0x00007fa38006dca8 (/lib/x86_64-linux-gnu/libc.so.6+0x29ca8)
   #30 0x00007fa38006dd65 __libc_start_main (/lib/x86_64-linux-gnu/libc.so.=
6+0x29d65)
   #31 0x000055a3e8486511 _start (clang-20+0x1047511)
>> clang: error: clang frontend command failed with exit code 139 (use -v t=
o see invocation)
--
   PLEASE submit a bug report to https://github.com/llvm/llvm-project/issue=
s/ and include the crash backtrace, preprocessed source, and associated run=
 script.
   Stack dump:
   0.	Program arguments: clang -Wp,-MMD,./.scrub.o.d -nostdinc -Iarch/power=
pc/include -Iarch/powerpc/include/generated -Iinclude -Iinclude -Iarch/powe=
rpc/include/uapi -Iarch/powerpc/include/generated/uapi -Iinclude/uapi -Iinc=
lude/generated/uapi -include include/linux/compiler-version.h -include incl=
ude/linux/kconfig.h -include include/linux/compiler_types.h -D__KERNEL__ --=
target=3Dpowerpc64le-linux-gnu -fintegrated-as -Werror=3Dunknown-warning-op=
tion -Werror=3Dignored-optimization-argument -Werror=3Doption-ignored -Werr=
or=3Dunused-command-line-argument -mbig-endian -m32 -I arch/powerpc -DHAVE_=
AS_ATHIGH=3D1 -Wundef -DKBUILD_EXTRA_WARN1 -fshort-wchar -funsigned-char -f=
no-common -fno-PIE -fno-strict-aliasing -std=3Dgnu11 -fms-extensions -Wno-g=
nu -Wno-microsoft-anon-tag -msoft-float -mcpu=3DG4 -mno-prefixed -mno-pcrel=
 -mno-altivec -mno-vsx -mno-mma -mno-spe -fno-asynchronous-unwind-tables -m=
big-endian -fno-delete-null-pointer-checks -O2 -fstack-protector-strong -fo=
mit-frame-pointer -falign-functions=3D4 -fstrict-flex-arrays=3D3 -fno-stric=
t-overflow -fno-stack-check -fno-builtin-wcslen -Wall -Wextra -Wundef -Werr=
or=3Dimplicit-function-declaration -Werror=3Dimplicit-int -Werror=3Dreturn-=
type -Werror=3Dstrict-prototypes -Wno-format-security -Wno-trigraphs -Wno-f=
rame-address -Wno-address-of-packed-member -Wmissing-declarations -Wmissing=
-prototypes -Wframe-larger-than=3D8192 -Wno-format-overflow-non-kprintf -Wn=
o-format-truncation-non-kprintf -Wno-type-limits -Wno-pointer-sign -Wcast-f=
unction-type -Wimplicit-fallthrough -Werror=3Ddate-time -Werror=3Dincompati=
ble-pointer-types -Wenum-conversion -Wunused -Wmissing-format-attribute -Wm=
issing-include-dirs -Wunused-const-variable -Wno-missing-field-initializers=
 -Wno-shift-negative-value -Wno-enum-enum-conversion -Wno-sign-compare -Wno=
-unused-parameter -fno-crash-diagnostics -Wno-error=3Dreturn-type -Wreturn-=
type -funsigned-char -Wundef -falign-functions=3D64 -mstack-protector-guard=
=3Dtls -mstack-protector-guard-reg=3Dr2 -mstack-protector-guard-offset=3D12=
56 -Wextra -Wunused -Wno-unused-parameter -Wmissing-declarations -Wmissing-=
format-attribute -Wmissing-prototypes -Wold-style-definition -Wmissing-incl=
ude-dirs -Wunused-but-set-variable -Wunused-const-variable -Wno-missing-fie=
ld-initializers -Wno-sign-compare -Wno-shift-negative-value -fsanitize=3Dke=
rnel-address -mllvm -asan-mapping-offset=3D0xe0000000 -mllvm -asan-instrume=
ntation-with-call-threshold=3D10000 -mllvm -asan-stack=3D0 -mllvm -asan-glo=
bals=3D1 -mllvm -asan-kernel-mem-intrinsic-prefix=3D1 -fdebug-info-for-prof=
iling -mllvm -enable-fs-discriminator=3Dtrue -mllvm -improved-fs-discrimina=
tor=3Dtrue -gmlt -DMODULE -DKBUILD_BASENAME=3D\"scrub\" -DKBUILD_MODNAME=3D\=
"btrfs\" -D__KBUILD_MODNAME=3Dbtrfs -c -o scrub.o scrub.c
   1.	<eof> parser at end of file
   2.	Code generation
   3.	Running pass 'Function Pass Manager' on module 'scrub.c'.
   4.	Running pass 'Greedy Register Allocator' on function '@scrub_stripe'
    #0 0x000055f5e7af6dfb llvm::sys::PrintStackTrace(llvm::raw_ostream&, in=
t) (clang-20+0x3d3edfb)
    #1 0x000055f5e7af4d94 llvm::sys::CleanupOnSignal(unsigned long) (clang-=
20+0x3d3cd94)
    #2 0x000055f5e7a451d8 CrashRecoverySignalHandler(int) CrashRecoveryCont=
ext.cpp:0:0
    #3 0x00007f0b9c8f3d70 (/lib/x86_64-linux-gnu/libc.so.6+0x3fd70)
    #4 0x000055f5e7280537 (anonymous namespace)::HoistSpillHelper::getVisit=
Orders(llvm::MachineBasicBlock*, llvm::SmallPtrSet<llvm::MachineInstr*, 16u=
>&, llvm::SmallVectorImpl<llvm::DomTreeNodeBase<llvm::MachineBasicBlock>*>&=
, llvm::SmallVectorImpl<llvm::MachineInstr*>&, llvm::DenseMap<llvm::DomTree=
NodeBase<llvm::MachineBasicBlock>*, unsigned int, llvm::DenseMapInfo<llvm::=
DomTreeNodeBase<llvm::MachineBasicBlock>*, void>, llvm::detail::DenseMapPai=
r<llvm::DomTreeNodeBase<llvm::MachineBasicBlock>*, unsigned int>>&, llvm::D=
enseMap<llvm::DomTreeNodeBase<llvm::MachineBasicBlock>*, llvm::MachineInstr=
*, llvm::DenseMapInfo<llvm::DomTreeNodeBase<llvm::MachineBasicBlock>*, void=
>, llvm::detail::DenseMapPair<llvm::DomTreeNodeBase<llvm::MachineBasicBlock=
>*, llvm::MachineInstr*>>&) InlineSpiller.cpp:0:0
    #5 0x000055f5e72813bd (anonymous namespace)::HoistSpillHelper::runHoist=
Spills(llvm::LiveInterval&, llvm::VNInfo&, llvm::SmallPtrSet<llvm::MachineI=
nstr*, 16u>&, llvm::SmallVectorImpl<llvm::MachineInstr*>&, llvm::DenseMap<l=
lvm::MachineBasicBlock*, unsigned int, llvm::DenseMapInfo<llvm::MachineBasi=
cBlock*, void>, llvm::detail::DenseMapPair<llvm::MachineBasicBlock*, unsign=
ed int>>&) InlineSpiller.cpp:0:0
    #6 0x000055f5e7289271 (anonymous namespace)::HoistSpillHelper::hoistAll=
Spills() InlineSpiller.cpp:0:0
    #7 0x000055f5e72e30dc llvm::RegAllocBase::postOptimization() (clang-20+=
0x352b0dc)
    #8 0x000055f5e70be495 llvm::RAGreedy::runOnMachineFunction(llvm::Machin=
eFunction&) (clang-20+0x3306495)
    #9 0x000055f5e6f23b06 llvm::MachineFunctionPass::runOnFunction(llvm::Fu=
nction&) (.part.0) MachineFunctionPass.cpp:0:0
   #10 0x000055f5e74793c9 llvm::FPPassManager::runOnFunction(llvm::Function=
&) (clang-20+0x36c13c9)
   #11 0x000055f5e747957c llvm::FPPassManager::runOnModule(llvm::Module&) (=
clang-20+0x36c157c)
   #12 0x000055f5e747878c llvm::legacy::PassManagerImpl::run(llvm::Module&)=
 (clang-20+0x36c078c)
   #13 0x000055f5e7d8f21f clang::emitBackendOutput(clang::CompilerInstance&=
, clang::CodeGenOptions&, llvm::StringRef, llvm::Module*, clang::BackendAct=
ion, llvm::IntrusiveRefCntPtr<llvm::vfs::FileSystem>, std::unique_ptr<llvm:=
:raw_pwrite_stream, std::default_delete<llvm::raw_pwrite_stream>>, clang::B=
ackendConsumer*) (clang-20+0x3fd721f)
   #14 0x000055f5e83e6cc0 clang::BackendConsumer::HandleTranslationUnit(cla=
ng::ASTContext&) (clang-20+0x462ecc0)
   #15 0x000055f5e9dc38ec clang::ParseAST(clang::Sema&, bool, bool) (clang-=
20+0x600b8ec)
   #16 0x000055f5e86ccfd1 clang::FrontendAction::Execute() (clang-20+0x4914=
fd1)
   #17 0x000055f5e864262b clang::CompilerInstance::ExecuteAction(clang::Fro=
ntendAction&) (clang-20+0x488a62b)
   #18 0x000055f5e879aae7 clang::ExecuteCompilerInvocation(clang::CompilerI=
nstance*) (clang-20+0x49e2ae7)
   #19 0x000055f5e4e070c0 cc1_main(llvm::ArrayRef<char const*>, char const*=
, void*) (clang-20+0x104f0c0)
   #20 0x000055f5e4dffd1a ExecuteCC1Tool(llvm::SmallVectorImpl<char const*>=
&, llvm::ToolContext const&) driver.cpp:0:0
   #21 0x000055f5e8433959 void llvm::function_ref<void ()>::callback_fn<cla=
ng::driver::CC1Command::Execute(llvm::ArrayRef<std::optional<llvm::StringRe=
f>>, std::__cxx11::basic_string<char, std::char_traits<char>, std::allocato=
r<char>>*, bool*) const::'lambda'()>(long) Job.cpp:0:0
   #22 0x000055f5e7a455a3 llvm::CrashRecoveryContext::RunSafely(llvm::funct=
ion_ref<void ()>) (clang-20+0x3c8d5a3)
   #23 0x000055f5e8433ce9 clang::driver::CC1Command::Execute(llvm::ArrayRef=
<std::optional<llvm::StringRef>>, std::__cxx11::basic_string<char, std::cha=
r_traits<char>, std::allocator<char>>*, bool*) const (.part.0) Job.cpp:0:0
   #24 0x000055f5e83f831c clang::driver::Compilation::ExecuteCommand(clang:=
:driver::Command const&, clang::driver::Command const*&, bool) const (clang=
-20+0x464031c)
   #25 0x000055f5e83f9319 clang::driver::Compilation::ExecuteJobs(clang::dr=
iver::JobList const&, llvm::SmallVectorImpl<std::pair<int, clang::driver::C=
ommand const*>>&, bool) const (clang-20+0x4641319)
   #26 0x000055f5e840c03c clang::driver::Driver::ExecuteCompilation(clang::=
driver::Compilation&, llvm::SmallVectorImpl<std::pair<int, clang::driver::C=
ommand const*>>&) (clang-20+0x465403c)
   #27 0x000055f5e4e0401e clang_main(int, char**, llvm::ToolContext const&)=
 (clang-20+0x104c01e)
   #28 0x000055f5e4cd0503 main (clang-20+0xf18503)
   #29 0x00007f0b9c8ddca8 (/lib/x86_64-linux-gnu/libc.so.6+0x29ca8)
   #30 0x00007f0b9c8ddd65 __libc_start_main (/lib/x86_64-linux-gnu/libc.so.=
6+0x29d65)
   #31 0x000055f5e4dff511 _start (clang-20+0x1047511)
>> clang: error: clang frontend command failed with exit code 139 (use -v t=
o see invocation)

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
