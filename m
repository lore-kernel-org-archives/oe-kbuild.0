Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796949609;
	b=Pq+jIYerMUsBNImCQX/EQWwSesiTQS5wH3+m6ObCrXm+9diHfQ8HtI15sNPMI5VvvgTi
	 fqowgBoZTKqqjE5MaefUTlkbEh4p+2nSvUTw0vYsdW9YywK/naIJRx4SDFEJ6eLKCJWnJ
	 szleaZgmrXnFqnKkAt4u73feO5K8BlhJk7XoQm6FguB6Sdgm99CX+cFhZiSJsFxwuzHG9
	 1TD0vJk1E2WrnR25y7R/hl3ywLn1niwxEPCcwRkDxhQfGC20TUS6YM9D1UWYZMQydOXSs
	 h8xn4h6gtb/yOwKcEnVBRj5E1WYXDPF2JDzqQvv87jRpDNsS+N0JdOmIcvy5WODQM+Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796949609;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=nCCesdPcSDXbPnCvwDVYARFTRVon6frBDLdhJvYsHBU=;
	b=G6MiJLkRgVCdgHDKevtFICbUW+aExR+I84KOr5GUa+xokT640q1lU6h9atiiArTZ15me
	 k37Nq7Esx6K8JDOaG0HA82ZmgIFh81lIvPzYIRaBBufGM+0Uhzz9EYfehh0QJ3qg8atGY
	 vM9U83ratKWb9yzG83vq+RiyXV/BysUDnE8Yw7Iso+pUgsVGlCxD5UmhmUIKrD8Uh+BLB
	 rLfJQXIOguXV6dPH382y+gacVzXGR2C2shbBuZ3pZLd/C9pwq8zNNmZVtMakGA2yFN6rt
	 YuyZEKF7RoAecRGyR6LywJRcp8bLXzi5yf320TZ+iJ4ZFWenqE3/ocpv1bofv2AoVvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UG7EYB6a;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1429B606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 11 Dec 2026 00:40:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1429B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=UG7EYB6a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796949608; x=1828485608;
  h=date:from:to:cc:subject:message-id;
  bh=nCCesdPcSDXbPnCvwDVYARFTRVon6frBDLdhJvYsHBU=;
  b=UG7EYB6aaZX0YU69l0/AxpmLJwK1E7eNQvZ04N4BIw52T8rZnD5JtXXW
   P0BXdgfb3huF/uymyaZm5bHynJoBmBKaPGkyWm8yeykKcOaeFioW20cwa
   QyrDH6grYouMeSWY1v7tMwu+XlNAFoMZrRFkp16BgC4qE+qSlyL/rVqmI
   EeXzYCwdbCP5KOYQyoZ8dEk3fNpjtA6CpYzPZ+YjzYi/K+HN40mVXT7mf
   /k06PAhMFvxTcg8EywjMpMkCP4GIERaWVEFptgGAy9NwIkTyg3PPk5P26
   hAi2jdylRGfhYxSP/ODmIA4aevgCWr0YzjwLXmJgToK4uQJ7lDLN3cANI
   g==;
X-CSE-ConnectionGUID: SAxeiSIFSWWKJp6XsIhVIg==
X-CSE-MsgGUID: hu60W+8ESLu97ctXhlf8qw==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="6085438"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="6085438"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 16:39:42 -0800
X-CSE-ConnectionGUID: xrkfy8PQRrq7F4Qvq458Aw==
X-CSE-MsgGUID: cXk6G8HRQKaXtGACuWgAbw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="7212175"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 10 Dec 2026 16:39:41 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbofj-000000001gV-02JC;
	Fri, 11 Dec 2026 00:39:39 +0000
Date: Fri, 11 Dec 2026 01:39:36 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [android-common:android14-kiwi-6.1 586/586]
 drivers/dma-buf/heaps/system_heap.c:347 system_heap_dma_buf_release() error:
 buffer overflow 'pools' 3 <= 3 (assuming for loop doesn't break)
Message-ID: <20261211013423.EIbiCoS7-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android14-kiwi-6.1
head:   dc191196249b9ec0c5fe9867891c26b6055a7457
commit: b882b8502c3496eb2520d2d03fa94f7e6fa23075 [586/586] ANDROID: dma-buf: system_heap: Add pagepool support to system heap
:::::: branch date: 5 hours ago
:::::: commit date: 3 years, 8 months ago
config: i386-randconfig-2200-20261210 (https://download.01.org/0day-ci/archive/20261211/20261211013423.EIbiCoS7-lkp@intel.com/config)
compiler: gcc-12 (Debian 12.4.0-5) 12.4.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261211013423.EIbiCoS7-lkp@intel.com/

smatch warnings:
drivers/dma-buf/heaps/system_heap.c:347 system_heap_dma_buf_release() error: buffer overflow 'pools' 3 <= 3 (assuming for loop doesn't break)

vim +347 drivers/dma-buf/heaps/system_heap.c

b882b8502c3496 John Stultz 2019-06-06  328  
5f9d15ca7993a6 John Stultz 2020-09-25  329  static void system_heap_dma_buf_release(struct dma_buf *dmabuf)
5f9d15ca7993a6 John Stultz 2020-09-25  330  {
5f9d15ca7993a6 John Stultz 2020-09-25  331  	struct system_heap_buffer *buffer = dmabuf->priv;
5f9d15ca7993a6 John Stultz 2020-09-25  332  	struct sg_table *table;
5f9d15ca7993a6 John Stultz 2020-09-25  333  	struct scatterlist *sg;
b882b8502c3496 John Stultz 2019-06-06  334  	int i, j;
b882b8502c3496 John Stultz 2019-06-06  335  
b882b8502c3496 John Stultz 2019-06-06  336  	/* Zero the buffer pages before adding back to the pool */
b882b8502c3496 John Stultz 2019-06-06  337  	system_heap_zero_buffer(buffer);
5f9d15ca7993a6 John Stultz 2020-09-25  338  
5f9d15ca7993a6 John Stultz 2020-09-25  339  	table = &buffer->sg_table;
679d94cd7d9008 Guangming   2021-11-26  340  	for_each_sgtable_sg(table, sg, i) {
0597bca8783840 John Stultz 2020-09-26  341  		struct page *page = sg_page(sg);
0597bca8783840 John Stultz 2020-09-26  342  
b882b8502c3496 John Stultz 2019-06-06  343  		for (j = 0; j < NUM_ORDERS; j++) {
b882b8502c3496 John Stultz 2019-06-06  344  			if (compound_order(page) == orders[j])
b882b8502c3496 John Stultz 2019-06-06  345  				break;
b882b8502c3496 John Stultz 2019-06-06  346  		}
b882b8502c3496 John Stultz 2019-06-06 @347  		dmabuf_page_pool_free(pools[j], page);
0597bca8783840 John Stultz 2020-09-26  348  	}
5f9d15ca7993a6 John Stultz 2020-09-25  349  	sg_free_table(table);
efa04fefebbd72 John Stultz 2019-12-03  350  	kfree(buffer);
efa04fefebbd72 John Stultz 2019-12-03  351  }
efa04fefebbd72 John Stultz 2019-12-03  352  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
