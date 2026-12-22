Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797913531;
	b=Qwy/1+fSYYI3bNQfyyBrI+/JBBvSKb0m/bnnjdahXMtQ0GPCnOkjrBXKLxheT8yhAIPU
	 LdFe6BoEAUX2D5rM6eBxOa8RhrpDMP87M1bzUWqTYaONlCgPcIyazNd6mpvxXn+/4i+6B
	 ZPTb/Nul5BOPzsLuvXQZsR9H5xNyb4f4LumvCxnVTDbg4il/X/UgCirp1jHFF52roz1gE
	 hCXtIBVDQoQxrBx/ba0EzyloKHkXa7V4lUmtGnBe1xdmA4kIpRBXkPOuXTZDcFwkeQef7
	 hrBudfACi51hY/Zbn1rOAr49OaNbrFEA8uVR4zFtZlI+Jhkfi2myQPIPWDL4j45UXkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797913531;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=cI6B4aAP8LCBd55sWBg3gq1oN9r+EgmWUUP6xqPrOZc=;
	b=QNU8wuDKf2YOxjkR1UEFgtznDV37mMJEjRxLn5qyRQpMNK4hYZVYpaBJhzIuGgY7YFsS
	 xPnIeivDuTJb20KVCuALyP9fXGXSZuAEWMOEnNzKOngwNIAUwHxW5qtTHgzEufF9tp7n/
	 qhe9u9Q6tOQGe8E65gHtCITN3xSK3J19OuGzdAxpEX6lEbWlip78WkSOtjBzW/zYmiF/e
	 uOU06g78+rXOepWsv6twwauZA1s9OdgRKWgGGFrN6RuFbMoX/gDgKGynA99riCvx2h6B7
	 PjMru3Ki9xQLYVcO4fLRoSDrnU5uzOgf+OmbfUwR6aYDdpG1+49Ix75sYN0NYiZO1ZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="ml/J0+9w";
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 729BD606A692
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 04:25:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 729BD606A692
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ml/J0+9w
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797913529; x=1829449529;
  h=date:from:to:cc:subject:message-id;
  bh=cI6B4aAP8LCBd55sWBg3gq1oN9r+EgmWUUP6xqPrOZc=;
  b=ml/J0+9wuJXYTDlJgjtRaLiyxXYcH7UkpePgr1oBtKTGGdJYfQ7TMwZD
   tqphxtou+WQqPeAJyjS9otN9uZ+Pdeavd7WL5cYIxVLlYyXhd2QurISq0
   raJ5iROQ1elT+pEX2WAjsWqninAlSxFDX+iDr9WzKdkwr2EnX/jO31Sd0
   BOa0xDdpV83epvG5ePT4xCooYDhEIt8w/dvVb1dFxFQLGguGtzVFfMhvc
   lir9/S1JoniaJ3yJjXeHkpkz9BSJSy0wTFxQFI1X/POJXyrUZN+faJ5fd
   4jjrr5LjjFIJapXCjoJFMC8UJ6Kk9bl4nkngMrmOC7UH3SPSXG0+1EUop
   Q==;
X-CSE-ConnectionGUID: 5hculJN8RY+AaDac04pjWQ==
X-CSE-MsgGUID: 0a5/XvC1Tr+AOr3Sn19w/A==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6870301"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="6870301"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 20:25:27 -0800
X-CSE-ConnectionGUID: 0x9cqS+4TrmQf3TpKmhYtg==
X-CSE-MsgGUID: bHjH91ABRVyzq2/WIsb77g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18718232"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 21 Dec 2026 20:25:25 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfrRD-000000000eb-1oa4;
	Tue, 22 Dec 2026 04:25:23 +0000
Date: Tue, 22 Dec 2026 05:24:33 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 20/23625] include/linux/mm.h:3639:22:
 warning: pointer/integer type mismatch in conditional expression
Message-ID: <20261222051949.InNj4WF1-lkp@intel.com>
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
head:   742bc5bf1c12d4ca86de3d45fc3347781332dd54
commit: 2854902575ac6d6cfa97e1bf0f134b718d65b16b [20/23625] drm: Remove pagemap from ttm_tt.h header
:::::: branch date: 11 hours ago
:::::: commit date: 4 months ago
config: openrisc-randconfig-2200-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222051949.InNj4WF1-lkp@intel.com/config)
compiler: or1k-linux-gcc (GCC) 12.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222051949.InNj4WF1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261222051949.InNj4WF1-lkp@intel.com/

All warnings (new ones prefixed by >>):

         |                                                  ^~~~~~~
   include/asm-generic/pgtable-nopud.h:48:50: note: in expansion of macro 'p4d_val'
      48 | #define pud_val(x)                              (p4d_val((x).p4d))
         |                                                  ^~~~~~~
   include/linux/pgtable.h:1376:34: note: in expansion of macro 'pud_val'
    1376 |         return pud_val(pud_a) == pud_val(pud_b);
         |                                  ^~~~~~~
   include/linux/pgtable.h:1374:34: warning: parameter 'pud_a' set but not used [-Wunused-but-set-parameter]
    1374 | static inline int pud_same(pud_t pud_a, pud_t pud_b)
         |                            ~~~~~~^~~~~
   include/linux/pgtable.h:1374:47: warning: parameter 'pud_b' set but not used [-Wunused-but-set-parameter]
    1374 | static inline int pud_same(pud_t pud_a, pud_t pud_b)
         |                                         ~~~~~~^~~~~
   include/linux/pgtable.h: In function 'p4d_same':
   arch/openrisc/include/asm/page.h:50:29: error: request for member 'pgd' in something not a structure or union
      50 | #define pgd_val(x)      ((x).pgd)
         |                             ^
   include/asm-generic/pgtable-nop4d.h:40:50: note: in expansion of macro 'pgd_val'
      40 | #define p4d_val(x)                              (pgd_val((x).pgd))
         |                                                  ^~~~~~~
   include/linux/pgtable.h:1384:16: note: in expansion of macro 'p4d_val'
    1384 |         return p4d_val(p4d_a) == p4d_val(p4d_b);
         |                ^~~~~~~
   arch/openrisc/include/asm/page.h:50:29: error: request for member 'pgd' in something not a structure or union
      50 | #define pgd_val(x)      ((x).pgd)
         |                             ^
   include/asm-generic/pgtable-nop4d.h:40:50: note: in expansion of macro 'pgd_val'
      40 | #define p4d_val(x)                              (pgd_val((x).pgd))
         |                                                  ^~~~~~~
   include/linux/pgtable.h:1384:34: note: in expansion of macro 'p4d_val'
    1384 |         return p4d_val(p4d_a) == p4d_val(p4d_b);
         |                                  ^~~~~~~
   include/linux/pgtable.h:1382:34: warning: parameter 'p4d_a' set but not used [-Wunused-but-set-parameter]
    1382 | static inline int p4d_same(p4d_t p4d_a, p4d_t p4d_b)
         |                            ~~~~~~^~~~~
   include/linux/pgtable.h:1382:47: warning: parameter 'p4d_b' set but not used [-Wunused-but-set-parameter]
    1382 | static inline int p4d_same(p4d_t p4d_a, p4d_t p4d_b)
         |                                         ~~~~~~^~~~~
   include/linux/pgtable.h: In function 'pgd_none_or_clear_bad':
   include/linux/pgtable.h:1544:13: error: implicit declaration of function 'pgd_none'; did you mean 'pud_none'? [-Werror=implicit-function-declaration]
    1544 |         if (pgd_none(*pgd))
         |             ^~~~~~~~
         |             pud_none
   In file included from include/linux/export.h:5,
                    from drivers/gpu/drm/ttm/tests/ttm_kunit_helpers.c:6:
   include/linux/pgtable.h:1546:22: error: implicit declaration of function 'pgd_bad'; did you mean 'pud_bad'? [-Werror=implicit-function-declaration]
    1546 |         if (unlikely(pgd_bad(*pgd))) {
         |                      ^~~~~~~
   include/linux/compiler.h:77:45: note: in definition of macro 'unlikely'
      77 | # define unlikely(x)    __builtin_expect(!!(x), 0)
         |                                             ^
   include/linux/pgtable.h: In function 'pmd_none_or_clear_bad':
   arch/openrisc/include/asm/page.h:50:29: error: request for member 'pgd' in something not a structure or union
      50 | #define pgd_val(x)      ((x).pgd)
         |                             ^
   include/asm-generic/pgtable-nop4d.h:40:50: note: in expansion of macro 'pgd_val'
      40 | #define p4d_val(x)                              (pgd_val((x).pgd))
         |                                                  ^~~~~~~
   include/asm-generic/pgtable-nopud.h:48:50: note: in expansion of macro 'p4d_val'
      48 | #define pud_val(x)                              (p4d_val((x).p4d))
         |                                                  ^~~~~~~
   include/asm-generic/pgtable-nopmd.h:52:50: note: in expansion of macro 'pud_val'
      52 | #define pmd_val(x)                              (pud_val((x).pud))
         |                                                  ^~~~~~~
   arch/openrisc/include/asm/pgtable.h:186:27: note: in expansion of macro 'pmd_val'
     186 | #define pmd_none(x)     (!pmd_val(x))
         |                           ^~~~~~~
   include/linux/pgtable.h:1577:13: note: in expansion of macro 'pmd_none'
    1577 |         if (pmd_none(*pmd))
         |             ^~~~~~~~
   arch/openrisc/include/asm/page.h:50:29: error: request for member 'pgd' in something not a structure or union
      50 | #define pgd_val(x)      ((x).pgd)
         |                             ^
   include/linux/compiler.h:77:45: note: in definition of macro 'unlikely'
      77 | # define unlikely(x)    __builtin_expect(!!(x), 0)
         |                                             ^
   include/asm-generic/pgtable-nop4d.h:40:50: note: in expansion of macro 'pgd_val'
      40 | #define p4d_val(x)                              (pgd_val((x).pgd))
         |                                                  ^~~~~~~
   include/asm-generic/pgtable-nopud.h:48:50: note: in expansion of macro 'p4d_val'
      48 | #define pud_val(x)                              (p4d_val((x).p4d))
         |                                                  ^~~~~~~
   include/asm-generic/pgtable-nopmd.h:52:50: note: in expansion of macro 'pud_val'
      52 | #define pmd_val(x)                              (pud_val((x).pud))
         |                                                  ^~~~~~~
   arch/openrisc/include/asm/pgtable.h:187:27: note: in expansion of macro 'pmd_val'
     187 | #define pmd_bad(x)      ((pmd_val(x) & (~PAGE_MASK)) != _KERNPG_TABLE)
         |                           ^~~~~~~
   include/linux/pgtable.h:1579:22: note: in expansion of macro 'pmd_bad'
    1579 |         if (unlikely(pmd_bad(*pmd))) {
         |                      ^~~~~~~
   In file included from arch/openrisc/include/asm/pgalloc.h:20,
                    from arch/openrisc/include/asm/io.h:18,
                    from include/linux/io.h:12,
                    from include/linux/iosys-map.h:10,
                    from include/drm/ttm/ttm_resource.h:31,
                    from include/drm/ttm/ttm_device.h:31,
                    from drivers/gpu/drm/ttm/tests/ttm_kunit_helpers.h:9,
                    from drivers/gpu/drm/ttm/tests/ttm_kunit_helpers.c:10:
   include/linux/mm.h: In function 'p4d_alloc':
>> include/linux/mm.h:3639:22: warning: pointer/integer type mismatch in conditional expression
    3639 |                 NULL : p4d_offset(pgd, address);
         |                      ^
   arch/openrisc/include/asm/pgalloc.h: In function 'pmd_populate':
   arch/openrisc/include/asm/page.h:54:25: error: incompatible types when initializing type 'int' using type 'pgd_t'
      54 | #define __pgd(x)        ((pgd_t) { (x) })
         |                         ^
   arch/openrisc/include/asm/pgalloc.h:34:9: note: in expansion of macro 'set_pmd'
      34 |         set_pmd(pmd, __pmd(_KERNPG_TABLE +
         |         ^~~~~~~
   include/asm-generic/pgtable-nop4d.h:41:60: note: in expansion of macro '__pgd'
      41 | #define __p4d(x)                                ((p4d_t) { __pgd(x) })
         |                                                            ^~~~~
   include/asm-generic/pgtable-nopud.h:49:60: note: in expansion of macro '__p4d'
      49 | #define __pud(x)                                ((pud_t) { __p4d(x) })
         |                                                            ^~~~~
   include/asm-generic/pgtable-nopmd.h:53:60: note: in expansion of macro '__pud'
      53 | #define __pmd(x)                                ((pmd_t) { __pud(x) } )
         |                                                            ^~~~~
   arch/openrisc/include/asm/pgalloc.h:34:22: note: in expansion of macro '__pmd'
      34 |         set_pmd(pmd, __pmd(_KERNPG_TABLE +
         |                      ^~~~~
   cc1: some warnings being treated as errors


vim +3639 include/linux/mm.h

f949286c668aed5 Mike Rapoport   2019-12-04  3634  
c2febafc67734a6 Kiryl Shutsemau 2017-03-09  3635  static inline p4d_t *p4d_alloc(struct mm_struct *mm, pgd_t *pgd,
c2febafc67734a6 Kiryl Shutsemau 2017-03-09  3636  		unsigned long address)
c2febafc67734a6 Kiryl Shutsemau 2017-03-09  3637  {
c2febafc67734a6 Kiryl Shutsemau 2017-03-09  3638  	return (unlikely(pgd_none(*pgd)) && __p4d_alloc(mm, pgd, address)) ?
c2febafc67734a6 Kiryl Shutsemau 2017-03-09 @3639  		NULL : p4d_offset(pgd, address);
c2febafc67734a6 Kiryl Shutsemau 2017-03-09  3640  }
c2febafc67734a6 Kiryl Shutsemau 2017-03-09  3641  

:::::: The code at line 3639 was first introduced by commit
:::::: c2febafc67734a62196c1b9dfba926412d4077ba mm: convert generic code to 5-level paging

:::::: TO: Kirill A. Shutemov <kirill.shutemov@linux.intel.com>
:::::: CC: Linus Torvalds <torvalds@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
