Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464502;
	b=zmJwe8//o1VgFj/KVpyV68rzyvtT7r6pmf3Q+w57F8xhbNdIdASz+I7gKo+lhXLCWaRi
	 1ike+9yy2S9U8YMSaXSJvQxnw6zwkABdR43bvsjLJdUfW+hLjH1WvvLXYwaw9Q8a8IT3q
	 Akooh+rvHOyw9pIFX2gW7CsaBD64yTGpOWMHKNfE7e2bhgoj/oWibQayXaGwCEkFUDi4x
	 yNSIkAxXEpnArAnyVTaPBlJfl02co7sBLMWNsGbGMiObBo7KgF2Mskqn1fuxo3oK48I2+
	 CuyC5S1tmnSY3s2GCJf5jZyyCIDuHoFPFP05Gr9App1u6OWHdnehDcW6Wtpz/z8FXXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464502;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=V+dbcXWD3NKVj05Y9+rdbWb5yNjS/HQxOb87NRaNz/I=;
	b=rr/2Xs6TLZAI2RowYO48N2hil7z1dC9mx/gVaw2EIdQSfLyks30VXMoPMy2oV6/x2PrD
	 EwPmElrc+oplyPIA+pgFHCi8j9ag6a5Zeu6j+ROnscdy0VXOQgmRgu7AWAfT+0n7GsEKO
	 7aVB4ytAQ6PSmKBCOeOw1hW+EsiGKEz57SmtPwMDalb+sb234fQd0z+xYiN2NuvB9s7IC
	 OF+3r443Vd9RW7VlYtEsSWtDVCAmYwzBVaQBbDdlR1XgtLXy2/YeVrODn5m8rbmcy9p6P
	 RkREJoPYTK6TnUrf7NjCGWDc7LQHQbzOSuZ7UdAyMoSf8tgionbG8vbOtkeOeIkTd/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aaYXogH6;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 338DF606A337
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 338DF606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aaYXogH6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464503; x=1828000503;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=V+dbcXWD3NKVj05Y9+rdbWb5yNjS/HQxOb87NRaNz/I=;
  b=aaYXogH61LaJu9KwuKJ76BDgq0djqAh06XV7M/UYcSSS7GtVic1MQxSb
   r5L5eb1Q2vvs0Wdnf5iyAZfcMke5cNCj8nei1jGQ41W5TQhHrZddeW1nR
   AlcURVEFCKl5ORuboSFWUeDRAKH1IUZDmY+keMp91avX0kyYvhEA20g46
   emL/54+AtylVaK+psQNgp9kbzpSsk5Ek7z/WuAPLIwTW66jnQFnPOTDHr
   lvD/oECimQqQ2yx927YeNnPhHy4AnrDrOIakmXRKK6RGtNbTZdIYYqLtl
   QykToissBnCtqUzOcNoPgO/IsgVrdYfD8eveVeI913B8UVF+aqjHlbdzy
   A==;
X-CSE-ConnectionGUID: TSW50Ih5SH6mcT39/KeBTQ==
X-CSE-MsgGUID: qOMSo59EReWOFJT7/iHv1w==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5357556"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5357556"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:55:00 -0800
X-CSE-ConnectionGUID: rl9bJSWeSVel0HC/lbrXtw==
X-CSE-MsgGUID: scjDUftoQ221/u0aZ8yIdg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14059108"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 05 Dec 2026 01:54:59 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmTo-00000001m15-2juI;
	Sat, 05 Dec 2026 09:54:56 +0000
Date: Sat, 05 Dec 2026 17:54:51 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [bcain:hexagon 66/102] /bin/bash: line 1: 384952 Killed
                  clang -Wp,-MMD,lib/tests/.fortify_kunit.o.d -nostdinc
 -Iarch/hexagon/include -I./arch/hexagon/include/generated -Iinclude
 -I./include -Iarch/hexagon/include/uapi
 -I./arch/hexagon/include/generated/uapi -Ii...
Message-ID: <20261204170933.lyHUKCqJ-lkp@intel.com>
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
:::::: Manual check reason: "possibly OOM-killed compiler subprocess, not a=
 real build error"
::::::=20

BCC: lkp@intel.com
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
TO: Brian Cain <brian.cain@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/bcain/linux.git hex=
agon
head:   759b718a4cefd3c5659c620e673e1b19ebff9b12
commit: 002bb01a4d1c050617d52a6f3e6c7ae417d68ec7 [66/102] hexagon: add KASA=
N support
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: hexagon-allmodconfig (https://download.01.org/0day-ci/archive/20261=
204/20261204170933.lyHUKCqJ-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 63b=
30c97f6082ebf34b31bdd81bb50df7672b67b)
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261204/20261204170933.lyHUKCqJ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204170933.lyHUKCqJ-lkp@intel.com/

Note: functions only called from assembly code should be annotated with the=
 asmlinkage attribute
All errors (new ones prefixed by >>):

>> /bin/bash: line 1: 384952 Killed                  clang -Wp,-MMD,lib/tes=
ts/.fortify_kunit.o.d -nostdinc -Iarch/hexagon/include -I./arch/hexagon/inc=
lude/generated -Iinclude -I./include -Iarch/hexagon/include/uapi -I./arch/h=
exagon/include/generated/uapi -Iinclude/uapi -I./include/generated/uapi -in=
clude include/linux/compiler-version.h -include include/linux/kconfig.h -in=
clude include/linux/compiler_types.h -D__KERNEL__ --target=3Dhexagon-linux-=
musl -fintegrated-as -Werror=3Dunknown-warning-option -Werror=3Dignored-opt=
imization-argument -Werror=3Doption-ignored -Werror=3Dunused-command-line-a=
rgument -fmacro-prefix-map=3D=3D -Wundef -DKBUILD_EXTRA_WARN1 -fshort-wchar=
 -funsigned-char -fno-common -fno-PIE -fno-strict-aliasing -std=3Dgnu11 -fm=
s-anonymous-structs -Wno-gnu -Wno-microsoft-anon-tag -G0 -mllvm --disable-p=
acketizer -mllvm -disable-nvjump -fno-short-enums -mlong-calls -ffixed-r19 =
-DTHREADINFO_REG=3Dr19 -D__linux__ -fno-delete-null-pointer-checks -O2 -fno=
-stack-protector -fno-omit-frame-pointer -fno-optimize-sibling-calls -ftriv=
ial-auto-var-init=3Dpattern -falloc-token-max=3D16 -fexperimental-late-pars=
e-attributes -fdiagnostics-show-inlining-chain -fsanitize=3Dkcfi -fsanitize=
-cfi-icall-experimental-normalize-integers -fstrict-flex-arrays=3D3 -fno-st=
rict-overflow -fno-stack-check -fno-builtin-wcslen -Wall -Wextra -Wundef -W=
error=3Dimplicit-function-declaration -Werror=3Dimplicit-int -Werror=3Dretu=
rn-type -Werror=3Dstrict-prototypes -Wno-format-security -Wno-trigraphs -Wn=
o-frame-address -Wno-address-of-packed-member -Wmissing-declarations -Wmiss=
ing-prototypes -Wframe-larger-than=3D1280 -Wno-format-overflow-non-kprintf =
-Wno-format-truncation-non-kprintf -Wno-default-const-init-unsafe -Wno-type=
-limits -Wno-pointer-sign -Wcast-function-type -Wno-unterminated-string-ini=
tialization -Wimplicit-fallthrough -Werror=3Ddate-time -Werror=3Dincompatib=
le-pointer-types -Wenum-conversion -Wunused -Wmissing-format-attribute -Wmi=
ssing-include-dirs -Wunused-const-variable -Wno-missing-field-initializers =
-Wno-shift-negative-value -Wno-enum-enum-conversion -Wno-sign-compare -Wno-=
unused-parameter -DRANDSTRUCT -frandomize-layout-seed-file=3D./scripts/basi=
c/randstruct.seed -fno-crash-diagnostics -Wno-error=3Dreturn-type -Wreturn-=
type -funsigned-char -Wundef -falign-functions=3D64 -Wno-unsequenced -Wno-s=
tringop-overread -fsanitize=3Dkernel-address -mllvm -asan-mapping-offset=3D0=
xde400000 -mllvm -asan-instrumentation-with-call-threshold=3D10000 -mllvm -=
asan-stack=3D0 -mllvm -asan-globals=3D1 -mllvm -asan-kernel-mem-intrinsic-p=
refix=3D1 -fsanitize=3Darray-bounds -fsanitize=3Dshift -fsanitize=3Dunreach=
able -fsanitize=3Dbool -fsanitize=3Denum -fdebug-info-for-profiling -mllvm =
-enable-fs-discriminator=3Dtrue -mllvm -improved-fs-discriminator=3Dtrue -g=
mlt -Ilib/tests -Ilib/tests -DMODULE -mlong-calls -DKBUILD_BASENAME=3D'"for=
tify_kunit"' -DKBUILD_MODNAME=3D'"fortify_kunit"' -D__KBUILD_MODNAME=3Dfort=
ify_kunit -c -o lib/tests/fortify_kunit.o lib/tests/fortify_kunit.c

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
