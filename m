Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464349;
	b=0Kq5zGCQlxz0+XpRWBq7nQM1o5fovCZDTNqSSFPduFauw5TJIXbcvxO8YAIaqSSOxGBT
	 Dt8OETu5lPRK7iMB5ugl1aaOgfAoMzSpMEL7QH8/YyPICbX+7xNjfUe2b9/5567TH502i
	 PFjJFQ5uEmkibS9RMUlS/qUZtMMDz5PcLMtP0XYXbdoHP3TfR2INFuW2JVGfr9z1KQ1W2
	 AZdKCeP1RocNYdLaCDMy1qt1jLOVS+mPgSBDq4/g1vDfRGY8Tqcswsz8WqgNXKzXd4p6d
	 U/H24r9Tw9X/khV9wU3YF1nIza1JIljbLWCMpelxBGa7iNU7IWq8mokcs9faVCHq1aQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464349;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=9TW3PrSYm86TODrsIUt4xkPM4A82UpQ/Lk5E/8wggLI=;
	b=mv/ijLOnPGzNqdPw8rzxx0KJ/7WYzwIc3NzMaCIx8mnxHDw4Yg59HhlK4OWzu7+zK1OT
	 zbSyfqIzTecXS/Isz23fOZ4D6im50Q1p2vK+300ONorck2EliKiWcIncBEgu4B9nm5vUU
	 CXp8cBhh0K4KKGzMCNLdGOMNs1aAteapq1UpL/PMwweC0ChMCt8kGFzbhwHyo6oVwWkPa
	 egySklSQ1iaoa9yMT6qFsqcGalPLIBpMhrSNhGtyeOrUG+phFQ8LBXP4R+fbinpZsW70h
	 vPT9pS8KIl0ROL/UgTu5W7hX326ajkUCxXnB4hgQH8sjNc42FfPzxyycdi0n1Jlm3CA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dpjpqynW;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD50B606A31D
	for <oe-kbuild@lists.linux.dev>; Wed, 16 Dec 2026 23:39:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD50B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=dpjpqynW
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797464348; x=1829000348;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=9TW3PrSYm86TODrsIUt4xkPM4A82UpQ/Lk5E/8wggLI=;
  b=dpjpqynWwRhcFQJH6dY14454342kHdI1SkvLW4RYkLKnmAYewDCFO91d
   ZakNpJhMp+k53l2qWNttuLu9SmSTaPGUQ7VkBBJjmbYpGqsnS25deaL7Q
   BY31kmNUb8u7KI35//2tDNh6tbzIRkrU9cnW2yRk2S5XrL562EjDxJrcA
   EzKuVwjsTh1GowQKQIyfgq/Wg32H+7gg8NqsXalq7FSqX5RTLyc2ubYea
   1Y1Wl2wIT5IFH9v7bFWTmo+uA+yLmUnAruOi5ccDJOrp+J8VwcJmRj0Tl
   Pypp6nqYZNVmE4n6xHKsVe4VgWWure2wj+Ma/gkrtp0/STtmdZysUlsFT
   g==;
X-CSE-ConnectionGUID: jpdbPGNvRfOtn81DfS8mQw==
X-CSE-MsgGUID: Kp5nRIUdSN+zu9JvnpYfEw==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="6498262"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6498262"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 15:39:07 -0800
X-CSE-ConnectionGUID: +qRZaSN9R/SG11qDIdacxA==
X-CSE-MsgGUID: IN4mNqojRci4LKYXcQbSEQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19218723"
Received: from lkp-server01.sh.intel.com (HELO 3622045badba) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 16 Dec 2026 15:39:06 -0800
Received: from kbuild by 3622045badba with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdyaN-00000000M3T-48Z6;
	Wed, 16 Dec 2026 23:39:03 +0000
Date: Thu, 17 Dec 2026 07:38:46 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v2] hibernation: clear PG_reported before saving image
Message-ID: <20261217072712.UKXR3ogv-lkp@intel.com>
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
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <e3cf069554b2e274599c8f89016e81ad4228b7af.1797253228.git.mst@redhat.com>
References: <e3cf069554b2e274599c8f89016e81ad4228b7af.1797253228.git.mst@redhat.com>
TO: "Michael S. Tsirkin" <mst@redhat.com>
TO: linux-kernel@vger.kernel.org
CC: Andrea Arcangeli <aarcange@redhat.com>
CC: Dave Hansen <dave.hansen@intel.com>
CC: David Hildenbrand <david@redhat.com>
CC: Konrad Rzeszutek Wilk <konrad.wilk@oracle.com>
CC: Luiz Capitulino <lcapitulino@redhat.com>
CC: Matthew Wilcox <willy@infradead.org>
CC: Michal Hocko <mhocko@kernel.org>
CC: Nitesh Narayan Lal <nitesh@redhat.com>
CC: Oscar Salvador <osalvador@suse.de>
CC: Pankaj Gupta <pagupta@redhat.com>
CC: Paolo Bonzini <pbonzini@redhat.com>
CC: Rik van Riel <riel@surriel.com>
CC: Vlastimil Babka <vbabka@suse.cz>
CC: Yang Zhang <yang.zhang.wz@gmail.com>
CC: wei qi <weiqi4@huawei.com>
CC: "Rafael J. Wysocki" <rafael@kernel.org>
CC: Pavel Machek <pavel@kernel.org>
CC: Len Brown <lenb@kernel.org>
CC: Alexander Duyck <alexander.h.duyck@linux.intel.com>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
CC: Mel Gorman <mgorman@suse.de>
CC: linux-pm@vger.kernel.org

Hi Michael,

kernel test robot noticed the following build errors:

[auto build test ERROR on linus/master]
[also build test ERROR on v7.4-rc7 next-20261215]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Michael-S-Tsirkin/hibernation-clear-PG_reported-before-saving-image/20261214-080404
base:   linus/master
patch link:    https://lore.kernel.org/r/e3cf069554b2e274599c8f89016e81ad4228b7af.1797253228.git.mst%40redhat.com
patch subject: [PATCH v2] hibernation: clear PG_reported before saving image
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: loongarch-allmodconfig (https://download.01.org/0day-ci/archive/20261217/20261217072712.UKXR3ogv-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 432a0c601f9dbe23e4409593f687fb4d472f7c53)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261217/20261217072712.UKXR3ogv-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261217072712.UKXR3ogv-lkp@intel.com/

All errors (new ones prefixed by >>):

>> kernel/power/snapshot.c:1280:4: error: call to undeclared function 'ClearPageReported'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    1280 |                         ClearPageReported(page);
         |                         ^
   kernel/power/snapshot.c:1280:4: note: did you mean '__ClearPageReported'?
   include/linux/page-flags.h:687:1: note: '__ClearPageReported' declared here
     687 | __PAGEFLAG(Reported, reported, PF_NO_COMPOUND)
         | ^
   include/linux/page-flags.h:481:2: note: expanded from macro '__PAGEFLAG'
     481 |         __CLEARPAGEFLAG(uname, lname, policy)
         |         ^
   include/linux/page-flags.h:460:29: note: expanded from macro '__CLEARPAGEFLAG'
     460 | static __always_inline void __ClearPage##uname(struct page *page)       \
         |                             ^
   <scratch space>:104:1: note: expanded from here
     104 | __ClearPageReported
         | ^
   1 error generated.


vim +/ClearPageReported +1280 kernel/power/snapshot.c

31a1b9d7fe768db Kefeng Wang        2023-05-16  1243  
31a1b9d7fe768db Kefeng Wang        2023-05-16  1244  static void mark_free_pages(struct zone *zone)
31a1b9d7fe768db Kefeng Wang        2023-05-16  1245  {
31a1b9d7fe768db Kefeng Wang        2023-05-16  1246  	unsigned long pfn, max_zone_pfn, page_count = WD_PAGE_COUNT;
9c860d1d5d69f9c Brendan Jackman    2026-05-13  1247  	struct list_head *free_list;
31a1b9d7fe768db Kefeng Wang        2023-05-16  1248  	unsigned long flags;
9c860d1d5d69f9c Brendan Jackman    2026-05-13  1249  	unsigned int order;
31a1b9d7fe768db Kefeng Wang        2023-05-16  1250  	struct page *page;
31a1b9d7fe768db Kefeng Wang        2023-05-16  1251  
31a1b9d7fe768db Kefeng Wang        2023-05-16  1252  	if (zone_is_empty(zone))
31a1b9d7fe768db Kefeng Wang        2023-05-16  1253  		return;
31a1b9d7fe768db Kefeng Wang        2023-05-16  1254  
31a1b9d7fe768db Kefeng Wang        2023-05-16  1255  	spin_lock_irqsave(&zone->lock, flags);
31a1b9d7fe768db Kefeng Wang        2023-05-16  1256  
31a1b9d7fe768db Kefeng Wang        2023-05-16  1257  	max_zone_pfn = zone_end_pfn(zone);
312eca8a14c5f58 David Woodhouse    2025-04-23  1258  	for_each_valid_pfn(pfn, zone->zone_start_pfn, max_zone_pfn) {
31a1b9d7fe768db Kefeng Wang        2023-05-16  1259  		page = pfn_to_page(pfn);
31a1b9d7fe768db Kefeng Wang        2023-05-16  1260  
31a1b9d7fe768db Kefeng Wang        2023-05-16  1261  		if (!--page_count) {
31a1b9d7fe768db Kefeng Wang        2023-05-16  1262  			touch_nmi_watchdog();
31a1b9d7fe768db Kefeng Wang        2023-05-16  1263  			page_count = WD_PAGE_COUNT;
31a1b9d7fe768db Kefeng Wang        2023-05-16  1264  		}
31a1b9d7fe768db Kefeng Wang        2023-05-16  1265  
31a1b9d7fe768db Kefeng Wang        2023-05-16  1266  		if (page_zone(page) != zone)
31a1b9d7fe768db Kefeng Wang        2023-05-16  1267  			continue;
31a1b9d7fe768db Kefeng Wang        2023-05-16  1268  
31a1b9d7fe768db Kefeng Wang        2023-05-16  1269  		if (!swsusp_page_is_forbidden(page))
31a1b9d7fe768db Kefeng Wang        2023-05-16  1270  			swsusp_unset_page_free(page);
31a1b9d7fe768db Kefeng Wang        2023-05-16  1271  	}
31a1b9d7fe768db Kefeng Wang        2023-05-16  1272  
9c860d1d5d69f9c Brendan Jackman    2026-05-13  1273  	for_each_free_list(free_list, zone, order) {
9c860d1d5d69f9c Brendan Jackman    2026-05-13  1274  		list_for_each_entry(page, free_list, buddy_list) {
31a1b9d7fe768db Kefeng Wang        2023-05-16  1275  			unsigned long i;
31a1b9d7fe768db Kefeng Wang        2023-05-16  1276  
6e076cf9f350155 Michael S. Tsirkin 2026-12-14  1277  			/*
6e076cf9f350155 Michael S. Tsirkin 2026-12-14  1278  			 * Free page contents are not preserved across hibernation.
6e076cf9f350155 Michael S. Tsirkin 2026-12-14  1279  			 */
6e076cf9f350155 Michael S. Tsirkin 2026-12-14 @1280  			ClearPageReported(page);
6e076cf9f350155 Michael S. Tsirkin 2026-12-14  1281  
31a1b9d7fe768db Kefeng Wang        2023-05-16  1282  			pfn = page_to_pfn(page);
31a1b9d7fe768db Kefeng Wang        2023-05-16  1283  			for (i = 0; i < (1UL << order); i++) {
31a1b9d7fe768db Kefeng Wang        2023-05-16  1284  				if (!--page_count) {
31a1b9d7fe768db Kefeng Wang        2023-05-16  1285  					touch_nmi_watchdog();
31a1b9d7fe768db Kefeng Wang        2023-05-16  1286  					page_count = WD_PAGE_COUNT;
31a1b9d7fe768db Kefeng Wang        2023-05-16  1287  				}
31a1b9d7fe768db Kefeng Wang        2023-05-16  1288  				swsusp_set_page_free(pfn_to_page(pfn + i));
31a1b9d7fe768db Kefeng Wang        2023-05-16  1289  			}
31a1b9d7fe768db Kefeng Wang        2023-05-16  1290  		}
31a1b9d7fe768db Kefeng Wang        2023-05-16  1291  	}
31a1b9d7fe768db Kefeng Wang        2023-05-16  1292  	spin_unlock_irqrestore(&zone->lock, flags);
31a1b9d7fe768db Kefeng Wang        2023-05-16  1293  }
31a1b9d7fe768db Kefeng Wang        2023-05-16  1294  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
