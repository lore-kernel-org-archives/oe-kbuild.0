Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796353060;
	b=VtJPsvGJ+hlfei08ntyByh1kAZuc26hwZYkHbJoHMAcGZzP/pGX8v4JJen7gd2gKSTDh
	 Kns+5XbcA1h1p5oBm2Iiftkag9NTS2XG0SQw0ViO2fqtXDhj5oV/9aIwvI4lleXRzHkKB
	 F8FQe8i5gAQO0PrJMhPn3rF8xAIGlX26Zz/VQycQK2VeGEuNDIHzpbU2rBYJ/Aa/FP9gM
	 Skx0adISTZekC9VnoUOMmG+4I6x97mlLOjOzfQkoFbFTPQoLTDpIj007BkGAwIBOUHwD6
	 z/yBTvnRXSFWRjo7nHpeBARjWwR94L7IVFk4nfjgfbwNJFDlM0dqsDVZlGmq4vnCpkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796353060;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=MFlrQ3JCPr/03QkXCZYBCWaPN5yiXJfOTqESiCOL9is=;
	b=Z6kNu7qJNRzmboIDwPeG8lWgs2eK4UYWWbdctTXpHRE4sRxU1yPR3jxduyb7+OBP7Ezl
	 wzP4rzhgwCrXVJQy9dVx6/nQD1elh+Xs5VmjYio72auNBNjZ+qn3AlX3fi6IPirPA9sYs
	 w0Z0Cr0dvgG+RH06Uu5pWO8mboKN/6uoyS93Bbc8Z0Yy6KWvuamn4aC66SqJtHjaAZGyh
	 CZh2Z8qCM+CXCuyhzv4JmhuOcOk/Dal7rV3onf/Dxm2p6zi/a4u/cVlAY8L1sl2Wz1N63
	 JCfEkBKIUSDTFBjVKNL72dw/WDvjQ4ibwyoCtvcBF+CnYOKOxQO8eFuyoc8k0AZMjxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DBfFdHP8;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 596C3606A322
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 02:57:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 596C3606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=DBfFdHP8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796353060; x=1827889060;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=MFlrQ3JCPr/03QkXCZYBCWaPN5yiXJfOTqESiCOL9is=;
  b=DBfFdHP8gkzbdkjPMJsJt4fEDZe760m1aBE3fJwGrjkvgURDPQe8oOOw
   /ga74sjYJVN6E62xsa4KS8TGGx4xVuEpnpUbn6l5Ye4k6QVUqqUobTF98
   aQ47ty+e3s86H/lGIy2hlc6Iie0C949isSQKqXWUJuNiEZsVFY6a9pP9y
   qSJDe0PQlBkBUFehh1y9k0Gysf7FqoYC6JTkOEwf1GJE5DsJ+UxDbWrOK
   Nh8KiazhHtCF1OBFW18Q9Fcixff3nilzYDuLHoZHYo+efS5EQUBOBVkL0
   d8KbBGM7N/wc6zu9RZhvtn6bPuUgaDk9biEO2su4LH015AQdkIrbdAgZL
   w==;
X-CSE-ConnectionGUID: g+PZvGHASdm5DzeAuedRZQ==
X-CSE-MsgGUID: 5UG1L5qjS1e3VjDfufcpDA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5228870"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5228870"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 18:57:39 -0800
X-CSE-ConnectionGUID: QETzb4XlThW09vPtrI6Nbg==
X-CSE-MsgGUID: Ln6z5zLzR3uJrsMv0j4l1g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14000198"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 03 Dec 2026 18:57:38 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZJUN-0000000049I-20Ca;
	Fri, 04 Dec 2026 02:57:35 +0000
Date: Fri, 04 Dec 2026 03:57:02 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: /bin/bash: line 1: 1933671 Killed                  clang
 -Wp,-MMD,drivers/net/ethernet/intel/ice/.ice_common.o.d -nostdinc
 -Iarch/um/include -I./arch/um/include/generated -Iinclude -I./include
 -Iarch/um/include/uapi -I./arch/um/include/generated/uapi -Iin...
Message-ID: <20261204034927.xVISvzRz-lkp@intel.com>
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
TO: Tiwei Bie <tiwei.btw@antgroup.com>
CC: Johannes Berg <johannes.berg@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git =
master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: a0e2cb6a90634f3dc80f16e882a683ee5761b0b0 um: Add VFIO-based virtual=
 PCI driver
date:   1 year, 7 months ago
:::::: branch date: 10 hours ago
:::::: commit date: 1 year, 7 months ago
config: um-randconfig-2000-20261201 (https://download.01.org/0day-ci/archiv=
e/20261204/20261204034927.xVISvzRz-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 600970=
8b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261204/20261204034927.xVISvzRz-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Fixes: a0e2cb6a9063 ("um: Add VFIO-based virtual PCI driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204034927.xVISvzRz-lkp@intel.com/

Note: functions only called from assembly code should be annotated with the=
 asmlinkage attribute
All errors (new ones prefixed by >>):

   In file included from drivers/net/ethernet/intel/ice/ice_common.c:4:
   In file included from drivers/net/ethernet/intel/ice/ice_common.h:9:
   In file included from drivers/net/ethernet/intel/ice/ice.h:12:
   In file included from include/linux/netdevice.h:38:
   In file included from include/net/net_namespace.h:43:
   In file included from include/linux/skbuff.h:17:
   In file included from include/linux/bvec.h:10:
   In file included from include/linux/highmem.h:12:
   In file included from include/linux/hardirq.h:11:
   In file included from arch/um/include/asm/hardirq.h:5:
   In file included from include/asm-generic/hardirq.h:17:
   In file included from include/linux/irq.h:20:
   In file included from include/linux/io.h:12:
   In file included from arch/um/include/asm/io.h:24:
   include/asm-generic/io.h:549:31: warning: performing pointer arithmetic =
on a null pointer has undefined behavior [-Wnull-pointer-arithmetic]
     549 |         val =3D __raw_readb(PCI_IOBASE + addr);
         |                           ~~~~~~~~~~ ^
   include/asm-generic/io.h:567:61: warning: performing pointer arithmetic =
on a null pointer has undefined behavior [-Wnull-pointer-arithmetic]
     567 |         val =3D __le16_to_cpu((__le16 __force)__raw_readw(PCI_IO=
BASE + addr));
         |                                                         ~~~~~~~~=
~~ ^
   include/uapi/linux/byteorder/little_endian.h:37:51: note: expanded from =
macro '__le16_to_cpu'
      37 | #define __le16_to_cpu(x) ((__force __u16)(__le16)(x))
         |                                                   ^
   In file included from drivers/net/ethernet/intel/ice/ice_common.c:4:
   In file included from drivers/net/ethernet/intel/ice/ice_common.h:9:
   In file included from drivers/net/ethernet/intel/ice/ice.h:12:
   In file included from include/linux/netdevice.h:38:
   In file included from include/net/net_namespace.h:43:
   In file included from include/linux/skbuff.h:17:
   In file included from include/linux/bvec.h:10:
   In file included from include/linux/highmem.h:12:
   In file included from include/linux/hardirq.h:11:
   In file included from arch/um/include/asm/hardirq.h:5:
   In file included from include/asm-generic/hardirq.h:17:
   In file included from include/linux/irq.h:20:
   In file included from include/linux/io.h:12:
   In file included from arch/um/include/asm/io.h:24:
   include/asm-generic/io.h:585:61: warning: performing pointer arithmetic =
on a null pointer has undefined behavior [-Wnull-pointer-arithmetic]
     585 |         val =3D __le32_to_cpu((__le32 __force)__raw_readl(PCI_IO=
BASE + addr));
         |                                                         ~~~~~~~~=
~~ ^
   include/uapi/linux/byteorder/little_endian.h:35:51: note: expanded from =
macro '__le32_to_cpu'
      35 | #define __le32_to_cpu(x) ((__force __u32)(__le32)(x))
         |                                                   ^
   In file included from drivers/net/ethernet/intel/ice/ice_common.c:4:
   In file included from drivers/net/ethernet/intel/ice/ice_common.h:9:
   In file included from drivers/net/ethernet/intel/ice/ice.h:12:
   In file included from include/linux/netdevice.h:38:
   In file included from include/net/net_namespace.h:43:
   In file included from include/linux/skbuff.h:17:
   In file included from include/linux/bvec.h:10:
   In file included from include/linux/highmem.h:12:
   In file included from include/linux/hardirq.h:11:
   In file included from arch/um/include/asm/hardirq.h:5:
   In file included from include/asm-generic/hardirq.h:17:
   In file included from include/linux/irq.h:20:
   In file included from include/linux/io.h:12:
   In file included from arch/um/include/asm/io.h:24:
   include/asm-generic/io.h:601:33: warning: performing pointer arithmetic =
on a null pointer has undefined behavior [-Wnull-pointer-arithmetic]
     601 |         __raw_writeb(value, PCI_IOBASE + addr);
         |                             ~~~~~~~~~~ ^
   include/asm-generic/io.h:616:59: warning: performing pointer arithmetic =
on a null pointer has undefined behavior [-Wnull-pointer-arithmetic]
     616 |         __raw_writew((u16 __force)cpu_to_le16(value), PCI_IOBASE=
 + addr);
         |                                                       ~~~~~~~~~~=
 ^
   include/asm-generic/io.h:631:59: warning: performing pointer arithmetic =
on a null pointer has undefined behavior [-Wnull-pointer-arithmetic]
     631 |         __raw_writel((u32 __force)cpu_to_le32(value), PCI_IOBASE=
 + addr);
         |                                                       ~~~~~~~~~~=
 ^
   include/asm-generic/io.h:724:20: warning: performing pointer arithmetic =
on a null pointer has undefined behavior [-Wnull-pointer-arithmetic]
     724 |         readsb(PCI_IOBASE + addr, buffer, count);
         |                ~~~~~~~~~~ ^
   include/asm-generic/io.h:737:20: warning: performing pointer arithmetic =
on a null pointer has undefined behavior [-Wnull-pointer-arithmetic]
     737 |         readsw(PCI_IOBASE + addr, buffer, count);
         |                ~~~~~~~~~~ ^
   include/asm-generic/io.h:750:20: warning: performing pointer arithmetic =
on a null pointer has undefined behavior [-Wnull-pointer-arithmetic]
     750 |         readsl(PCI_IOBASE + addr, buffer, count);
         |                ~~~~~~~~~~ ^
   include/asm-generic/io.h:764:21: warning: performing pointer arithmetic =
on a null pointer has undefined behavior [-Wnull-pointer-arithmetic]
     764 |         writesb(PCI_IOBASE + addr, buffer, count);
         |                 ~~~~~~~~~~ ^
   include/asm-generic/io.h:778:21: warning: performing pointer arithmetic =
on a null pointer has undefined behavior [-Wnull-pointer-arithmetic]
     778 |         writesw(PCI_IOBASE + addr, buffer, count);
         |                 ~~~~~~~~~~ ^
   include/asm-generic/io.h:792:21: warning: performing pointer arithmetic =
on a null pointer has undefined behavior [-Wnull-pointer-arithmetic]
     792 |         writesl(PCI_IOBASE + addr, buffer, count);
         |                 ~~~~~~~~~~ ^
>> /bin/bash: line 1: 1933671 Killed                  clang -Wp,-MMD,driver=
s/net/ethernet/intel/ice/.ice_common.o.d -nostdinc -Iarch/um/include -I./ar=
ch/um/include/generated -Iinclude -I./include -Iarch/um/include/uapi -I./ar=
ch/um/include/generated/uapi -Iinclude/uapi -I./include/generated/uapi -inc=
lude include/linux/compiler-version.h -include include/linux/kconfig.h -inc=
lude include/linux/compiler_types.h -D__KERNEL__ --target=3Dx86_64-linux-gn=
u -fintegrated-as -Werror=3Dunknown-warning-option -Werror=3Dignored-optimi=
zation-argument -Werror=3Doption-ignored -Werror=3Dunused-command-line-argu=
ment -m64 -Iarch/x86/um -Iarch/x86/include -Iarch/x86/include/uapi -I./arch=
/x86/include/generated -I./arch/x86/include/generated/uapi -ffile-prefix-ma=
p=3D=3D -Wundef -DKBUILD_EXTRA_WARN1 -std=3Dgnu11 -fshort-wchar -funsigned-=
char -fno-common -fno-PIE -fno-strict-aliasing -mcmodel=3Dlarge -mno-sse -m=
no-mmx -mno-sse2 -mno-3dnow -mno-avx -fno-builtin -m64 -fprofile-instr-gene=
rate -fcoverage-mapping -D__arch_um__ -Iarch/um/include/shared -Iarch/x86/u=
m/shared -Iarch/um/include/shared/skas -Dvmap=3Dkernel_vmap -Dlongjmp=3Dker=
nel_longjmp -Dsetjmp=3Dkernel_setjmp -Din6addr_loopback=3Dkernel_in6addr_lo=
opback -Din6addr_any=3Dkernel_in6addr_any -Dstrrchr=3Dkernel_strrchr -D__cl=
ose_range=3Dkernel__close_range -D_LARGEFILE64_SOURCE -Derrno=3Dkernel_errn=
o -Dsigprocmask=3Dkernel_sigprocmask -Dmktime=3Dkernel_mktime -fno-delete-n=
ull-pointer-checks -Os -fno-stack-protector -fomit-frame-pointer -ftrivial-=
auto-var-init=3Dzero -fno-stack-clash-protection -fno-lto -flto=3Dthin -fsp=
lit-lto-unit -fvisibility=3Dhidden -fstrict-flex-arrays=3D3 -fno-strict-ove=
rflow -fno-stack-check -fno-builtin-wcslen -Wall -Wextra -Wundef -Werror=3Di=
mplicit-function-declaration -Werror=3Dimplicit-int -Werror=3Dreturn-type -=
Werror=3Dstrict-prototypes -Wno-format-security -Wno-trigraphs -Wno-frame-a=
ddress -Wno-address-of-packed-member -Wmissing-declarations -Wmissing-proto=
types -Wno-gnu -Wvla -Wno-pointer-sign -Wcast-function-type -Wimplicit-fall=
through -Werror=3Ddate-time -Werror=3Dincompatible-pointer-types -Wenum-con=
version -Wunused -Wmissing-format-attribute -Wmissing-include-dirs -Wunused=
-const-variable -Wno-missing-field-initializers -Wno-type-limits -Wno-shift=
-negative-value -Wno-enum-enum-conversion -Wno-sign-compare -Wno-unused-par=
ameter -gsplit-dwarf -g -gdwarf-4 -fno-var-tracking -gz=3Dzlib -fno-crash-d=
iagnostics -Wno-error=3Dreturn-type -Wreturn-type -funsigned-char -Wundef -=
falign-functions=3D64 -Idrivers/net/ethernet/intel/ice -Idrivers/net/ethern=
et/intel/ice -Idrivers/net/ethernet/intel/ice -DKBUILD_MODFILE=3D'"drivers/=
net/ethernet/intel/ice/ice"' -DKBUILD_BASENAME=3D'"ice_common"' -DKBUILD_MO=
DNAME=3D'"ice"' -D__KBUILD_MODNAME=3Dkmod_ice -c -o drivers/net/ethernet/in=
tel/ice/ice_common.o drivers/net/ethernet/intel/ice/ice_common.c

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
