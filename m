Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796314751;
	b=GvgEmauIjtF/1ryqhroYjpMcoQ3alXhC+feJruTABn3SVEUw1nVmJaTAJeqq1wBhQ+71
	 r+gcVtOMFCi9UtHHArr5RF9ZKvZSUVmJgtWROT5OwKSzhL19aujpQMGuhJAxCG+WPybxF
	 0ml5FRUqePFFpv4PXjjBwqpnMdHnN8GmsxktrEByCa+Jzdwa4+a5su8NokIpt97l9MNhv
	 cNOLPhiURoMT1a9K9wIDx0G1yQIPUTXwYXXS/Ls5ujhkBxvE+vSG+WYLa6SiT/A9JeZxk
	 ZAcj0JodtflhVXnKyQpmbzu5jij+oVMC3DwCvFi7lkPZFS65rJ0TJUd7YSLse6mkkhg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796314751;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=Yf3M5coqbyJ1vLLqV5QjmNdjY42igHm4upvizYMR85k=;
	b=4VGMsB5mgpkyaAw2JOLZNboMfHTkOQWI5qz7vNa3j80p9njUzXTx8gw4YY6DIAyhKiu9
	 v+n6JGku7abJDHCTJy0s7y2Ve2G1ViFz+YAjd4vik1Bpndlg+G042kd4XviZdn1AInB2x
	 nQGNcrcnQapZ2F9D0jThQxJt8invOw6DvwiF3tFxqrpLOYUVjNdVVCdU65gNcco+Qua5v
	 bwP6E/5IeJUcoPTFq/8q6k53pxwES4/Nwg7vsv9Mzx3yiSf8BKI38lQmculKTz7u2SLtD
	 gnVN7OCcaikamfs0CkVxgO0pKxGs6ZHYkd8m9nZSykHJVGenc46tiA1G3dbIVpx49Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i182TNA2;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D1FA1606A32D
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 16:19:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D1FA1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=i182TNA2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796314751; x=1827850751;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=Yf3M5coqbyJ1vLLqV5QjmNdjY42igHm4upvizYMR85k=;
  b=i182TNA2jSUXLqX6tQz0KbzuqW2Swz+75VPzrxZHIlm8ws8ZthdZoM+X
   2mQwhCIhoaA0RCMyeuTnEKU/UlpOpVhns7eK+tJEO3e1Z39WO32SsuTKl
   ZrLEX4ZbaqmmRQ4Luyqxela3SoyvLiH8OIVF4jCs61IzMCc7UI5fsfmFo
   5dCuFh+akUyOVtlw/82QtI0JFMyWU1J+Svhd8bD2AtETiuTU9ZpmlxR3j
   naO8iL5dc4vPqHe6jQ2lbVdVHb+HrkZ+v2j/FA58G8YasnyNeWGUK5rXF
   O0kMzzNX8tE9F2TmDvNjoJTml5DKjDw3D4AGaRcVmRuhhhJL1NDQ+Pb4u
   w==;
X-CSE-ConnectionGUID: GpvT0WLoQAu3YYInvqhnjQ==
X-CSE-MsgGUID: fZl56q8lRCGIDQXnXREC6A==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5291367"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5291367"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:19:10 -0800
X-CSE-ConnectionGUID: locnpBqwRN+ob9Tv15c7qQ==
X-CSE-MsgGUID: kAZx9fyST3mi42EqPjK4Hg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13646976"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 03 Dec 2026 08:19:09 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ9WV-000000003p4-1K6S;
	Thu, 03 Dec 2026 16:19:07 +0000
Date: Thu, 03 Dec 2026 17:18:42 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: /bin/bash: line 1: 678191 Killed                  clang
 -Wp,-MMD,lib/.packing_test.o.d -nostdinc -Iarch/um/include
 -I./arch/um/include/generated -Iinclude -I./include -Iarch/um/include/uapi
 -I./arch/um/include/generated/uapi -Iinclude/uapi -I./include/gen...
Message-ID: <20261203171430.H0J0kXKd-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: Vladimir Oltean <vladimir.oltean@nxp.com>
CC: Jakub Kicinski <kuba@kernel.org>
CC: Jacob Keller <jacob.e.keller@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 41d7ea30494cc0dde3e124a75ce0add93f988ba9 lib: packing: add pack_fie=
lds() and unpack_fields()
date:   2 years ago
:::::: branch date: 15 hours ago
:::::: commit date: 2 years ago
config: um-randconfig-2000-20261201 (https://download.01.org/0day-ci/archiv=
e/20261203/20261203171430.H0J0kXKd-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 600970=
8b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261203/20261203171430.H0J0kXKd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: 41d7ea30494c ("lib: packing: add pack_fields() and unpack_fields()=
")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203171430.H0J0kXKd-lkp@intel.com/

Note: functions only called from assembly code should be annotated with the=
 asmlinkage attribute
All errors (new ones prefixed by >>):

>> /bin/bash: line 1: 678191 Killed                  clang -Wp,-MMD,lib/.pa=
cking_test.o.d -nostdinc -Iarch/um/include -I./arch/um/include/generated -I=
include -I./include -Iarch/um/include/uapi -I./arch/um/include/generated/ua=
pi -Iinclude/uapi -I./include/generated/uapi -include include/linux/compile=
r-version.h -include include/linux/kconfig.h -include include/linux/compile=
r_types.h -D__KERNEL__ --target=3Dx86_64-linux-gnu -fintegrated-as -Werror=
=3Dunknown-warning-option -Werror=3Dignored-optimization-argument -Werror=
=3Doption-ignored -Werror=3Dunused-command-line-argument -m64 -Iarch/x86/um=
 -Iarch/x86/include -Iarch/x86/include/uapi -I./arch/x86/include/generated =
-I./arch/x86/include/generated/uapi -fmacro-prefix-map=3D=3D -Wundef -DKBUI=
LD_EXTRA_WARN1 -std=3Dgnu11 -fshort-wchar -funsigned-char -fno-common -fno-=
PIE -fno-strict-aliasing -mcmodel=3Dlarge -mno-sse -mno-mmx -mno-sse2 -mno-=
3dnow -mno-avx -fno-builtin -m64 -fprofile-instr-generate -fcoverage-mappin=
g -D__arch_um__ -Iarch/um/include/shared -Iarch/x86/um/shared -Iarch/um/inc=
lude/shared/skas -Dvmap=3Dkernel_vmap -Dlongjmp=3Dkernel_longjmp -Dsetjmp=
=3Dkernel_setjmp -Din6addr_loopback=3Dkernel_in6addr_loopback -Din6addr_any=
=3Dkernel_in6addr_any -Dstrrchr=3Dkernel_strrchr -D__close_range=3Dkernel__=
close_range -D_LARGEFILE64_SOURCE -Derrno=3Dkernel_errno -Dsigprocmask=3Dke=
rnel_sigprocmask -Dmktime=3Dkernel_mktime -fno-delete-null-pointer-checks -=
Os -fno-stack-protector -fomit-frame-pointer -ftrivial-auto-var-init=3Dzero=
 -fno-stack-clash-protection -fno-lto -flto=3Dthin -fsplit-lto-unit -fvisib=
ility=3Dhidden -fstrict-flex-arrays=3D3 -fno-strict-overflow -fno-stack-che=
ck -Wall -Wundef -Werror=3Dimplicit-function-declaration -Werror=3Dimplicit=
-int -Werror=3Dreturn-type -Werror=3Dstrict-prototypes -Wno-format-security=
 -Wno-trigraphs -Wno-frame-address -Wno-address-of-packed-member -Wmissing-=
declarations -Wmissing-prototypes -Wno-gnu -Wvla -Wno-pointer-sign -Wcast-f=
unction-type -Wimplicit-fallthrough -Werror=3Ddate-time -Werror=3Dincompati=
ble-pointer-types -Wenum-conversion -Wextra -Wunused -Wmissing-format-attri=
bute -Wmissing-include-dirs -Wunused-const-variable -Wno-missing-field-init=
ializers -Wno-type-limits -Wno-shift-negative-value -Wno-sign-compare -Wno-=
unused-parameter -gsplit-dwarf -g -gdwarf-4 -fno-var-tracking -gz=3Dzlib -f=
no-crash-diagnostics -Wno-error=3Dreturn-type -Wreturn-type -funsigned-char=
 -Wundef -falign-functions=3D64 -Ilib -Ilib -DKBUILD_MODFILE=3D'"lib/packin=
g_test"' -DKBUILD_BASENAME=3D'"packing_test"' -DKBUILD_MODNAME=3D'"packing_=
test"' -D__KBUILD_MODNAME=3Dkmod_packing_test -c -o lib/packing_test.o lib/=
packing_test.c

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
