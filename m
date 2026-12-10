Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796945261;
	b=0sS/5t1qfKW4v++FpMSI5S/errTavZ6OCvL/tVvfsNtSVR6AwI4nrEvVHR2TEzB6j6Qy
	 5wdR4iYd/gd/c7GiknJ5hdBoUltbBHn6+cBtaAsywepWXXJJWGFLAk6xA8yV7SmC+XDTD
	 8nQDnTPKw8SeAWBKeQ9qRRPcNHLnECA7J7Bf2wTk5AATVPR3VJcy3ImXmk9wOqYcZ5OZr
	 E9IBGEQA03tPCxaMlIfaO0gACeXkHW+2kRNJnLsvch3Hnzz2JkDNDLMlTOJ3zj7FuNOWl
	 QtKS8oIWWPRP0oY+O122bfijqiznkNBAY7ufg5DlUwGGljbC/SbTurNwrici5Vu5jHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796945261;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ISbdhiBVjbAAcL98TvL1HbrubGhuUov3GHT3GxSBFJM=;
	b=rN0RrFC6GkepkZDvl27TB/tUpOLxGyovedk5KT5coKXoxd2Ab23cM8AbA6uNIE+eMm5Q
	 lBxLzF1XPD6Gf0ya2BG6pT7fyAz0OMYPG9gvvLB1D+k/47qrR3bi3t2XwvQbo6+KNgLLy
	 13gJVJe2oKrfdDzukQsF3LQATqtMbfEoELgzLBYQ32NJGsD+1TWhGZuUXUuT4TBXpAMGY
	 hwh0Z5hvgqHYNLHgLSDsxK2u7I+4QOVLLnMaGI1ljgIbdtbBdC7xmVQuOu0809VncEWfM
	 0ihswq9b/lspccSfB1ZDk4OIaVaiiRg81exFoajyD+BetcQNCgj6s/Y94XkmLzBt+zg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XleiQXL4;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DC3B606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 10 Dec 2026 23:27:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DC3B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XleiQXL4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796945260; x=1828481260;
  h=date:from:to:cc:subject:message-id;
  bh=ISbdhiBVjbAAcL98TvL1HbrubGhuUov3GHT3GxSBFJM=;
  b=XleiQXL4/T16ElxHUoIKIplskY+2gccThkCLFcceDvekOuNxDXcJ0oK1
   IJqMji2FlV3ZMcVCs3PKnp6EfnFwG6dBS/Of8gCpKrWMoiO9COP/j83im
   ZTxbqK1QW89F575t3RX7/LXCkZ3EuJModXnmjWbkiKkVxCbXnNyKOjt77
   9PglePnwNBGIq1JQIohcLkw4G0zN2Uo3P+fO4nflRcMAbRJihbF4oPYdi
   lyE7uhVzZURQ0PHW1WInMQ7OY+imDoZecs7aDlIjw9kYRQzNTiL22z+hU
   IWdwE9qJsCeIKrKlXHHJpU2oUpdcvIHHazq0nDKC9ZI8Wt7+7ELVVPzJQ
   g==;
X-CSE-ConnectionGUID: sOBOCIwCT5yWPpv+9ns9Fg==
X-CSE-MsgGUID: 3WmVfDEkTdCMdoHu4XfqvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11992"; a="5882609"
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="5882609"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 15:27:40 -0800
X-CSE-ConnectionGUID: aA7Q5D3JRoO3UPqAWHJVcQ==
X-CSE-MsgGUID: qCisKh8oQY+6S8fCC1puZg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,91,1794902400"; 
   d="scan'208";a="15490534"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 10 Dec 2026 15:27:39 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbnY0-000000001ex-2rOQ;
	Thu, 10 Dec 2026 23:27:36 +0000
Date: Fri, 11 Dec 2026 00:27:33 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [android-common:android14-kiwi-6.1 586/586]
 drivers/dma-buf/heaps/page_pool.c:116 dmabuf_page_pool_create() warn: use
 'gfp_mask' here instead of GFP_KERNEL?
Message-ID: <20261211001423.WJ5FKpI1-lkp@intel.com>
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
commit: 70ad75e771d15cdf21f43548ee47bb38b4c2f564 [586/586] ANDROID: dma-heap: Make the page-pool library built-in
:::::: branch date: 4 hours ago
:::::: commit date: 3 years, 8 months ago
config: i386-randconfig-2200-20261210 (https://download.01.org/0day-ci/archive/20261211/20261211001423.WJ5FKpI1-lkp@intel.com/config)
compiler: gcc-12 (Debian 12.4.0-5) 12.4.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261211001423.WJ5FKpI1-lkp@intel.com/

smatch warnings:
drivers/dma-buf/heaps/page_pool.c:116 dmabuf_page_pool_create() warn: use 'gfp_mask' here instead of GFP_KERNEL?

vim +/gfp_mask +116 drivers/dma-buf/heaps/page_pool.c

d3b59a75e86384 John Stultz 2020-10-02  113  
d3b59a75e86384 John Stultz 2020-10-02  114  struct dmabuf_page_pool *dmabuf_page_pool_create(gfp_t gfp_mask, unsigned int order)
d3b59a75e86384 John Stultz 2020-10-02  115  {
d3b59a75e86384 John Stultz 2020-10-02 @116  	struct dmabuf_page_pool *pool = kmalloc(sizeof(*pool), GFP_KERNEL);
d3b59a75e86384 John Stultz 2020-10-02  117  	int i;
d3b59a75e86384 John Stultz 2020-10-02  118  
d3b59a75e86384 John Stultz 2020-10-02  119  	if (!pool)
d3b59a75e86384 John Stultz 2020-10-02  120  		return NULL;
d3b59a75e86384 John Stultz 2020-10-02  121  
d3b59a75e86384 John Stultz 2020-10-02  122  	for (i = 0; i < POOL_TYPE_SIZE; i++) {
d3b59a75e86384 John Stultz 2020-10-02  123  		pool->count[i] = 0;
d3b59a75e86384 John Stultz 2020-10-02  124  		INIT_LIST_HEAD(&pool->items[i]);
d3b59a75e86384 John Stultz 2020-10-02  125  	}
d3b59a75e86384 John Stultz 2020-10-02  126  	pool->gfp_mask = gfp_mask | __GFP_COMP;
d3b59a75e86384 John Stultz 2020-10-02  127  	pool->order = order;
d3b59a75e86384 John Stultz 2020-10-02  128  	mutex_init(&pool->mutex);
d3b59a75e86384 John Stultz 2020-10-02  129  
d3b59a75e86384 John Stultz 2020-10-02  130  	mutex_lock(&pool_list_lock);
d3b59a75e86384 John Stultz 2020-10-02  131  	list_add(&pool->list, &pool_list);
d3b59a75e86384 John Stultz 2020-10-02  132  	mutex_unlock(&pool_list_lock);
d3b59a75e86384 John Stultz 2020-10-02  133  
d3b59a75e86384 John Stultz 2020-10-02  134  	return pool;
d3b59a75e86384 John Stultz 2020-10-02  135  }
d3b59a75e86384 John Stultz 2020-10-02  136  EXPORT_SYMBOL_GPL(dmabuf_page_pool_create);
d3b59a75e86384 John Stultz 2020-10-02  137  

:::::: The code at line 116 was first introduced by commit
:::::: d3b59a75e86384b6d5302159fa89446ead81e71e ANDROID: dma-buf: heaps: Add a shrinker controlled page pool

:::::: TO: John Stultz <john.stultz@linaro.org>
:::::: CC: Greg Kroah-Hartman <gregkh@google.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
