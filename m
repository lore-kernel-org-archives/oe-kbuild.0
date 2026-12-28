Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798436122;
	b=2LJdRK2TWtLYXeh4/4jO0zNdPjiS6no7IDYT0nB0qvgG9XTWHX6/spn/VkRZ2UpnP+Ri
	 L96S16VBD4OVlHNwsx8W312mQS4HJGV7uyI6nc8HHNWLb+Q3GcEpnDdkAxcSattT7HTmD
	 cM24qao/SiOMXrE+8CQiLvJjIc38En8masZblGdet+zQuiNJ0dIaNV/AKFD9Ge312zk6+
	 bjAlaLgpjaLtdfRxh6Xsz6fWHqgPe3wuVh0oXdejwIxRIDmUYi3fjVv9Pi4gR880POb/H
	 HSCqW03sz2pYK7D20SPFG9YXmyTvkLsSYxkRBg7VDlPaGlvLwm9fQH9LKPYDjpcLm+g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798436122;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=v30aOd353Zbtx3DdC+2vBYBn3/s1850yLcg34ZmfSog=;
	b=imVSxphvjU+pT67vFdDxBzHbUME69ZQik0+OHaL/+5/16vrkvQFhKgiBljwxQ9DXHEel
	 E9x0De9afl6RBplIIr90Zltq6T8anZg6rx4ewxiR10r1FWFIL5S84CBZWdlWdOMj9jp0P
	 4lSHmiJ4o0TOXbdzAAoMbwYJ1eOw1zYBucbKS4eUpUVEAHL+OTwK0+SLjr8KXoESlMQe+
	 hyzHFaYYbE97ByiPvEF+ocjmtFMjl9+a71mtiyD1K/oSCU8kwv+zeWjvVPbt7oMatbtR5
	 KpuDpA7qkQxxcLjutAe7uJSv/qyis62n1o1F7rMtTq7cRcV9qAvxDiibznvZikuFWtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MnYxmLSf;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 10243606A31F
	for <oe-kbuild@lists.linux.dev>; Mon, 28 Dec 2026 05:35:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 10243606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=MnYxmLSf
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798436121; x=1829972121;
  h=date:from:to:cc:subject:message-id;
  bh=v30aOd353Zbtx3DdC+2vBYBn3/s1850yLcg34ZmfSog=;
  b=MnYxmLSf6zxjZKQ3hbw7VePTRI999zqHLpf07nx6sDCoPSswKlccePt4
   wzJpLtCFZOxIT6nS7WkxBHT+QjtJ/DCqtT6jg1X8DmOT0xQiDuZIClttt
   hXcnfbkWCAFohT/sunelEcaf7s1P429LQqQXqoN5gbXfPkx0LEZ89B+6f
   A/8whsvzmqRzvKfPQOoAjRfhfRMaM0e17LQDPsh7C5940ZtmZeI86dfGe
   G21pbBczoSQ1VA4mCKv1dU6FArhDqU0+Nz2EITZko6H2z1Lm2wCIN0apz
   eQMf8JNmn+FrW3NJKk4ZPctRlBJ3AcAayTiN9x7+si25aQHfIROYlrcrc
   w==;
X-CSE-ConnectionGUID: QwjqMbQkQOuWwM5gOHtkoA==
X-CSE-MsgGUID: Yb/t83u4Qmyv9sNtAYhTRQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12008"; a="7314723"
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="7314723"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 27 Dec 2026 21:35:19 -0800
X-CSE-ConnectionGUID: NS++3FqBTTq/a2z5uo79lg==
X-CSE-MsgGUID: AR5eRo7ZRE6C9tCvSaynKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,131,1794902400"; 
   d="scan'208";a="21806020"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 27 Dec 2026 21:35:17 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xi3O6-000000003dz-13Oy;
	Mon, 28 Dec 2026 05:35:14 +0000
Date: Mon, 28 Dec 2026 06:34:41 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: drivers/infiniband/hw/mlx5/devx.c:2544 deliver_event()
 error: __memcpy() 'event_data->hdr.out_data' too small (8 vs 64)
Message-ID: <20261228063247.qoDI2H4s-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: Marco Elver <elver@google.com>
CC: "Vlastimil Babka (SUSE)" <vbabka@kernel.org>
CC: "Harry Yoo (Oracle)" <harry@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   a79543c10b2022bbe6bc557a4c2f945f3b959e9e
commit: feb662d9168b63e1d4c02671ec96005410c6f3ce slab: support for compiler-assisted type-based slab cache partitioning
date:   8 months ago
:::::: branch date: 4 days ago
:::::: commit date: 8 months ago
config: arm-randconfig-2200-20261228 (https://download.01.org/0day-ci/archive/20261228/20261228063247.qoDI2H4s-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 12.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: feb662d9168b ("slab: support for compiler-assisted type-based slab cache partitioning")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261228063247.qoDI2H4s-lkp@intel.com/

New smatch warnings:
drivers/infiniband/hw/mlx5/devx.c:2544 deliver_event() error: __memcpy() 'event_data->hdr.out_data' too small (8 vs 64)

Old smatch warnings:
drivers/infiniband/hw/mlx5/devx.c:2890 devx_async_event_read() error: copy_to_user() 'event_data' too small (8 vs 72)

vim +2544 drivers/infiniband/hw/mlx5/devx.c

5ec9d8ee87c627 Yishai Hadas    2019-06-30  2510  
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2511  static int deliver_event(struct devx_event_subscription *event_sub,
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2512  			 const void *data)
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2513  {
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2514  	struct devx_async_event_file *ev_file;
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2515  	struct devx_async_event_data *event_data;
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2516  	unsigned long flags;
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2517  
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2518  	ev_file = event_sub->ev_file;
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2519  
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2520  	if (ev_file->omit_data) {
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2521  		spin_lock_irqsave(&ev_file->lock, flags);
a8af8694a5e8dd Yishai Hadas    2020-02-12  2522  		if (!list_empty(&event_sub->event_list) ||
a8af8694a5e8dd Yishai Hadas    2020-02-12  2523  		    ev_file->is_destroyed) {
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2524  			spin_unlock_irqrestore(&ev_file->lock, flags);
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2525  			return 0;
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2526  		}
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2527  
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2528  		list_add_tail(&event_sub->event_list, &ev_file->event_list);
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2529  		spin_unlock_irqrestore(&ev_file->lock, flags);
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2530  		wake_up_interruptible(&ev_file->poll_wait);
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2531  		return 0;
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2532  	}
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2533  
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2534  	event_data = kzalloc(sizeof(*event_data) + sizeof(struct mlx5_eqe),
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2535  			     GFP_ATOMIC);
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2536  	if (!event_data) {
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2537  		spin_lock_irqsave(&ev_file->lock, flags);
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2538  		ev_file->is_overflow_err = 1;
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2539  		spin_unlock_irqrestore(&ev_file->lock, flags);
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2540  		return -ENOMEM;
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2541  	}
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2542  
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2543  	event_data->hdr.cookie = event_sub->cookie;
5ec9d8ee87c627 Yishai Hadas    2019-06-30 @2544  	memcpy(event_data->hdr.out_data, data, sizeof(struct mlx5_eqe));
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2545  
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2546  	spin_lock_irqsave(&ev_file->lock, flags);
f7c8416ccea52b Jason Gunthorpe 2020-01-08  2547  	if (!ev_file->is_destroyed)
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2548  		list_add_tail(&event_data->list, &ev_file->event_list);
f7c8416ccea52b Jason Gunthorpe 2020-01-08  2549  	else
f7c8416ccea52b Jason Gunthorpe 2020-01-08  2550  		kfree(event_data);
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2551  	spin_unlock_irqrestore(&ev_file->lock, flags);
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2552  	wake_up_interruptible(&ev_file->poll_wait);
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2553  
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2554  	return 0;
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2555  }
5ec9d8ee87c627 Yishai Hadas    2019-06-30  2556  

:::::: The code at line 2544 was first introduced by commit
:::::: 5ec9d8ee87c627a2c981d871e41f6e2a942f53fd IB/mlx5: Implement DEVX dispatching event

:::::: TO: Yishai Hadas <yishaih@mellanox.com>
:::::: CC: Jason Gunthorpe <jgg@mellanox.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
