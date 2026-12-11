Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796989037;
	b=CaXJVIKCUZVOIYVASb11NK+/8kkFHZnwXuDtsneVJDkXq9j/ybT0qb9aKlM18VDBR7Sf
	 3WCT/hLnnK9uh9z3POOauPBTG9UFR7Nm88J1fu+s6f932xXk8+1Chczus3lXNxLK6dzuR
	 HJmm56Za/j+lIwjHCfwo5IhQ42NKOthBNcSpQP4fUrH4KBUKi7rxccmFJ5CFp6Qw/UDr1
	 Xk6di2KxM0QWO4HBnO57Al0piMMI0EbmOav32qQXRlF8tKU2AFiny0pysKa3MvzcApqfE
	 GTcoGmRRs/wN+TMgC7vdzguiY23bOpgmMhxOMBmqfVFy/4PtdHOCQwHKVtKBiubMPJA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796989037;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=t0s4hWDTiEhhJKe2zzu5Th4GRLy7hB6iDxPpFavS1j0=;
	b=VrZ/2N6ADU1lAPVdvcDvOxU3bJLIECDa5ARLe+0sJrMGnzpMVM/wTX6q72/0IFRmuOjA
	 JAeolpYMLumtrJdBJXoCMXnCpkrMu0eW/eQzR+j8y/D0lPSRuffPWZuiTKleu6kMrfDqM
	 3mMjTaHpr3qKm2qOOMZg0iBbiHOHvrMUigFaqqRZ+9VJNZKf/PtRb7nNP/UZ9I5cvYoiz
	 CyEGm2NQgMSQz3Hwx0cLitYc57PL56yBDp477s/6vpzX7hlZrYqmXYbVMaX/gWAWt4Yho
	 zuOpmcSbPhHIYa/AatGPIW+E79BT+e8gdGyPviuW9wKSpmIQ9h3BiKyoj4O8eZjKe3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YMKCXfEL;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F07E606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 11 Dec 2026 11:37:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F07E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YMKCXfEL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796989036; x=1828525036;
  h=date:from:to:cc:subject:message-id;
  bh=t0s4hWDTiEhhJKe2zzu5Th4GRLy7hB6iDxPpFavS1j0=;
  b=YMKCXfEL3cIQ47UTwVQXmas/3QTUdGVRf0gTlpX0R+d3+EtMrk1htvXA
   33boZ7ZYZA+JADuDsJazleXF4A2iz9tol7h2V/+8P4VrHfeh8pv5ETVbO
   pR/BHjh13hRd1N2VgXpoaftJEAW+/bwy57nES31Cdo6MWCZijKnv7TWMa
   ips2adY0bxlHYX32GqRNcOBO0FsZH50Ftt6zTLoILHmT3VTzcfi9OLj9Y
   5GX566HRHWl9ig0wIqSwFauX0cjtG3KRbuvs1KO0Uab3M3jf5ETDNqEiU
   c19qSBIMqQ5v5S5hBPwep5AsBmd5MSQAObBO6r6Xek0HLQSqxmLzMl9Zs
   g==;
X-CSE-ConnectionGUID: CWyqIYmHTE6PkYemcnLk5w==
X-CSE-MsgGUID: OGrNen5sTDuIt4sxvhoxyg==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6127330"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6127330"
Received: from fmviesa010.fm.intel.com ([10.60.135.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 11 Dec 2026 03:37:16 -0800
X-CSE-ConnectionGUID: mKQzAgSZS/yl5GC8SeHrvQ==
X-CSE-MsgGUID: LPlppIa7Rgio+UX23nYw1w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="16417129"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa010.fm.intel.com with ESMTP; 11 Dec 2026 03:37:15 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbyw5-000000001ts-0mCQ;
	Fri, 11 Dec 2026 11:37:13 +0000
Date: Fri, 11 Dec 2026 12:36:34 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 15996/19707] include/linux/mm.h:2370:17:
 warning: 'pinned$' may be used uninitialized
Message-ID: <20261211123316.LqXgdk30-lkp@intel.com>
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
:::::: Manual check reason: "likely FALSE maybe-used-uninitialized warning on old compiler"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Shang En Sim <sim@shangen.org>
CC: David Sterba <dsterba@suse.com>
CC: Filipe Manana <fdmanana@suse.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   0caf783ff13f7742f816097f9beab830026a5983
commit: 277aad6c5a32503399f3cdfe771239bd897034c4 [15996/19707] btrfs: pin folios before dropping the last extent buffer reference
:::::: branch date: 19 hours ago
:::::: commit date: 4 days ago
config: mips-randconfig-r2303-20261211 (https://download.01.org/0day-ci/archive/20261211/20261211123316.LqXgdk30-lkp@intel.com/config)
compiler: mips-linux-gcc (GCC) 12.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261211/20261211123316.LqXgdk30-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261211123316.LqXgdk30-lkp@intel.com/

Note: it may well be a FALSE warning. FWIW you are at least aware of it now.
http://gcc.gnu.org/wiki/Better_Uninitialized_Warnings

All warnings (new ones prefixed by >>):

   In file included from arch/mips/include/asm/cacheflush.h:13,
                    from include/linux/cacheflush.h:5,
                    from include/linux/highmem.h:8,
                    from include/linux/bvec.h:10,
                    from include/linux/blk_types.h:10,
                    from include/linux/bio.h:10,
                    from fs/btrfs/extent_io.c:5:
   In function 'folio_put',
       inlined from 'release_extent_buffer' at fs/btrfs/extent_io.c:4065:4:
>> include/linux/mm.h:2370:17: warning: 'pinned$' may be used uninitialized [-Wmaybe-uninitialized]
    2370 |                 __folio_put(folio);
         |                 ^~~~~~~~~~~~~~~~~~
   fs/btrfs/extent_io.c: In function 'release_extent_buffer':
   fs/btrfs/extent_io.c:4017:23: note: 'pinned$' was declared here
    4017 |         struct folio *pinned[INLINE_EXTENT_BUFFER_PAGES];
         |                       ^~~~~~


vim +2370 include/linux/mm.h

c6c9a4c1c9a1669 David Hildenbrand (Arm  2026-11-12  2353) 
b620f63358cd35c Matthew Wilcox (Oracle  2020-12-06  2354) /**
b620f63358cd35c Matthew Wilcox (Oracle  2020-12-06  2355)  * folio_put - Decrement the reference count on a folio.
b620f63358cd35c Matthew Wilcox (Oracle  2020-12-06  2356)  * @folio: The folio.
b620f63358cd35c Matthew Wilcox (Oracle  2020-12-06  2357)  *
b620f63358cd35c Matthew Wilcox (Oracle  2020-12-06  2358)  * If the folio's reference count reaches zero, the memory will be
b620f63358cd35c Matthew Wilcox (Oracle  2020-12-06  2359)  * released back to the page allocator and may be used by another
b620f63358cd35c Matthew Wilcox (Oracle  2020-12-06  2360)  * allocation immediately.  Do not access the memory or the struct folio
b620f63358cd35c Matthew Wilcox (Oracle  2020-12-06  2361)  * after calling folio_put() unless you can be sure that it wasn't the
b620f63358cd35c Matthew Wilcox (Oracle  2020-12-06  2362)  * last reference.
b620f63358cd35c Matthew Wilcox (Oracle  2020-12-06  2363)  *
b620f63358cd35c Matthew Wilcox (Oracle  2020-12-06  2364)  * Context: May be called in process or interrupt context, but not in NMI
b620f63358cd35c Matthew Wilcox (Oracle  2020-12-06  2365)  * context.  May be called while holding a spinlock.
b620f63358cd35c Matthew Wilcox (Oracle  2020-12-06  2366)  */
b620f63358cd35c Matthew Wilcox (Oracle  2020-12-06  2367) static inline void folio_put(struct folio *folio)
b620f63358cd35c Matthew Wilcox (Oracle  2020-12-06  2368) {
b620f63358cd35c Matthew Wilcox (Oracle  2020-12-06  2369) 	if (folio_put_testzero(folio))
8d29c7036f5ff36 Matthew Wilcox (Oracle  2022-06-17 @2370) 		__folio_put(folio);
b620f63358cd35c Matthew Wilcox (Oracle  2020-12-06  2371) }
b620f63358cd35c Matthew Wilcox (Oracle  2020-12-06  2372) 

:::::: The code at line 2370 was first introduced by commit
:::::: 8d29c7036f5ff360ea1f51b9fed5d909be7c8094 mm/swap: convert __put_page() to __folio_put()

:::::: TO: Matthew Wilcox (Oracle) <willy@infradead.org>
:::::: CC: akpm <akpm@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
