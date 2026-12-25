Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798216734;
	b=II17fBb8MFgrdVLNyVcyKFYZcbQRgKgp94EhUmnrhAoDUtb66b5uXnBckKXHZIcHYtbK
	 XnsLmMo9bclaB8oRDFlRdbiKLt2kIY8O4Rkkn4i+PMhUwy6XfUk7WoQiWPdpww0F838Dd
	 hq3IBk97yyN1VR9DNpMfupoFoz2dv2Y2OsLopLOiPMgjmi1SeVyn0NGKEwwYn0ZNS9c/I
	 Dil3auSCW3PKHNf7VDOjcAgoxza78wVdEwea00prrus9AUytEiRMinnVLhLhJUJRSG0Ep
	 H+FTYUoa8eCSRmRB7AAo3f3A6+xkl24ddmP7Pj/U7yfaHfxs6JWk6YUqvH/k0UcTEkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798216734;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2lb14xLbYow/EcNIZJaWu9rJUWaZiv60JVl/zSirG8I=;
	b=WbK0Nw5WV9CKR1tatqic3kdDWd/ggeuXaG+1Ltpzus1sX9ONQtdSSJ/QoCTf9gQCd0Am
	 71azAg+EymFUZGn3WRPJapXEPQsYg9nM2U2VOt6R2EfFElpuD3RH6+LBCJHcVgwYilH7e
	 hEy/XcM/FPaRfbgi1DpKMXArLwuH7x6t8JB7IAG/0bMmMZMotbNoJGCMU/bncFRzyvUBR
	 mq03UNc4Stfn28C+lVG6P4vxUOWfnXgDVkTCCi1jYtgnf0enW/xd4shOoAGlCLG/aj9Za
	 3tdf7wT2jX0WMgBOPZnhzvIMOWnm0VZrO/DNpd8dMlgCz5r0nQoGhSTd+JW0oG+rqvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AojZkQ8T;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06129606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 25 Dec 2026 16:38:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06129606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AojZkQ8T
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798216733; x=1829752733;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=2lb14xLbYow/EcNIZJaWu9rJUWaZiv60JVl/zSirG8I=;
  b=AojZkQ8TXagrPP6ZLToIG4tUKR90nMHgesruUnTTYgY2QgI3XGgVpnp2
   VLHnETKZanMxoTgeve/RAQGQGk0F96NOKyi+JSTw0H6Jyofx0+IgZ9DSv
   y6f4xICoNncBo2dl55leL1pux4B3sNggYUw3O2H1EUXNAhqewPS1D9x9/
   tpG+agAv/MGTmdts4q7Z5LZDHAT2Oh4on5dBTRWBvUNLMiug0v4twrw4d
   BDmQF4fpzJpn+2YLDG09Aw4ie32gKToHMARVvozr87Yrd39DSX388khPD
   apH9FLaJ/y9Vx6cg4OpGp4OwzAZYQVrJGs31GpIX59qOn71DlRrDZrLYJ
   g==;
X-CSE-ConnectionGUID: xZRtuyY7Tq2AXUQWs7amww==
X-CSE-MsgGUID: mo5eeS9+QY6PGqsKsoaWLw==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7288013"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="7288013"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 08:38:52 -0800
X-CSE-ConnectionGUID: T1D5XYKgS++P5SAlQDgBsw==
X-CSE-MsgGUID: f2n/8D7mSFqsZamH3ndGog==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="20049811"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 25 Dec 2026 08:38:51 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh8Jd-000000002Ud-0E0b;
	Fri, 25 Dec 2026 16:38:49 +0000
Date: Fri, 25 Dec 2026 17:38:24 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [zen:7.4/zen-sauce 2/30] include/asm-generic/io.h:1209:55:
 error: performing pointer arithmetic on a null pointer has undefined behavior
Message-ID: <20261225173338.2RTM4H0B-lkp@intel.com>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

::::::=20
:::::: Manual check reason: "too many reports for this commit"
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: steven@liquorix.net

tree:   https://github.com/zen-kernel/zen-kernel 7.4/zen-sauce
head:   753a56fe8d8b703c2ab62468d1553dd569d18249
commit: de942230c8e81b3f7c20a8a5cf5221690685d344 [2/30] ZEN: Add VHBA driver
:::::: branch date: 14 hours ago
:::::: commit date: 14 hours ago
config: um-randconfig-r2107-20261225 (https://download.01.org/0day-ci/archi=
ve/20261225/20261225173338.2RTM4H0B-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5=
222e489298337fbb5876f8dcaf072c5cca)
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261225/20261225173338.2RTM4H0B-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261225173338.2RTM4H0B-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from drivers/scsi/vhba/vhba.c:27:
   In file included from include/linux/highmem.h:12:
   In file included from include/linux/hardirq.h:11:
   In file included from arch/um/include/asm/hardirq.h:24:
   In file included from include/linux/irq.h:20:
   In file included from include/linux/io.h:12:
   In file included from arch/um/include/asm/io.h:24:
>> include/asm-generic/io.h:1209:55: error: performing pointer arithmetic o=
n a null pointer has undefined behavior [-Werror,-Wnull-pointer-arithmetic]
    1209 |         return (port > MMIO_UPPER_LIMIT) ? NULL : PCI_IOBASE + p=
ort;
         |                                                   ~~~~~~~~~~ ^
   drivers/scsi/vhba/vhba.c:192:23: error: variable 'vhost' set but not use=
d [-Werror,-Wunused-but-set-variable]
     192 |     struct vhba_host *vhost;
         |                       ^
   2 errors generated.
--
   In file included from vhba.c:27:
   In file included from include/linux/highmem.h:12:
   In file included from include/linux/hardirq.h:11:
   In file included from arch/um/include/asm/hardirq.h:24:
   In file included from include/linux/irq.h:20:
   In file included from include/linux/io.h:12:
   In file included from arch/um/include/asm/io.h:24:
>> include/asm-generic/io.h:1209:55: error: performing pointer arithmetic o=
n a null pointer has undefined behavior [-Werror,-Wnull-pointer-arithmetic]
    1209 |         return (port > MMIO_UPPER_LIMIT) ? NULL : PCI_IOBASE + p=
ort;
         |                                                   ~~~~~~~~~~ ^
   vhba.c:192:23: error: variable 'vhost' set but not used [-Werror,-Wunuse=
d-but-set-variable]
     192 |     struct vhba_host *vhost;
         |                       ^
   2 errors generated.


vim +1209 include/asm-generic/io.h

7c566bb5e4d5fb0 Hector Martin    2021-02-11  1201 =20
ce816fa88cca083 Uwe Kleine-K=C3=B6nig 2014-04-07  1202  #ifdef CONFIG_HAS_I=
OPORT_MAP
3f7e212df82ca04 Arnd Bergmann    2009-05-13  1203  #ifndef CONFIG_GENERIC_I=
OMAP
9216efafc52ff99 Thierry Reding   2014-10-01  1204  #ifndef ioport_map
9216efafc52ff99 Thierry Reding   2014-10-01  1205  #define ioport_map iopor=
t_map
3f7e212df82ca04 Arnd Bergmann    2009-05-13  1206  static inline void __iom=
em *ioport_map(unsigned long port, unsigned int nr)
3f7e212df82ca04 Arnd Bergmann    2009-05-13  1207  {
500dd232449e7c0 Andrew Murray    2018-09-13  1208  	port &=3D IO_SPACE_LIMI=
T;
500dd232449e7c0 Andrew Murray    2018-09-13 @1209  	return (port > MMIO_UPP=
ER_LIMIT) ? NULL : PCI_IOBASE + port;
3f7e212df82ca04 Arnd Bergmann    2009-05-13  1210  }
316e8d79a0959c3 Linus Torvalds   2021-09-19  1211  #define ARCH_HAS_GENERIC=
_IOPORT_MAP
9216efafc52ff99 Thierry Reding   2014-10-01  1212  #endif
3f7e212df82ca04 Arnd Bergmann    2009-05-13  1213 =20

:::::: The code at line 1209 was first introduced by commit
:::::: 500dd232449e7c07500e713dc6970aa713f8e4f1 asm-generic: io: Fix ioport=
_map() for !CONFIG_GENERIC_IOMAP && CONFIG_INDIRECT_PIO

:::::: TO: Andrew Murray <andrew.murray@arm.com>
:::::: CC: Will Deacon <will.deacon@arm.com>

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
