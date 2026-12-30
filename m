Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798675123;
	b=XLVWnln6JsJAsRXUQrNft2Voqo2tWL9pbsd0NE79+nVo9PvPSfMLIthWnY7l0oM0x+64
	 iIJ2nAz2jpMaymYAX8X7QuEz6Uh32BibNVCOR5YTCotalj1xC2G2cesv6C3dUif/brcdJ
	 gDNnw66G17db6OFpoYzxHkl9AYMxgkKcVHhIIgSKundpcRv0xMsLd02YKiG1OSnDiokRd
	 j1onhIT5I7odfM0djl/uGgIvjsULM7jgQSdSTlBF4JUZGpEtll3JhvJZ3+49Vh39SrIiu
	 jrs/vYc7HUe4rsxyJIGLxwYYR7S8+9F7wrVyJKp0a0xqU0cdtYDUUNlj3Tx4nzvClmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798675123;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=UOgVxysLLXU8N36DmqwA0va7rnQwXpBlOVobNF1MbVs=;
	b=sgvi4YbMYrypcLifeYSZSUu/qzLTZrI1oqTC7d2qUp5jQw0FLP+vRBWDEi53pUtf3lPs
	 8m2d8UkY/rXnlWf44TKYQKy33+0aljwOqoHMbxumjJiITh2oGlMJ9lhpuaQvf+92X07X1
	 V6W/j67X49CQm7BxnUpWFh1huZbII4yg6gbJv4+3cvvTITnKcXR8ArzJxLKOioMeb6Fwm
	 xAa4yeYSjchsyPQF+C6ShPCODAiiq1lPRvEn1gVbPBdA+RISolNMJrL9hkoMDfHRINv0P
	 rQN/gt+8ylqE/YHiVlf2IrDH2mBUoDcWO2rBYzhbLzu7AFztBe6+tcyUwFSmhEJ6liA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q4VUmzES;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 231F2606A31F
	for <oe-kbuild@lists.linux.dev>; Wed, 30 Dec 2026 23:58:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 231F2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q4VUmzES
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798675123; x=1830211123;
  h=date:from:to:cc:subject:message-id;
  bh=UOgVxysLLXU8N36DmqwA0va7rnQwXpBlOVobNF1MbVs=;
  b=Q4VUmzESsJl5SwDtnkaC/6wyK22eiyAK8cvZ57owcgiKeBU7yxoCuXbE
   5gJyQWvHaxmex6icqQSPnD3Pv115wo9ycLDrpXZAQhFZW35iGqvf2Hbwd
   nylZgjC4o5w1TOfy4+1AlBbxulXC6EBTLg7fjUfoXRhSiu2bOlgz6b+h+
   RPoIn5jUfDg+HquK3CzUOkQM4ceMvHPk4fTpNPyafSoffRGqOVOB+jPaA
   jwl9pHgvnxT4m4cj9AsDWHHC39Anti7SJc/pyP/NfUwUCmRYOWFWHlmRz
   3PR6x2avPs+eI4mCI8Ov9yN8fxiz1e1hOpkYZ9aa1iuV0WNzMWl1JmfIJ
   w==;
X-CSE-ConnectionGUID: KKkhQQc5T/eSpEKZ+sPE8Q==
X-CSE-MsgGUID: zKa9eNDRQMWT25ikhEcAeA==
X-IronPort-AV: E=McAfee;i="6800,10657,12011"; a="7564405"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7564405"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 15:58:42 -0800
X-CSE-ConnectionGUID: zrTB19jCSi+PdERbagEYEQ==
X-CSE-MsgGUID: 2cJr2INmT8SpGG0vIx4Bvw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="21085470"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 30 Dec 2026 15:58:40 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xj3Yz-00000000099-2l6r;
	Wed, 30 Dec 2026 23:58:37 +0000
Date: Thu, 31 Dec 2026 00:58:12 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 20/24534]
 arch/openrisc/include/asm/page.h:50:24: error: request for member 'pgd' in
 something not a structure or union
Message-ID: <20261231004752.UK62ZRoq-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: "Matthew Wilcox (Oracle)" <willy@infradead.org>

Hi Matthew,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   7fb701e686ca2395cb196a473617499557d0e56c
commit: 2854902575ac6d6cfa97e1bf0f134b718d65b16b [20/24534] drm: Remove pagemap from ttm_tt.h header
:::::: branch date: 32 hours ago
:::::: commit date: 4 months ago
config: openrisc-randconfig-2002-20261230 (https://download.01.org/0day-ci/archive/20261231/20261231004752.UK62ZRoq-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 9.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261231/20261231004752.UK62ZRoq-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261231004752.UK62ZRoq-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

   In file included from include/asm-generic/pgtable-nopud.h:7,
                    from include/asm-generic/pgtable-nopmd.h:7,
                    from arch/openrisc/include/asm/pgtable.h:24,
                    from include/linux/pgtable.h:6,
                    from include/drm/ttm/ttm_caching.h:28,
                    from include/drm/ttm/ttm_tt.h:31,
                    from drivers/gpu/drm/nouveau/nouveau_mem.c:22:
   include/asm-generic/pgtable-nop4d.h:9:18: error: unknown type name 'pgd_t'
       9 | typedef struct { pgd_t pgd; } p4d_t;
         |                  ^~~~~
   include/asm-generic/pgtable-nop4d.h:21:28: error: unknown type name 'pgd_t'; did you mean 'p4d_t'?
      21 | static inline int pgd_none(pgd_t pgd)  { return 0; }
         |                            ^~~~~
         |                            p4d_t
   include/asm-generic/pgtable-nop4d.h:22:27: error: unknown type name 'pgd_t'; did you mean 'p4d_t'?
      22 | static inline int pgd_bad(pgd_t pgd)  { return 0; }
         |                           ^~~~~
         |                           p4d_t
   include/asm-generic/pgtable-nop4d.h:23:31: error: unknown type name 'pgd_t'; did you mean 'p4d_t'?
      23 | static inline int pgd_present(pgd_t pgd) { return 1; }
         |                               ^~~~~
         |                               p4d_t
   include/asm-generic/pgtable-nop4d.h:24:30: error: unknown type name 'pgd_t'; did you mean 'p4d_t'?
      24 | static inline void pgd_clear(pgd_t *pgd) { }
         |                              ^~~~~
         |                              p4d_t
   include/asm-generic/pgtable-nop4d.h:35:33: error: unknown type name 'pgd_t'; did you mean 'p4d_t'?
      35 | static inline p4d_t *p4d_offset(pgd_t *pgd, unsigned long address)
         |                                 ^~~~~
         |                                 p4d_t
   In file included from arch/openrisc/include/asm/fixmap.h:27,
                    from arch/openrisc/include/asm/pgtable.h:28,
                    from include/linux/pgtable.h:6,
                    from include/drm/ttm/ttm_caching.h:28,
                    from include/drm/ttm/ttm_tt.h:31,
                    from drivers/gpu/drm/nouveau/nouveau_mem.c:22:
   arch/openrisc/include/asm/pgtable.h: In function 'pmd_set':
>> arch/openrisc/include/asm/page.h:50:24: error: request for member 'pgd' in something not a structure or union
      50 | #define pgd_val(x) ((x).pgd)
         |                        ^
   include/asm-generic/pgtable-nop4d.h:40:24: note: in expansion of macro 'pgd_val'
      40 | #define p4d_val(x)    (pgd_val((x).pgd))
         |                        ^~~~~~~
   include/asm-generic/pgtable-nopud.h:48:24: note: in expansion of macro 'p4d_val'
      48 | #define pud_val(x)    (p4d_val((x).p4d))
         |                        ^~~~~~~
   include/asm-generic/pgtable-nopmd.h:52:24: note: in expansion of macro 'pud_val'
      52 | #define pmd_val(x)    (pud_val((x).pud))
         |                        ^~~~~~~
   arch/openrisc/include/asm/pgtable.h:323:2: note: in expansion of macro 'pmd_val'
     323 |  pmd_val(*pmdp) = _KERNPG_TABLE | (unsigned long) ptep;
         |  ^~~~~~~
   arch/openrisc/include/asm/pgtable.h: In function 'pmd_page_vaddr':
>> arch/openrisc/include/asm/page.h:50:24: error: request for member 'pgd' in something not a structure or union
      50 | #define pgd_val(x) ((x).pgd)
         |                        ^
   arch/openrisc/include/asm/page.h:62:43: note: in definition of macro '__va'
      62 | #define __va(x) ((void *)((unsigned long)(x) + PAGE_OFFSET))
         |                                           ^
   include/asm-generic/pgtable-nop4d.h:40:24: note: in expansion of macro 'pgd_val'
      40 | #define p4d_val(x)    (pgd_val((x).pgd))
         |                        ^~~~~~~
   include/asm-generic/pgtable-nopud.h:48:24: note: in expansion of macro 'p4d_val'
      48 | #define pud_val(x)    (p4d_val((x).p4d))
         |                        ^~~~~~~
   include/asm-generic/pgtable-nopmd.h:52:24: note: in expansion of macro 'pud_val'
      52 | #define pmd_val(x)    (pud_val((x).pud))
         |                        ^~~~~~~
   arch/openrisc/include/asm/pgtable.h:331:31: note: in expansion of macro 'pmd_val'
     331 |  return ((unsigned long) __va(pmd_val(pmd) & PAGE_MASK));
         |                               ^~~~~~~
   In file included from include/linux/pgtable.h:6,
                    from include/drm/ttm/ttm_caching.h:28,
                    from include/drm/ttm/ttm_tt.h:31,
                    from drivers/gpu/drm/nouveau/nouveau_mem.c:22:
>> arch/openrisc/include/asm/pgtable.h:329:50: warning: parameter 'pmd' set but not used [-Wunused-but-set-parameter]
     329 | static inline unsigned long pmd_page_vaddr(pmd_t pmd)
         |                                            ~~~~~~^~~
   In file included from include/drm/ttm/ttm_caching.h:28,
                    from include/drm/ttm/ttm_tt.h:31,
                    from drivers/gpu/drm/nouveau/nouveau_mem.c:22:
   include/linux/pgtable.h: In function 'pmd_off':
   include/linux/pgtable.h:167:31: error: implicit declaration of function 'p4d_offset'; did you mean 'pmd_offset'? [-Werror=implicit-function-declaration]
     167 |  return pmd_offset(pud_offset(p4d_offset(pgd_offset(mm, va), va), va), va);
         |                               ^~~~~~~~~~
         |                               pmd_offset
   include/linux/pgtable.h:167:31: warning: passing argument 1 of 'pud_offset' makes pointer from integer without a cast [-Wint-conversion]
     167 |  return pmd_offset(pud_offset(p4d_offset(pgd_offset(mm, va), va), va), va);
         |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
         |                               |
         |                               int
   In file included from include/asm-generic/pgtable-nopmd.h:7,
                    from arch/openrisc/include/asm/pgtable.h:24,
                    from include/linux/pgtable.h:6,
                    from include/drm/ttm/ttm_caching.h:28,
                    from include/drm/ttm/ttm_tt.h:31,
                    from drivers/gpu/drm/nouveau/nouveau_mem.c:22:
   include/asm-generic/pgtable-nopud.h:42:40: note: expected 'p4d_t *' {aka 'struct <anonymous> *'} but argument is of type 'int'
      42 | static inline pud_t *pud_offset(p4d_t *p4d, unsigned long address)
         |                                 ~~~~~~~^~~
   In file included from include/drm/ttm/ttm_caching.h:28,
                    from include/drm/ttm/ttm_tt.h:31,
                    from drivers/gpu/drm/nouveau/nouveau_mem.c:22:
   include/linux/pgtable.h: In function 'pmd_off_k':
   include/linux/pgtable.h:172:31: warning: passing argument 1 of 'pud_offset' makes pointer from integer without a cast [-Wint-conversion]
     172 |  return pmd_offset(pud_offset(p4d_offset(pgd_offset_k(va), va), va), va);
         |                               ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
         |                               |
         |                               int
   In file included from include/asm-generic/pgtable-nopmd.h:7,
                    from arch/openrisc/include/asm/pgtable.h:24,
                    from include/linux/pgtable.h:6,
                    from include/drm/ttm/ttm_caching.h:28,
                    from include/drm/ttm/ttm_tt.h:31,
                    from drivers/gpu/drm/nouveau/nouveau_mem.c:22:
   include/asm-generic/pgtable-nopud.h:42:40: note: expected 'p4d_t *' {aka 'struct <anonymous> *'} but argument is of type 'int'
      42 | static inline pud_t *pud_offset(p4d_t *p4d, unsigned long address)
         |                                 ~~~~~~~^~~
   In file included from arch/openrisc/include/asm/fixmap.h:27,
                    from arch/openrisc/include/asm/pgtable.h:28,
                    from include/linux/pgtable.h:6,
                    from include/drm/ttm/ttm_caching.h:28,
                    from include/drm/ttm/ttm_tt.h:31,
                    from drivers/gpu/drm/nouveau/nouveau_mem.c:22:
   include/linux/pgtable.h: In function 'virt_to_kpte':
>> arch/openrisc/include/asm/page.h:50:24: error: request for member 'pgd' in something not a structure or union
      50 | #define pgd_val(x) ((x).pgd)
         |                        ^
   include/asm-generic/pgtable-nop4d.h:40:24: note: in expansion of macro 'pgd_val'
      40 | #define p4d_val(x)    (pgd_val((x).pgd))
         |                        ^~~~~~~
   include/asm-generic/pgtable-nopud.h:48:24: note: in expansion of macro 'p4d_val'
      48 | #define pud_val(x)    (p4d_val((x).p4d))
         |                        ^~~~~~~
   include/asm-generic/pgtable-nopmd.h:52:24: note: in expansion of macro 'pud_val'
      52 | #define pmd_val(x)    (pud_val((x).pud))
         |                        ^~~~~~~
   arch/openrisc/include/asm/pgtable.h:186:23: note: in expansion of macro 'pmd_val'
     186 | #define pmd_none(x) (!pmd_val(x))
         |                       ^~~~~~~
   include/linux/pgtable.h:179:9: note: in expansion of macro 'pmd_none'
     179 |  return pmd_none(*pmd) ? NULL : pte_offset_kernel(pmd, vaddr);
         |         ^~~~~~~~
   include/linux/pgtable.h: In function 'pmd_same':
>> arch/openrisc/include/asm/page.h:50:24: error: request for member 'pgd' in something not a structure or union
      50 | #define pgd_val(x) ((x).pgd)
         |                        ^
   include/asm-generic/pgtable-nop4d.h:40:24: note: in expansion of macro 'pgd_val'
      40 | #define p4d_val(x)    (pgd_val((x).pgd))
         |                        ^~~~~~~
   include/asm-generic/pgtable-nopud.h:48:24: note: in expansion of macro 'p4d_val'
      48 | #define pud_val(x)    (p4d_val((x).p4d))
         |                        ^~~~~~~
   include/asm-generic/pgtable-nopmd.h:52:24: note: in expansion of macro 'pud_val'
      52 | #define pmd_val(x)    (pud_val((x).pud))
         |                        ^~~~~~~
   include/linux/pgtable.h:1369:9: note: in expansion of macro 'pmd_val'
    1369 |  return pmd_val(pmd_a) == pmd_val(pmd_b);
         |         ^~~~~~~
>> arch/openrisc/include/asm/page.h:50:24: error: request for member 'pgd' in something not a structure or union
      50 | #define pgd_val(x) ((x).pgd)
         |                        ^
   include/asm-generic/pgtable-nop4d.h:40:24: note: in expansion of macro 'pgd_val'
      40 | #define p4d_val(x)    (pgd_val((x).pgd))
         |                        ^~~~~~~
   include/asm-generic/pgtable-nopud.h:48:24: note: in expansion of macro 'p4d_val'
      48 | #define pud_val(x)    (p4d_val((x).p4d))
         |                        ^~~~~~~
   include/asm-generic/pgtable-nopmd.h:52:24: note: in expansion of macro 'pud_val'
      52 | #define pmd_val(x)    (pud_val((x).pud))
         |                        ^~~~~~~
   include/linux/pgtable.h:1369:27: note: in expansion of macro 'pmd_val'
    1369 |  return pmd_val(pmd_a) == pmd_val(pmd_b);
         |                           ^~~~~~~
   In file included from include/drm/ttm/ttm_caching.h:28,
                    from include/drm/ttm/ttm_tt.h:31,
                    from drivers/gpu/drm/nouveau/nouveau_mem.c:22:
   include/linux/pgtable.h:1367:34: warning: parameter 'pmd_a' set but not used [-Wunused-but-set-parameter]
    1367 | static inline int pmd_same(pmd_t pmd_a, pmd_t pmd_b)
         |                            ~~~~~~^~~~~
   include/linux/pgtable.h:1367:47: warning: parameter 'pmd_b' set but not used [-Wunused-but-set-parameter]
    1367 | static inline int pmd_same(pmd_t pmd_a, pmd_t pmd_b)
         |                                         ~~~~~~^~~~~
   In file included from arch/openrisc/include/asm/fixmap.h:27,
                    from arch/openrisc/include/asm/pgtable.h:28,
                    from include/linux/pgtable.h:6,
                    from include/drm/ttm/ttm_caching.h:28,
                    from include/drm/ttm/ttm_tt.h:31,
                    from drivers/gpu/drm/nouveau/nouveau_mem.c:22:
   include/linux/pgtable.h: In function 'pud_same':
>> arch/openrisc/include/asm/page.h:50:24: error: request for member 'pgd' in something not a structure or union
      50 | #define pgd_val(x) ((x).pgd)
         |                        ^
   include/asm-generic/pgtable-nop4d.h:40:24: note: in expansion of macro 'pgd_val'
      40 | #define p4d_val(x)    (pgd_val((x).pgd))
         |                        ^~~~~~~
   include/asm-generic/pgtable-nopud.h:48:24: note: in expansion of macro 'p4d_val'
      48 | #define pud_val(x)    (p4d_val((x).p4d))
         |                        ^~~~~~~
   include/linux/pgtable.h:1376:9: note: in expansion of macro 'pud_val'
    1376 |  return pud_val(pud_a) == pud_val(pud_b);
         |         ^~~~~~~
>> arch/openrisc/include/asm/page.h:50:24: error: request for member 'pgd' in something not a structure or union
      50 | #define pgd_val(x) ((x).pgd)
         |                        ^
   include/asm-generic/pgtable-nop4d.h:40:24: note: in expansion of macro 'pgd_val'
      40 | #define p4d_val(x)    (pgd_val((x).pgd))
         |                        ^~~~~~~
   include/asm-generic/pgtable-nopud.h:48:24: note: in expansion of macro 'p4d_val'
      48 | #define pud_val(x)    (p4d_val((x).p4d))
         |                        ^~~~~~~
   include/linux/pgtable.h:1376:27: note: in expansion of macro 'pud_val'
    1376 |  return pud_val(pud_a) == pud_val(pud_b);
         |                           ^~~~~~~
   In file included from include/drm/ttm/ttm_caching.h:28,
                    from include/drm/ttm/ttm_tt.h:31,
                    from drivers/gpu/drm/nouveau/nouveau_mem.c:22:
   include/linux/pgtable.h:1374:34: warning: parameter 'pud_a' set but not used [-Wunused-but-set-parameter]
    1374 | static inline int pud_same(pud_t pud_a, pud_t pud_b)
         |                            ~~~~~~^~~~~
   include/linux/pgtable.h:1374:47: warning: parameter 'pud_b' set but not used [-Wunused-but-set-parameter]
    1374 | static inline int pud_same(pud_t pud_a, pud_t pud_b)
         |                                         ~~~~~~^~~~~
   In file included from arch/openrisc/include/asm/fixmap.h:27,
                    from arch/openrisc/include/asm/pgtable.h:28,
                    from include/linux/pgtable.h:6,
                    from include/drm/ttm/ttm_caching.h:28,
                    from include/drm/ttm/ttm_tt.h:31,
                    from drivers/gpu/drm/nouveau/nouveau_mem.c:22:
   include/linux/pgtable.h: In function 'p4d_same':
>> arch/openrisc/include/asm/page.h:50:24: error: request for member 'pgd' in something not a structure or union
      50 | #define pgd_val(x) ((x).pgd)
         |                        ^
   include/asm-generic/pgtable-nop4d.h:40:24: note: in expansion of macro 'pgd_val'
      40 | #define p4d_val(x)    (pgd_val((x).pgd))
         |                        ^~~~~~~
   include/linux/pgtable.h:1384:9: note: in expansion of macro 'p4d_val'
    1384 |  return p4d_val(p4d_a) == p4d_val(p4d_b);
         |         ^~~~~~~
>> arch/openrisc/include/asm/page.h:50:24: error: request for member 'pgd' in something not a structure or union
      50 | #define pgd_val(x) ((x).pgd)
         |                        ^
   include/asm-generic/pgtable-nop4d.h:40:24: note: in expansion of macro 'pgd_val'
      40 | #define p4d_val(x)    (pgd_val((x).pgd))
         |                        ^~~~~~~
   include/linux/pgtable.h:1384:27: note: in expansion of macro 'p4d_val'
    1384 |  return p4d_val(p4d_a) == p4d_val(p4d_b);
         |                           ^~~~~~~
   In file included from include/drm/ttm/ttm_caching.h:28,
                    from include/drm/ttm/ttm_tt.h:31,
                    from drivers/gpu/drm/nouveau/nouveau_mem.c:22:
   include/linux/pgtable.h:1382:34: warning: parameter 'p4d_a' set but not used [-Wunused-but-set-parameter]
    1382 | static inline int p4d_same(p4d_t p4d_a, p4d_t p4d_b)
         |                            ~~~~~~^~~~~
   include/linux/pgtable.h:1382:47: warning: parameter 'p4d_b' set but not used [-Wunused-but-set-parameter]
    1382 | static inline int p4d_same(p4d_t p4d_a, p4d_t p4d_b)
         |                                         ~~~~~~^~~~~
   include/linux/pgtable.h: In function 'pgd_none_or_clear_bad':
   include/linux/pgtable.h:1544:6: error: implicit declaration of function 'pgd_none'; did you mean 'pud_none'? [-Werror=implicit-function-declaration]
    1544 |  if (pgd_none(*pgd))
         |      ^~~~~~~~
         |      pud_none
   In file included from include/linux/array_size.h:5,
                    from include/linux/kernel.h:16,
                    from arch/openrisc/include/asm/fixmap.h:25,
                    from arch/openrisc/include/asm/pgtable.h:28,
                    from include/linux/pgtable.h:6,
                    from include/drm/ttm/ttm_caching.h:28,
                    from include/drm/ttm/ttm_tt.h:31,
                    from drivers/gpu/drm/nouveau/nouveau_mem.c:22:
   include/linux/pgtable.h:1546:15: error: implicit declaration of function 'pgd_bad'; did you mean 'pud_bad'? [-Werror=implicit-function-declaration]
    1546 |  if (unlikely(pgd_bad(*pgd))) {
         |               ^~~~~~~
   include/linux/compiler.h:77:42: note: in definition of macro 'unlikely'
      77 | # define unlikely(x) __builtin_expect(!!(x), 0)
         |                                          ^
   In file included from arch/openrisc/include/asm/fixmap.h:27,
                    from arch/openrisc/include/asm/pgtable.h:28,
                    from include/linux/pgtable.h:6,
                    from include/drm/ttm/ttm_caching.h:28,
                    from include/drm/ttm/ttm_tt.h:31,
                    from drivers/gpu/drm/nouveau/nouveau_mem.c:22:
   include/linux/pgtable.h: In function 'pmd_none_or_clear_bad':
>> arch/openrisc/include/asm/page.h:50:24: error: request for member 'pgd' in something not a structure or union
      50 | #define pgd_val(x) ((x).pgd)
         |                        ^
   include/asm-generic/pgtable-nop4d.h:40:24: note: in expansion of macro 'pgd_val'
      40 | #define p4d_val(x)    (pgd_val((x).pgd))
         |                        ^~~~~~~
   include/asm-generic/pgtable-nopud.h:48:24: note: in expansion of macro 'p4d_val'
      48 | #define pud_val(x)    (p4d_val((x).p4d))
         |                        ^~~~~~~
   include/asm-generic/pgtable-nopmd.h:52:24: note: in expansion of macro 'pud_val'
      52 | #define pmd_val(x)    (pud_val((x).pud))
         |                        ^~~~~~~
   arch/openrisc/include/asm/pgtable.h:186:23: note: in expansion of macro 'pmd_val'
     186 | #define pmd_none(x) (!pmd_val(x))
         |                       ^~~~~~~
   include/linux/pgtable.h:1577:6: note: in expansion of macro 'pmd_none'
    1577 |  if (pmd_none(*pmd))
         |      ^~~~~~~~
   In file included from include/linux/array_size.h:5,
                    from include/linux/kernel.h:16,
                    from arch/openrisc/include/asm/fixmap.h:25,
                    from arch/openrisc/include/asm/pgtable.h:28,
                    from include/linux/pgtable.h:6,
                    from include/drm/ttm/ttm_caching.h:28,
                    from include/drm/ttm/ttm_tt.h:31,
                    from drivers/gpu/drm/nouveau/nouveau_mem.c:22:
>> arch/openrisc/include/asm/page.h:50:24: error: request for member 'pgd' in something not a structure or union
      50 | #define pgd_val(x) ((x).pgd)
         |                        ^
   include/linux/compiler.h:77:42: note: in definition of macro 'unlikely'
      77 | # define unlikely(x) __builtin_expect(!!(x), 0)
         |                                          ^
   include/asm-generic/pgtable-nop4d.h:40:24: note: in expansion of macro 'pgd_val'
      40 | #define p4d_val(x)    (pgd_val((x).pgd))
         |                        ^~~~~~~
   include/asm-generic/pgtable-nopud.h:48:24: note: in expansion of macro 'p4d_val'
      48 | #define pud_val(x)    (p4d_val((x).p4d))
         |                        ^~~~~~~
   include/asm-generic/pgtable-nopmd.h:52:24: note: in expansion of macro 'pud_val'
      52 | #define pmd_val(x)    (pud_val((x).pud))
         |                        ^~~~~~~
   arch/openrisc/include/asm/pgtable.h:187:22: note: in expansion of macro 'pmd_val'
     187 | #define pmd_bad(x) ((pmd_val(x) & (~PAGE_MASK)) != _KERNPG_TABLE)
         |                      ^~~~~~~
   include/linux/pgtable.h:1579:15: note: in expansion of macro 'pmd_bad'
    1579 |  if (unlikely(pmd_bad(*pmd))) {
         |               ^~~~~~~
   In file included from arch/openrisc/include/asm/pgalloc.h:20,
                    from arch/openrisc/include/asm/io.h:18,
                    from include/linux/io.h:12,
                    from include/linux/iosys-map.h:10,
                    from include/linux/dma-buf.h:16,
                    from include/drm/drm_gem.h:38,
                    from include/drm/ttm/ttm_bo.h:34,
                    from drivers/gpu/drm/nouveau/nouveau_mem.h:3,
                    from drivers/gpu/drm/nouveau/nouveau_mem.c:24:
   include/linux/mm.h: In function 'p4d_alloc':
   include/linux/mm.h:3639:8: warning: pointer/integer type mismatch in conditional expression
    3639 |   NULL : p4d_offset(pgd, address);
         |        ^
   In file included from include/linux/pgtable.h:6,
                    from include/drm/ttm/ttm_caching.h:28,
                    from include/drm/ttm/ttm_tt.h:31,
                    from drivers/gpu/drm/nouveau/nouveau_mem.c:22:
   arch/openrisc/include/asm/pgalloc.h: In function 'pmd_populate':
>> arch/openrisc/include/asm/page.h:54:18: error: incompatible types when initializing type 'int' using type 'pgd_t' {aka 'struct <anonymous>'}
      54 | #define __pgd(x) ((pgd_t) { (x) })
         |                  ^
   arch/openrisc/include/asm/pgalloc.h:34:2: note: in expansion of macro 'set_pmd'
      34 |  set_pmd(pmd, __pmd(_KERNPG_TABLE +
         |  ^~~~~~~
   include/asm-generic/pgtable-nop4d.h:41:32: note: in expansion of macro '__pgd'
      41 | #define __p4d(x)    ((p4d_t) { __pgd(x) })
         |                                ^~~~~
   include/asm-generic/pgtable-nopud.h:49:32: note: in expansion of macro '__p4d'
      49 | #define __pud(x)    ((pud_t) { __p4d(x) })
         |                                ^~~~~
   include/asm-generic/pgtable-nopmd.h:53:32: note: in expansion of macro '__pud'
      53 | #define __pmd(x)    ((pmd_t) { __pud(x) } )
         |                                ^~~~~
   arch/openrisc/include/asm/pgalloc.h:34:15: note: in expansion of macro '__pmd'
      34 |  set_pmd(pmd, __pmd(_KERNPG_TABLE +
         |               ^~~~~
   cc1: some warnings being treated as errors


vim +/pgd +50 arch/openrisc/include/asm/page.h

61e85e367535a7b Jonas Bonn 2011-06-04  48  
61e85e367535a7b Jonas Bonn 2011-06-04  49  #define pte_val(x)	((x).pte)
61e85e367535a7b Jonas Bonn 2011-06-04 @50  #define pgd_val(x)	((x).pgd)
61e85e367535a7b Jonas Bonn 2011-06-04  51  #define pgprot_val(x)	((x).pgprot)
61e85e367535a7b Jonas Bonn 2011-06-04  52  
61e85e367535a7b Jonas Bonn 2011-06-04  53  #define __pte(x)	((pte_t) { (x) })
61e85e367535a7b Jonas Bonn 2011-06-04 @54  #define __pgd(x)	((pgd_t) { (x) })
61e85e367535a7b Jonas Bonn 2011-06-04  55  #define __pgprot(x)	((pgprot_t) { (x) })
61e85e367535a7b Jonas Bonn 2011-06-04  56  

:::::: The code at line 50 was first introduced by commit
:::::: 61e85e367535a7b6385b404bef93928768140f96 OpenRISC: Memory management

:::::: TO: Jonas Bonn <jonas@southpole.se>
:::::: CC: Jonas Bonn <jonas@southpole.se>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
