Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797398974;
	b=zSFdHIkoDVchg2IoZTlfz0OKT8/SBNxS4BPj91c6zeC2U6lSIJ02cs10GdxG7uO3PeZB
	 0T8ZWC+xQW85X7aaUFHL8G9QPSL8GIuV0Y1bLUZsbjJ12dJnIIXPfMdsbfWvFhJaMvRdz
	 SiA4xCYO6k2pRGyyw7LmWTjD06YH54qPfniQBIMHL1/aEn5UPHDKaQKUuKww7hYrcO2wW
	 x4Osem27psA/PokRoiTEPrx3Yq54hoDFRvPWvqoDgXb4wjBgBUj6pTf8uMjhzQJu6U3fV
	 i4KFKh1B4dWfDQBy1Sfb2DOecYUlTOFlHu2XSJ5ysFm1yziEkyE0dBeYPWMtd/xy6ag==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797398974;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=yW9rmC6PGhYnwg3e/iktU+VxE7NE/ILPhb0jOFH3DyA=;
	b=CsQ4AlbCfhOgS8JPJcDsVRFb729kkeew1TYT95t3+8bmmkyJrlANHCwWd6BIa/dDGfZ6
	 j7d3HmDilzLMPEb8m6xknsk8a/Uw38eaNfndu9miovbGy0zs2kYAyv3orZATgPR3LXc2d
	 2IlQRrfdnAjjFLO51tBeYF2hdSWVVt14oso1/saOhZAvDrd0IjB/xhh3O0HIy45Twii6r
	 SPlfKd28E2pJGwbpLMlssGVCaMZgH4wVixJfikSE4K4yWE8kD1yKIgPdKwBccFQx+lq5P
	 lnl77jc2MhTTWLAaza7s2XaHLfgkmBBtTaRPT6K/PjbmOtCBFoWN4HWt65+kgEw5qnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R2wuS6L3;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09F1D606A31D
	for <oe-kbuild@lists.linux.dev>; Wed, 16 Dec 2026 05:29:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09F1D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R2wuS6L3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797398974; x=1828934974;
  h=date:from:to:cc:subject:message-id;
  bh=yW9rmC6PGhYnwg3e/iktU+VxE7NE/ILPhb0jOFH3DyA=;
  b=R2wuS6L3oExv/Ln7ug85EASZJDYiVzzwXm+jt4jmjhQpSqagU4vkm8Da
   D2RgOGrIczCQ10Ei2eYWCjXBhSaCshYAy/oRUInDP5eKhnrHqDO38HgBy
   I2o4fGSakpjr779o7l9wSQJUa2XpHOIp4gBhbD7WsTDYKRe+se3t/QloI
   +eA6HjMFQWW0nqhlhl4tPRNowalUlU4abuFjJapOxIUm7AZKUutti1yYo
   SDWE9JD2KnYlQovCJY6Yx2h5gctxW1GumcYwZV4OBRNmegwPjxDWtcuPv
   mjM6zk71k+zUcZ/Ur3XpsIS6zO6jTXU6UirE83pcfYPMuLDHXXu49ATLh
   A==;
X-CSE-ConnectionGUID: mVtmPzCRRHq1kv0pAY2yuQ==
X-CSE-MsgGUID: 31+c7DDwRQS5oWBQnxzOdQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6420539"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6420539"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 21:29:33 -0800
X-CSE-ConnectionGUID: jMwYMvYQTW6Oeotg9C4CmA==
X-CSE-MsgGUID: ZC8Pvw9nSdeCFRL23/404g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17399667"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 15 Dec 2026 21:29:32 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdhZw-000000003XH-3Xhe;
	Wed, 16 Dec 2026 05:29:28 +0000
Date: Wed, 16 Dec 2026 06:29:24 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [vkoul-dmaengine:next 21/57]
 crypto/async_tx/async_raid6_recov.c:35 async_sum_product() error: we
 previously assumed 'chan' could be null (see line 31)
Message-ID: <20261216062452.z8BKnpqu-lkp@intel.com>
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
TO: Frank Li <Frank.Li@nxp.com>
CC: Vinod Koul <vkoul@kernel.org>
CC: Peng Fan <peng.fan@nxp.com>
CC: Dave Jiang <dave.jiang@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git next
head:   aa87fca19b232da913ceff669c8d1a41a2ec7ea7
commit: 969dab1e9435772dd900fd51c130e3d75c4a7a71 [21/57] async_tx: use dmaengine_get_dma_device() instead of chan->device->dev
:::::: branch date: 17 hours ago
:::::: commit date: 19 hours ago
config: um-randconfig-2200-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216062452.z8BKnpqu-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 2026b46b7de9262c76a75cc97c8daf3af7bc261e)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261216062452.z8BKnpqu-lkp@intel.com/

New smatch warnings:
crypto/async_tx/async_raid6_recov.c:35 async_sum_product() error: we previously assumed 'chan' could be null (see line 31)
crypto/async_tx/async_raid6_recov.c:104 async_mult() error: we previously assumed 'chan' could be null (see line 99)
crypto/async_tx/async_xor.c:186 async_xor_offs() error: we previously assumed 'chan' could be null (see line 181)
crypto/async_tx/async_memcpy.c:47 async_memcpy() error: we previously assumed 'chan' could be null (see line 42)

Old smatch warnings:
crypto/async_tx/async_xor.c:320 async_xor_val_offs() error: we previously assumed 'chan' could be null (see line 314)

vim +/chan +35 crypto/async_tx/async_raid6_recov.c

0a82a6239beecc9 Dan Williams              2009-07-14   17  
0a82a6239beecc9 Dan Williams              2009-07-14   18  static struct dma_async_tx_descriptor *
4f86ff5580fa692 Yufen Yu                  2020-08-20   19  async_sum_product(struct page *dest, unsigned int d_off,
4f86ff5580fa692 Yufen Yu                  2020-08-20   20  		struct page **srcs, unsigned int *src_offs, unsigned char *coef,
0a82a6239beecc9 Dan Williams              2009-07-14   21  		size_t len, struct async_submit_ctl *submit)
0a82a6239beecc9 Dan Williams              2009-07-14   22  {
0a82a6239beecc9 Dan Williams              2009-07-14   23  	struct dma_chan *chan = async_tx_find_channel(submit, DMA_PQ,
0a82a6239beecc9 Dan Williams              2009-07-14   24  						      &dest, 1, srcs, 2, len);
0a82a6239beecc9 Dan Williams              2009-07-14   25  	struct dma_device *dma = chan ? chan->device : NULL;
3bbdd49872931b8 Dan Williams              2013-10-18   26  	struct dmaengine_unmap_data *unmap = NULL;
0a82a6239beecc9 Dan Williams              2009-07-14   27  	const u8 *amul, *bmul;
0a82a6239beecc9 Dan Williams              2009-07-14   28  	u8 ax, bx;
0a82a6239beecc9 Dan Williams              2009-07-14   29  	u8 *a, *b, *c;
0a82a6239beecc9 Dan Williams              2009-07-14   30  
33be173da109968 Frank Li                  2026-10-15  @31  	if (chan)
33be173da109968 Frank Li                  2026-10-15   32  		unmap = dmaengine_get_unmap_data(chan, 3, GFP_NOWAIT);
3bbdd49872931b8 Dan Williams              2013-10-18   33  
3bbdd49872931b8 Dan Williams              2013-10-18   34  	if (unmap) {
969dab1e9435772 Frank Li                  2026-11-03  @35  		struct device *dev = dmaengine_get_dma_device(chan);
3bbdd49872931b8 Dan Williams              2013-10-18   36  		dma_addr_t pq[2];
0a82a6239beecc9 Dan Williams              2009-07-14   37  		struct dma_async_tx_descriptor *tx;
0776ae7b8978212 Bartlomiej Zolnierkiewicz 2013-10-18   38  		enum dma_ctrl_flags dma_flags = DMA_PREP_PQ_DISABLE_P;
0a82a6239beecc9 Dan Williams              2009-07-14   39  
0403e3827788d87 Dan Williams              2009-09-08   40  		if (submit->flags & ASYNC_TX_FENCE)
0403e3827788d87 Dan Williams              2009-09-08   41  			dma_flags |= DMA_PREP_FENCE;
4f86ff5580fa692 Yufen Yu                  2020-08-20   42  		unmap->addr[0] = dma_map_page(dev, srcs[0], src_offs[0],
4f86ff5580fa692 Yufen Yu                  2020-08-20   43  						len, DMA_TO_DEVICE);
4f86ff5580fa692 Yufen Yu                  2020-08-20   44  		unmap->addr[1] = dma_map_page(dev, srcs[1], src_offs[1],
4f86ff5580fa692 Yufen Yu                  2020-08-20   45  						len, DMA_TO_DEVICE);
3bbdd49872931b8 Dan Williams              2013-10-18   46  		unmap->to_cnt = 2;
3bbdd49872931b8 Dan Williams              2013-10-18   47  
4f86ff5580fa692 Yufen Yu                  2020-08-20   48  		unmap->addr[2] = dma_map_page(dev, dest, d_off,
4f86ff5580fa692 Yufen Yu                  2020-08-20   49  						len, DMA_BIDIRECTIONAL);
3bbdd49872931b8 Dan Williams              2013-10-18   50  		unmap->bidi_cnt = 1;
3bbdd49872931b8 Dan Williams              2013-10-18   51  		/* engine only looks at Q, but expects it to follow P */
3bbdd49872931b8 Dan Williams              2013-10-18   52  		pq[1] = unmap->addr[2];
3bbdd49872931b8 Dan Williams              2013-10-18   53  
3bbdd49872931b8 Dan Williams              2013-10-18   54  		unmap->len = len;
3bbdd49872931b8 Dan Williams              2013-10-18   55  		tx = dma->device_prep_dma_pq(chan, pq, unmap->addr, 2, coef,
0a82a6239beecc9 Dan Williams              2009-07-14   56  					     len, dma_flags);
0a82a6239beecc9 Dan Williams              2009-07-14   57  		if (tx) {
3bbdd49872931b8 Dan Williams              2013-10-18   58  			dma_set_unmap(tx, unmap);
0a82a6239beecc9 Dan Williams              2009-07-14   59  			async_tx_submit(chan, tx, submit);
3bbdd49872931b8 Dan Williams              2013-10-18   60  			dmaengine_unmap_put(unmap);
0a82a6239beecc9 Dan Williams              2009-07-14   61  			return tx;
0a82a6239beecc9 Dan Williams              2009-07-14   62  		}
1f6672d44c1ae74 Dan Williams              2009-09-21   63  
1f6672d44c1ae74 Dan Williams              2009-09-21   64  		/* could not get a descriptor, unmap and fall through to
1f6672d44c1ae74 Dan Williams              2009-09-21   65  		 * the synchronous path
1f6672d44c1ae74 Dan Williams              2009-09-21   66  		 */
3bbdd49872931b8 Dan Williams              2013-10-18   67  		dmaengine_unmap_put(unmap);
0a82a6239beecc9 Dan Williams              2009-07-14   68  	}
0a82a6239beecc9 Dan Williams              2009-07-14   69  
0a82a6239beecc9 Dan Williams              2009-07-14   70  	/* run the operation synchronously */
0a82a6239beecc9 Dan Williams              2009-07-14   71  	async_tx_quiesce(&submit->depend_tx);
0a82a6239beecc9 Dan Williams              2009-07-14   72  	amul = raid6_gfmul[coef[0]];
0a82a6239beecc9 Dan Williams              2009-07-14   73  	bmul = raid6_gfmul[coef[1]];
4f86ff5580fa692 Yufen Yu                  2020-08-20   74  	a = page_address(srcs[0]) + src_offs[0];
4f86ff5580fa692 Yufen Yu                  2020-08-20   75  	b = page_address(srcs[1]) + src_offs[1];
4f86ff5580fa692 Yufen Yu                  2020-08-20   76  	c = page_address(dest) + d_off;
0a82a6239beecc9 Dan Williams              2009-07-14   77  
0a82a6239beecc9 Dan Williams              2009-07-14   78  	while (len--) {
0a82a6239beecc9 Dan Williams              2009-07-14   79  		ax    = amul[*a++];
0a82a6239beecc9 Dan Williams              2009-07-14   80  		bx    = bmul[*b++];
0a82a6239beecc9 Dan Williams              2009-07-14   81  		*c++ = ax ^ bx;
0a82a6239beecc9 Dan Williams              2009-07-14   82  	}
0a82a6239beecc9 Dan Williams              2009-07-14   83  
0a82a6239beecc9 Dan Williams              2009-07-14   84  	return NULL;
0a82a6239beecc9 Dan Williams              2009-07-14   85  }
0a82a6239beecc9 Dan Williams              2009-07-14   86  
0a82a6239beecc9 Dan Williams              2009-07-14   87  static struct dma_async_tx_descriptor *
4f86ff5580fa692 Yufen Yu                  2020-08-20   88  async_mult(struct page *dest, unsigned int d_off, struct page *src,
4f86ff5580fa692 Yufen Yu                  2020-08-20   89  		unsigned int s_off, u8 coef, size_t len,
0a82a6239beecc9 Dan Williams              2009-07-14   90  		struct async_submit_ctl *submit)
0a82a6239beecc9 Dan Williams              2009-07-14   91  {
0a82a6239beecc9 Dan Williams              2009-07-14   92  	struct dma_chan *chan = async_tx_find_channel(submit, DMA_PQ,
0a82a6239beecc9 Dan Williams              2009-07-14   93  						      &dest, 1, &src, 1, len);
0a82a6239beecc9 Dan Williams              2009-07-14   94  	struct dma_device *dma = chan ? chan->device : NULL;
3bbdd49872931b8 Dan Williams              2013-10-18   95  	struct dmaengine_unmap_data *unmap = NULL;
0a82a6239beecc9 Dan Williams              2009-07-14   96  	const u8 *qmul; /* Q multiplier table */
0a82a6239beecc9 Dan Williams              2009-07-14   97  	u8 *d, *s;
0a82a6239beecc9 Dan Williams              2009-07-14   98  
33be173da109968 Frank Li                  2026-10-15  @99  	if (chan)
33be173da109968 Frank Li                  2026-10-15  100  		unmap = dmaengine_get_unmap_data(chan, 3, GFP_NOWAIT);
3bbdd49872931b8 Dan Williams              2013-10-18  101  
3bbdd49872931b8 Dan Williams              2013-10-18  102  	if (unmap) {
0a82a6239beecc9 Dan Williams              2009-07-14  103  		dma_addr_t dma_dest[2];
969dab1e9435772 Frank Li                  2026-11-03 @104  		struct device *dev = dmaengine_get_dma_device(chan);
0a82a6239beecc9 Dan Williams              2009-07-14  105  		struct dma_async_tx_descriptor *tx;
0776ae7b8978212 Bartlomiej Zolnierkiewicz 2013-10-18  106  		enum dma_ctrl_flags dma_flags = DMA_PREP_PQ_DISABLE_P;
0a82a6239beecc9 Dan Williams              2009-07-14  107  
0403e3827788d87 Dan Williams              2009-09-08  108  		if (submit->flags & ASYNC_TX_FENCE)
0403e3827788d87 Dan Williams              2009-09-08  109  			dma_flags |= DMA_PREP_FENCE;
4f86ff5580fa692 Yufen Yu                  2020-08-20  110  		unmap->addr[0] = dma_map_page(dev, src, s_off,
4f86ff5580fa692 Yufen Yu                  2020-08-20  111  						len, DMA_TO_DEVICE);
3bbdd49872931b8 Dan Williams              2013-10-18  112  		unmap->to_cnt++;
4f86ff5580fa692 Yufen Yu                  2020-08-20  113  		unmap->addr[1] = dma_map_page(dev, dest, d_off,
4f86ff5580fa692 Yufen Yu                  2020-08-20  114  						len, DMA_BIDIRECTIONAL);
3bbdd49872931b8 Dan Williams              2013-10-18  115  		dma_dest[1] = unmap->addr[1];
3bbdd49872931b8 Dan Williams              2013-10-18  116  		unmap->bidi_cnt++;
3bbdd49872931b8 Dan Williams              2013-10-18  117  		unmap->len = len;
3bbdd49872931b8 Dan Williams              2013-10-18  118  
3bbdd49872931b8 Dan Williams              2013-10-18  119  		/* this looks funny, but the engine looks for Q at
3bbdd49872931b8 Dan Williams              2013-10-18  120  		 * dma_dest[1] and ignores dma_dest[0] as a dest
3bbdd49872931b8 Dan Williams              2013-10-18  121  		 * due to DMA_PREP_PQ_DISABLE_P
3bbdd49872931b8 Dan Williams              2013-10-18  122  		 */
3bbdd49872931b8 Dan Williams              2013-10-18  123  		tx = dma->device_prep_dma_pq(chan, dma_dest, unmap->addr,
3bbdd49872931b8 Dan Williams              2013-10-18  124  					     1, &coef, len, dma_flags);
3bbdd49872931b8 Dan Williams              2013-10-18  125  
0a82a6239beecc9 Dan Williams              2009-07-14  126  		if (tx) {
3bbdd49872931b8 Dan Williams              2013-10-18  127  			dma_set_unmap(tx, unmap);
3bbdd49872931b8 Dan Williams              2013-10-18  128  			dmaengine_unmap_put(unmap);
0a82a6239beecc9 Dan Williams              2009-07-14  129  			async_tx_submit(chan, tx, submit);
0a82a6239beecc9 Dan Williams              2009-07-14  130  			return tx;
0a82a6239beecc9 Dan Williams              2009-07-14  131  		}
1f6672d44c1ae74 Dan Williams              2009-09-21  132  
1f6672d44c1ae74 Dan Williams              2009-09-21  133  		/* could not get a descriptor, unmap and fall through to
1f6672d44c1ae74 Dan Williams              2009-09-21  134  		 * the synchronous path
1f6672d44c1ae74 Dan Williams              2009-09-21  135  		 */
3bbdd49872931b8 Dan Williams              2013-10-18  136  		dmaengine_unmap_put(unmap);
0a82a6239beecc9 Dan Williams              2009-07-14  137  	}
0a82a6239beecc9 Dan Williams              2009-07-14  138  
0a82a6239beecc9 Dan Williams              2009-07-14  139  	/* no channel available, or failed to allocate a descriptor, so
0a82a6239beecc9 Dan Williams              2009-07-14  140  	 * perform the operation synchronously
0a82a6239beecc9 Dan Williams              2009-07-14  141  	 */
0a82a6239beecc9 Dan Williams              2009-07-14  142  	async_tx_quiesce(&submit->depend_tx);
0a82a6239beecc9 Dan Williams              2009-07-14  143  	qmul  = raid6_gfmul[coef];
4f86ff5580fa692 Yufen Yu                  2020-08-20  144  	d = page_address(dest) + d_off;
4f86ff5580fa692 Yufen Yu                  2020-08-20  145  	s = page_address(src) + s_off;
0a82a6239beecc9 Dan Williams              2009-07-14  146  
0a82a6239beecc9 Dan Williams              2009-07-14  147  	while (len--)
0a82a6239beecc9 Dan Williams              2009-07-14  148  		*d++ = qmul[*s++];
0a82a6239beecc9 Dan Williams              2009-07-14  149  
0a82a6239beecc9 Dan Williams              2009-07-14  150  	return NULL;
0a82a6239beecc9 Dan Williams              2009-07-14  151  }
0a82a6239beecc9 Dan Williams              2009-07-14  152  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
