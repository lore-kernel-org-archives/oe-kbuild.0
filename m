Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796563318;
	b=fAj5j/1P0Xm8Vom8UcH64aIXBzsNJkhKZBsYQQcE+MZEcTt2IdDSc9WQm/pvsq5BGkLu
	 O8bx3lRLtXwgXkD2jqEmRX46iXcsZDPj5ZtGdc5wTzCa+uLhmPIZcXpAJ4jIOogZ1esmn
	 0z6hOvCKtgWRGoDhNwGG3+09mgtOMCRkRNjsEFAGfEHf2sWROueXxO6leN/YZKuBxTfbF
	 X7ZGZsFegLN2BzQYumgJFF0HFP/tJFtdLvvuuGHiA3zhU7IV7MNAAPysgAIjQJhoRnoYd
	 veC5uGmt18/nqbxA+w48XO0ufJ342u9Ar/ldE7dAmESddPpTZpfSJecBmQmoUqobuaA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796563318;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=Uye31580QrA+UPaYppWd4UzRAxOCaATXNUBZEEU4HW4=;
	b=ujAns1Z463EEGrK9nWcYRMWQ2hoAYZDUBz+fsl1l1KBiVoLPnwj5IfsMM2gn0nGNQNpk
	 +ldH76n7Bz5OLFGwcTpRbtZAryaguLmjjN1OIjq58uKmhWvHEuegv1I45I1eF+34POYHr
	 X2bny1bNkkTLWrnRZagX2YmT0KA7qCDpHxoKQRVyGYxXDRqAWT3tOaJFU3rtvC1GAmTc5
	 PhYrXj31WefMmAg9Fk46Du3iL8Y7uhq00mSIWDUqd/KOxbcfxI1ADP6F1RWdMWXPklvei
	 iomdyTTD8vSy6TEmdcLkkcvGoMz+TQA/MN2PMFACpw8zxanLDU7ZLYhITO9VT2UVpbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="mwp+aHH/";
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D4CD1606A334
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 13:21:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D4CD1606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mwp+aHH/
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796563317; x=1828099317;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=Uye31580QrA+UPaYppWd4UzRAxOCaATXNUBZEEU4HW4=;
  b=mwp+aHH/uuZnlSU6oPGUzn6rwC7QxsovjJgpvxUfHOPpeKV0OVSs3tYQ
   KpvkrxO/H0dv0ZXCBuLwiQ1h7FrSOGaqOUPPo+baninphyQUmvWTOB/o1
   k2Fx8pXTcD3ymp0rO4jDn2Pws1hNZ8ipYORj4mtm31I/9Qb2cEtqdnQtG
   Aj9Mdas/dsM7hjBs3uhu3nYWVjIsGZk6MgeeB3KiAkq9td89PBavbj+sz
   4EKqsNjTZDpaxHxgBpJ9EIRFSro5iGsovPrGyGBnIYFEFUn6Mel/MrQ0T
   lAPJmTx9vJ6s82/Yf5xE760nYlFlgy92x7v4WcbCglAj2+TdfHa1SFzXq
   A==;
X-CSE-ConnectionGUID: rJ+k0BXuQ/is4ewGivCiYw==
X-CSE-MsgGUID: YrWpdZKIROCfvxZta+ACiQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5409626"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5409626"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 05:21:56 -0800
X-CSE-ConnectionGUID: 84RsOA5oRn6ZZQ1ZEnJ9hw==
X-CSE-MsgGUID: HVanEOFhTgusoieQvaZICQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14595471"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa008.fm.intel.com with ESMTP; 06 Dec 2026 05:21:55 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaCBc-00000001nsr-2mss;
	Sun, 06 Dec 2026 13:21:52 +0000
Date: Sun, 6 Dec 2026 21:20:56 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 4/8] drm/intel-display: introduce new kernel module for
 Intel display
Message-ID: <20261206211756.SM35to9G-lkp@intel.com>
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
Content-Disposition: inline

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <89d3ef4c53e7e69db6fc39f6a54631af4086c20b.1796304421.git.jani.nikula@intel.com>
References: <89d3ef4c53e7e69db6fc39f6a54631af4086c20b.1796304421.git.jani.nikula@intel.com>
TO: Jani Nikula <jani.nikula@intel.com>
TO: intel-gfx@lists.freedesktop.org
TO: intel-xe@lists.freedesktop.org
CC: jani.nikula@intel.com

Hi Jani,

kernel test robot noticed the following build errors:

[auto build test ERROR on 510efc2b4932f99250fd283990d633498e301ce2]

url:    https://github.com/intel-lab-lkp/linux/commits/Jani-Nikula/drm-xe-Enable-unclaimed-register-detection-on-xe-for-pre-LNL/20261203-153053
base:   510efc2b4932f99250fd283990d633498e301ce2
patch link:    https://lore.kernel.org/r/89d3ef4c53e7e69db6fc39f6a54631af4086c20b.1796304421.git.jani.nikula%40intel.com
patch subject: [PATCH 4/8] drm/intel-display: introduce new kernel module for Intel display
:::::: branch date: 3 days ago
:::::: commit date: 3 days ago
config: arc-allyesconfig (https://download.01.org/0day-ci/archive/20261206/20261206211756.SM35to9G-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261206/20261206211756.SM35to9G-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261206211756.SM35to9G-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from arch/arc/include/asm/io.h:234,
                    from include/linux/io.h:12,
                    from include/linux/irq.h:20,
                    from include/asm-generic/hardirq.h:17,
                    from ./arch/arc/include/generated/asm/hardirq.h:1,
                    from include/linux/hardirq.h:11,
                    from include/linux/interrupt.h:11,
                    from include/linux/pci.h:39,
                    from drivers/gpu/drm/i915/display/intel_vga.c:7:
   drivers/gpu/drm/i915/display/intel_vga.c: In function 'intel_vga_read':
>> include/asm-generic/io.h:576:14: error: call to '_inb' declared with attribute error: inb()) requires CONFIG_HAS_IOPORT
     576 | #define _inb _inb
   include/asm-generic/io.h:677:13: note: in expansion of macro '_inb'
     677 | #define inb _inb
         |             ^~~~
   drivers/gpu/drm/i915/display/intel_vga.c:167:24: note: in expansion of macro 'inb'
     167 |                 return inb(reg);
         |                        ^~~
   In function 'intel_vga_write',
       inlined from 'intel_vga_disable' at drivers/gpu/drm/i915/display/intel_vga.c:242:2:
>> include/asm-generic/io.h:630:15: error: call to '_outb' declared with attribute error: outb() requires CONFIG_HAS_IOPORT
     630 | #define _outb _outb
   include/asm-generic/io.h:689:14: note: in expansion of macro '_outb'
     689 | #define outb _outb
         |              ^~~~~
   drivers/gpu/drm/i915/display/intel_vga.c:175:17: note: in expansion of macro 'outb'
     175 |                 outb(val, reg);
         |                 ^~~~
   In function 'intel_vga_read',
       inlined from 'intel_vga_disable' at drivers/gpu/drm/i915/display/intel_vga.c:243:8:
>> include/asm-generic/io.h:576:14: error: call to '_inb' declared with attribute error: inb()) requires CONFIG_HAS_IOPORT
     576 | #define _inb _inb
   include/asm-generic/io.h:677:13: note: in expansion of macro '_inb'
     677 | #define inb _inb
         |             ^~~~
   drivers/gpu/drm/i915/display/intel_vga.c:167:24: note: in expansion of macro 'inb'
     167 |                 return inb(reg);
         |                        ^~~
   In function 'intel_vga_write',
       inlined from 'intel_vga_disable' at drivers/gpu/drm/i915/display/intel_vga.c:245:2:
>> include/asm-generic/io.h:630:15: error: call to '_outb' declared with attribute error: outb() requires CONFIG_HAS_IOPORT
     630 | #define _outb _outb
   include/asm-generic/io.h:689:14: note: in expansion of macro '_outb'
     689 | #define outb _outb
         |              ^~~~~
   drivers/gpu/drm/i915/display/intel_vga.c:175:17: note: in expansion of macro 'outb'
     175 |                 outb(val, reg);
         |                 ^~~~
   In function 'intel_vga_read',
       inlined from 'intel_vga_disable' at drivers/gpu/drm/i915/display/intel_vga.c:247:8:
>> include/asm-generic/io.h:576:14: error: call to '_inb' declared with attribute error: inb()) requires CONFIG_HAS_IOPORT
     576 | #define _inb _inb
   include/asm-generic/io.h:677:13: note: in expansion of macro '_inb'
     677 | #define inb _inb
         |             ^~~~
   drivers/gpu/drm/i915/display/intel_vga.c:167:24: note: in expansion of macro 'inb'
     167 |                 return inb(reg);
         |                        ^~~
   In function 'intel_vga_write',
       inlined from 'intel_vga_disable' at drivers/gpu/drm/i915/display/intel_vga.c:267:2:
>> include/asm-generic/io.h:630:15: error: call to '_outb' declared with attribute error: outb() requires CONFIG_HAS_IOPORT
     630 | #define _outb _outb
   include/asm-generic/io.h:689:14: note: in expansion of macro '_outb'
     689 | #define outb _outb
         |              ^~~~~
   drivers/gpu/drm/i915/display/intel_vga.c:175:17: note: in expansion of macro 'outb'
     175 |                 outb(val, reg);
         |                 ^~~~


vim +/_inb +576 include/asm-generic/io.h

3f7e212df82ca04 Arnd Bergmann   2009-05-13  568  
9216efafc52ff99 Thierry Reding  2014-10-01  569  /*
9216efafc52ff99 Thierry Reding  2014-10-01  570   * {in,out}{b,w,l}() access little endian I/O. {in,out}{b,w,l}_p() can be
9216efafc52ff99 Thierry Reding  2014-10-01  571   * implemented on hardware that needs an additional delay for I/O accesses to
9216efafc52ff99 Thierry Reding  2014-10-01  572   * take effect.
9216efafc52ff99 Thierry Reding  2014-10-01  573   */
9216efafc52ff99 Thierry Reding  2014-10-01  574  
f009c89df79abea John Garry      2020-03-28  575  #if !defined(inb) && !defined(_inb)
f009c89df79abea John Garry      2020-03-28 @576  #define _inb _inb
6f043e757445969 Niklas Schnelle 2024-10-24  577  #ifdef CONFIG_HAS_IOPORT
214ba3584b2e2c5 Stafford Horne  2020-07-26  578  static inline u8 _inb(unsigned long addr)
9216efafc52ff99 Thierry Reding  2014-10-01  579  {
87fe2d543f81730 Sinan Kaya      2018-04-05  580  	u8 val;
87fe2d543f81730 Sinan Kaya      2018-04-05  581  
87fe2d543f81730 Sinan Kaya      2018-04-05  582  	__io_pbr();
87fe2d543f81730 Sinan Kaya      2018-04-05  583  	val = __raw_readb(PCI_IOBASE + addr);
abbbbc83a210e95 Will Deacon     2019-02-22  584  	__io_par(val);
87fe2d543f81730 Sinan Kaya      2018-04-05  585  	return val;
9216efafc52ff99 Thierry Reding  2014-10-01  586  }
6f043e757445969 Niklas Schnelle 2024-10-24  587  #else
6f043e757445969 Niklas Schnelle 2024-10-24  588  u8 _inb(unsigned long addr)
6f043e757445969 Niklas Schnelle 2024-10-24  589  	__compiletime_error("inb()) requires CONFIG_HAS_IOPORT");
6f043e757445969 Niklas Schnelle 2024-10-24  590  #endif
9216efafc52ff99 Thierry Reding  2014-10-01  591  #endif
9216efafc52ff99 Thierry Reding  2014-10-01  592  
f009c89df79abea John Garry      2020-03-28  593  #if !defined(inw) && !defined(_inw)
f009c89df79abea John Garry      2020-03-28  594  #define _inw _inw
6f043e757445969 Niklas Schnelle 2024-10-24  595  #ifdef CONFIG_HAS_IOPORT
f009c89df79abea John Garry      2020-03-28  596  static inline u16 _inw(unsigned long addr)
9216efafc52ff99 Thierry Reding  2014-10-01  597  {
87fe2d543f81730 Sinan Kaya      2018-04-05  598  	u16 val;
87fe2d543f81730 Sinan Kaya      2018-04-05  599  
87fe2d543f81730 Sinan Kaya      2018-04-05  600  	__io_pbr();
c1d55d50139bea6 Stafford Horne  2020-07-29  601  	val = __le16_to_cpu((__le16 __force)__raw_readw(PCI_IOBASE + addr));
abbbbc83a210e95 Will Deacon     2019-02-22  602  	__io_par(val);
87fe2d543f81730 Sinan Kaya      2018-04-05  603  	return val;
9216efafc52ff99 Thierry Reding  2014-10-01  604  }
6f043e757445969 Niklas Schnelle 2024-10-24  605  #else
6f043e757445969 Niklas Schnelle 2024-10-24  606  u16 _inw(unsigned long addr)
6f043e757445969 Niklas Schnelle 2024-10-24  607  	__compiletime_error("inw() requires CONFIG_HAS_IOPORT");
6f043e757445969 Niklas Schnelle 2024-10-24  608  #endif
9216efafc52ff99 Thierry Reding  2014-10-01  609  #endif
9216efafc52ff99 Thierry Reding  2014-10-01  610  
f009c89df79abea John Garry      2020-03-28  611  #if !defined(inl) && !defined(_inl)
f009c89df79abea John Garry      2020-03-28  612  #define _inl _inl
6f043e757445969 Niklas Schnelle 2024-10-24  613  #ifdef CONFIG_HAS_IOPORT
214ba3584b2e2c5 Stafford Horne  2020-07-26  614  static inline u32 _inl(unsigned long addr)
9216efafc52ff99 Thierry Reding  2014-10-01  615  {
87fe2d543f81730 Sinan Kaya      2018-04-05  616  	u32 val;
87fe2d543f81730 Sinan Kaya      2018-04-05  617  
87fe2d543f81730 Sinan Kaya      2018-04-05  618  	__io_pbr();
c1d55d50139bea6 Stafford Horne  2020-07-29  619  	val = __le32_to_cpu((__le32 __force)__raw_readl(PCI_IOBASE + addr));
abbbbc83a210e95 Will Deacon     2019-02-22  620  	__io_par(val);
87fe2d543f81730 Sinan Kaya      2018-04-05  621  	return val;
9216efafc52ff99 Thierry Reding  2014-10-01  622  }
6f043e757445969 Niklas Schnelle 2024-10-24  623  #else
6f043e757445969 Niklas Schnelle 2024-10-24  624  u32 _inl(unsigned long addr)
6f043e757445969 Niklas Schnelle 2024-10-24  625  	__compiletime_error("inl() requires CONFIG_HAS_IOPORT");
6f043e757445969 Niklas Schnelle 2024-10-24  626  #endif
9216efafc52ff99 Thierry Reding  2014-10-01  627  #endif
9216efafc52ff99 Thierry Reding  2014-10-01  628  
f009c89df79abea John Garry      2020-03-28  629  #if !defined(outb) && !defined(_outb)
f009c89df79abea John Garry      2020-03-28 @630  #define _outb _outb
6f043e757445969 Niklas Schnelle 2024-10-24  631  #ifdef CONFIG_HAS_IOPORT
f009c89df79abea John Garry      2020-03-28  632  static inline void _outb(u8 value, unsigned long addr)
9216efafc52ff99 Thierry Reding  2014-10-01  633  {
a7851aa54c0cdd2 Sinan Kaya      2018-04-05  634  	__io_pbw();
a7851aa54c0cdd2 Sinan Kaya      2018-04-05  635  	__raw_writeb(value, PCI_IOBASE + addr);
a7851aa54c0cdd2 Sinan Kaya      2018-04-05  636  	__io_paw();
9216efafc52ff99 Thierry Reding  2014-10-01  637  }
6f043e757445969 Niklas Schnelle 2024-10-24  638  #else
6f043e757445969 Niklas Schnelle 2024-10-24  639  void _outb(u8 value, unsigned long addr)
6f043e757445969 Niklas Schnelle 2024-10-24  640  	__compiletime_error("outb() requires CONFIG_HAS_IOPORT");
6f043e757445969 Niklas Schnelle 2024-10-24  641  #endif
9216efafc52ff99 Thierry Reding  2014-10-01  642  #endif
9216efafc52ff99 Thierry Reding  2014-10-01  643  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
