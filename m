Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797392792;
	b=vOxrDMrPaEJA2JuPJ4mU6cH0vo2i6DsTSdBr6h7AXTBnpycg7ifaEALM5sBV60P9hsTt
	 vLxh4sS8WfXMn5US/iNwD31VSK4yWYEjsiyxoMMRwBV19J56zDsQOiuZfHGvsf+6zT0EI
	 hU8/3Oz11oSZ+1YD+CSvBF7s1i1SJbKtMbeplUS13/bMVixLiVCeuKcwWQU0xZAx8hOtc
	 bWOEj6FrXA4hijGArQ7xhhw+EUbsfeaVgGi6X9tsl89Tp8EUPwgGj75XDMYE+2YCbQ/7m
	 cVv0SmRpUGBezqRdHMoPlX4j9KpwFqAgbnfGmNuaDnSMo8HbwmmDUfq4Pw4NT30k+8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797392792;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=KjVLov/u3NfrFzbXUg1UEDyXEVCdX0tNFBKOLsjqxic=;
	b=RU4QrgKWW6lfl4YdLiEt0STwW7yhZmrErpFofHHfLSM/c1kvfwHvKghU8rMjc+x9q2Tt
	 EhfNMV2gQiAFK0P2bdzQCIsekiEKgKt7ntnW5sBXpeOuTqdEEryqp8xUvfsSTIfRcpdFq
	 FKpCvkdPPDWKm0pimV/d77SIfT1MqTn+0xEiM50uy+AgTAd6RdXm7nR7uxef9A/XFNPk7
	 q/hzsJWFkuhPkod/6lv0Sa+94TyciXMzHf4jFpKuFXXPLfYm0yjyOAdkY1uC+dRAbl6MV
	 256tt7XbzslF1D5k6gUyUrU4TcNfg7FnGERQsK1aZqs58VyG0l6MA4dSHeT4C2fIv7A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NIqoidox;
	arc=none smtp.remote-ip=192.198.163.13
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6FB8606A31D
	for <oe-kbuild@lists.linux.dev>; Wed, 16 Dec 2026 03:46:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6FB8606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=NIqoidox
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797392792; x=1828928792;
  h=date:from:to:cc:subject:message-id;
  bh=KjVLov/u3NfrFzbXUg1UEDyXEVCdX0tNFBKOLsjqxic=;
  b=NIqoidoxU4NKhyGjOLYvMMZzzFQEZI63FDCnRv2GnceIuQhPmWZOyMmy
   /MCJqlNpcSZX7R6uzdUb3/IU3de3WITfWfOcNKMVt78OOZkiFPqJP/vzN
   BMvteI90znx4+uZ4O98woKttvWzWF+hjufaLIMb43xc0aKCWLpfrjHdfo
   XlrOwruNZCYSKmBnNTbuNMy5IayLCpz3AmKrW8DdqVLnfIp5fvbwV0oNG
   c6Hf7bHf3EzAgjuV9a2em//XkaQ6WwcnX8v3mTouMM/e0qJiQpRQos7wW
   lSDCqyFy0esh3xCj0b68XtNTnQoLisPZseZ4bTkyCCHzkpN7sbGsY2X7L
   A==;
X-CSE-ConnectionGUID: W6BsucP7SyW7NJbB3mL0dA==
X-CSE-MsgGUID: QBFCiQIoTqeVHAKg309l6A==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6460446"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="6460446"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by fmvoesa107.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 19:46:30 -0800
X-CSE-ConnectionGUID: G3rkQ8RuTzexHmFJBN3lUA==
X-CSE-MsgGUID: +AODyaLDSIql/jNyl1NN/A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17281125"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 15 Dec 2026 19:46:29 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdfyE-000000003WB-11hW;
	Wed, 16 Dec 2026 03:46:26 +0000
Date: Wed, 16 Dec 2026 04:45:55 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [vkoul-dmaengine:next 14/57] crypto/async_tx/async_pq.c:195
 async_gen_syndrome() error: we previously assumed 'chan' could be null (see
 line 190)
Message-ID: <20261216044037.8XRiNtpU-lkp@intel.com>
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

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/vkoul/dmaengine.git next
head:   aa87fca19b232da913ceff669c8d1a41a2ec7ea7
commit: 58cb653c05ddd38fdfcda30e20936ebe6a4b4eb6 [14/57] dmaengine: replace dma_maxqp() with dmaengine_maxpq() taking struct dma_chan *
:::::: branch date: 15 hours ago
:::::: commit date: 17 hours ago
config: um-randconfig-2200-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216044037.8XRiNtpU-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 2026b46b7de9262c76a75cc97c8daf3af7bc261e)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261216044037.8XRiNtpU-lkp@intel.com/

New smatch warnings:
crypto/async_tx/async_pq.c:195 async_gen_syndrome() error: we previously assumed 'chan' could be null (see line 190)

Old smatch warnings:
crypto/async_tx/async_pq.c:315 async_syndrome_val() error: we previously assumed 'chan' could be null (see line 312)

vim +/chan +195 crypto/async_tx/async_pq.c

d69454bc9fdfb63 Yufen Yu           2020-08-20  155  
b2f46fd8ef3dff2 Dan Williams       2009-07-14  156  /**
b2f46fd8ef3dff2 Dan Williams       2009-07-14  157   * async_gen_syndrome - asynchronously calculate a raid6 syndrome
b2f46fd8ef3dff2 Dan Williams       2009-07-14  158   * @blocks: source blocks from idx 0..disks-3, P @ disks-2 and Q @ disks-1
d69454bc9fdfb63 Yufen Yu           2020-08-20  159   * @offsets: offset array into each block (src and dest) to start transaction
b2f46fd8ef3dff2 Dan Williams       2009-07-14  160   * @disks: number of blocks (including missing P or Q, see below)
b2f46fd8ef3dff2 Dan Williams       2009-07-14  161   * @len: length of operation in bytes
b2f46fd8ef3dff2 Dan Williams       2009-07-14  162   * @submit: submission/completion modifiers
b2f46fd8ef3dff2 Dan Williams       2009-07-14  163   *
b2f46fd8ef3dff2 Dan Williams       2009-07-14  164   * General note: This routine assumes a field of GF(2^8) with a
b2f46fd8ef3dff2 Dan Williams       2009-07-14  165   * primitive polynomial of 0x11d and a generator of {02}.
b2f46fd8ef3dff2 Dan Williams       2009-07-14  166   *
b2f46fd8ef3dff2 Dan Williams       2009-07-14  167   * 'disks' note: callers can optionally omit either P or Q (but not
b2f46fd8ef3dff2 Dan Williams       2009-07-14  168   * both) from the calculation by setting blocks[disks-2] or
b2f46fd8ef3dff2 Dan Williams       2009-07-14  169   * blocks[disks-1] to NULL.  When P or Q is omitted 'len' must be <=
b2f46fd8ef3dff2 Dan Williams       2009-07-14  170   * PAGE_SIZE as a temporary buffer of this size is used in the
b2f46fd8ef3dff2 Dan Williams       2009-07-14  171   * synchronous path.  'disks' always accounts for both destination
5676470f06f783a Dan Williams       2009-10-19  172   * buffers.  If any source buffers (blocks[i] where i < disks - 2) are
5676470f06f783a Dan Williams       2009-10-19  173   * set to NULL those buffers will be replaced with the raid6_zero_page
5676470f06f783a Dan Williams       2009-10-19  174   * in the synchronous path and omitted in the hardware-asynchronous
5676470f06f783a Dan Williams       2009-10-19  175   * path.
b2f46fd8ef3dff2 Dan Williams       2009-07-14  176   */
b2f46fd8ef3dff2 Dan Williams       2009-07-14  177  struct dma_async_tx_descriptor *
d69454bc9fdfb63 Yufen Yu           2020-08-20  178  async_gen_syndrome(struct page **blocks, unsigned int *offsets, int disks,
b2f46fd8ef3dff2 Dan Williams       2009-07-14  179  		   size_t len, struct async_submit_ctl *submit)
b2f46fd8ef3dff2 Dan Williams       2009-07-14  180  {
b2f46fd8ef3dff2 Dan Williams       2009-07-14  181  	int src_cnt = disks - 2;
b2f46fd8ef3dff2 Dan Williams       2009-07-14  182  	struct dma_chan *chan = async_tx_find_channel(submit, DMA_PQ,
b2f46fd8ef3dff2 Dan Williams       2009-07-14  183  						      &P(blocks, disks), 2,
b2f46fd8ef3dff2 Dan Williams       2009-07-14  184  						      blocks, src_cnt, len);
b2f46fd8ef3dff2 Dan Williams       2009-07-14  185  	struct dma_device *device = chan ? chan->device : NULL;
7476bd79fc019dd Dan Williams       2013-10-18  186  	struct dmaengine_unmap_data *unmap = NULL;
b2f46fd8ef3dff2 Dan Williams       2009-07-14  187  
89a7e2f752859c1 Kyle Spiers        2018-06-01  188  	BUG_ON(disks > MAX_DISKS || !(P(blocks, disks) || Q(blocks, disks)));
b2f46fd8ef3dff2 Dan Williams       2009-07-14  189  
33be173da109968 Frank Li           2026-10-15 @190  	if (chan)
33be173da109968 Frank Li           2026-10-15  191  		unmap = dmaengine_get_unmap_data(chan, disks, GFP_NOWAIT);
b2f46fd8ef3dff2 Dan Williams       2009-07-14  192  
584acdd49cd2472 Markus Stockhausen 2014-12-15  193  	/* XORing P/Q is only implemented in software */
584acdd49cd2472 Markus Stockhausen 2014-12-15  194  	if (unmap && !(submit->flags & ASYNC_TX_PQ_XOR_DST) &&
58cb653c05ddd38 Frank Li           2026-10-15 @195  	    (src_cnt <= dmaengine_maxpq(chan, 0) ||
58cb653c05ddd38 Frank Li           2026-10-15  196  	     dmaengine_maxpq(chan, DMA_PREP_CONTINUE) > 0) &&
d69454bc9fdfb63 Yufen Yu           2020-08-20  197  	    is_dma_pq_aligned_offs(device, offsets, disks, len)) {
7476bd79fc019dd Dan Williams       2013-10-18  198  		struct dma_async_tx_descriptor *tx;
7476bd79fc019dd Dan Williams       2013-10-18  199  		enum dma_ctrl_flags dma_flags = 0;
89a7e2f752859c1 Kyle Spiers        2018-06-01  200  		unsigned char coefs[MAX_DISKS];
7476bd79fc019dd Dan Williams       2013-10-18  201  		int i, j;
7476bd79fc019dd Dan Williams       2013-10-18  202  
b2f46fd8ef3dff2 Dan Williams       2009-07-14  203  		/* run the p+q asynchronously */
b2f46fd8ef3dff2 Dan Williams       2009-07-14  204  		pr_debug("%s: (async) disks: %d len: %zu\n",
b2f46fd8ef3dff2 Dan Williams       2009-07-14  205  			 __func__, disks, len);
7476bd79fc019dd Dan Williams       2013-10-18  206  
7476bd79fc019dd Dan Williams       2013-10-18  207  		/* convert source addresses being careful to collapse 'empty'
7476bd79fc019dd Dan Williams       2013-10-18  208  		 * sources and update the coefficients accordingly
7476bd79fc019dd Dan Williams       2013-10-18  209  		 */
7476bd79fc019dd Dan Williams       2013-10-18  210  		unmap->len = len;
7476bd79fc019dd Dan Williams       2013-10-18  211  		for (i = 0, j = 0; i < src_cnt; i++) {
7476bd79fc019dd Dan Williams       2013-10-18  212  			if (blocks[i] == NULL)
7476bd79fc019dd Dan Williams       2013-10-18  213  				continue;
d69454bc9fdfb63 Yufen Yu           2020-08-20  214  			unmap->addr[j] = dma_map_page(device->dev, blocks[i],
d69454bc9fdfb63 Yufen Yu           2020-08-20  215  						offsets[i], len, DMA_TO_DEVICE);
7476bd79fc019dd Dan Williams       2013-10-18  216  			coefs[j] = raid6_gfexp[i];
7476bd79fc019dd Dan Williams       2013-10-18  217  			unmap->to_cnt++;
7476bd79fc019dd Dan Williams       2013-10-18  218  			j++;
7476bd79fc019dd Dan Williams       2013-10-18  219  		}
7476bd79fc019dd Dan Williams       2013-10-18  220  
7476bd79fc019dd Dan Williams       2013-10-18  221  		/*
7476bd79fc019dd Dan Williams       2013-10-18  222  		 * DMAs use destinations as sources,
7476bd79fc019dd Dan Williams       2013-10-18  223  		 * so use BIDIRECTIONAL mapping
7476bd79fc019dd Dan Williams       2013-10-18  224  		 */
7476bd79fc019dd Dan Williams       2013-10-18  225  		unmap->bidi_cnt++;
7476bd79fc019dd Dan Williams       2013-10-18  226  		if (P(blocks, disks))
7476bd79fc019dd Dan Williams       2013-10-18  227  			unmap->addr[j++] = dma_map_page(device->dev, P(blocks, disks),
d69454bc9fdfb63 Yufen Yu           2020-08-20  228  							P(offsets, disks),
d69454bc9fdfb63 Yufen Yu           2020-08-20  229  							len, DMA_BIDIRECTIONAL);
7476bd79fc019dd Dan Williams       2013-10-18  230  		else {
7476bd79fc019dd Dan Williams       2013-10-18  231  			unmap->addr[j++] = 0;
7476bd79fc019dd Dan Williams       2013-10-18  232  			dma_flags |= DMA_PREP_PQ_DISABLE_P;
b2f46fd8ef3dff2 Dan Williams       2009-07-14  233  		}
b2f46fd8ef3dff2 Dan Williams       2009-07-14  234  
7476bd79fc019dd Dan Williams       2013-10-18  235  		unmap->bidi_cnt++;
7476bd79fc019dd Dan Williams       2013-10-18  236  		if (Q(blocks, disks))
7476bd79fc019dd Dan Williams       2013-10-18  237  			unmap->addr[j++] = dma_map_page(device->dev, Q(blocks, disks),
d69454bc9fdfb63 Yufen Yu           2020-08-20  238  							Q(offsets, disks),
d69454bc9fdfb63 Yufen Yu           2020-08-20  239  							len, DMA_BIDIRECTIONAL);
7476bd79fc019dd Dan Williams       2013-10-18  240  		else {
7476bd79fc019dd Dan Williams       2013-10-18  241  			unmap->addr[j++] = 0;
7476bd79fc019dd Dan Williams       2013-10-18  242  			dma_flags |= DMA_PREP_PQ_DISABLE_Q;
7476bd79fc019dd Dan Williams       2013-10-18  243  		}
7476bd79fc019dd Dan Williams       2013-10-18  244  
7476bd79fc019dd Dan Williams       2013-10-18  245  		tx = do_async_gen_syndrome(chan, coefs, j, unmap, dma_flags, submit);
7476bd79fc019dd Dan Williams       2013-10-18  246  		dmaengine_unmap_put(unmap);
7476bd79fc019dd Dan Williams       2013-10-18  247  		return tx;
7476bd79fc019dd Dan Williams       2013-10-18  248  	}
7476bd79fc019dd Dan Williams       2013-10-18  249  
7476bd79fc019dd Dan Williams       2013-10-18  250  	dmaengine_unmap_put(unmap);
7476bd79fc019dd Dan Williams       2013-10-18  251  
b2f46fd8ef3dff2 Dan Williams       2009-07-14  252  	/* run the pq synchronously */
b2f46fd8ef3dff2 Dan Williams       2009-07-14  253  	pr_debug("%s: (sync) disks: %d len: %zu\n", __func__, disks, len);
b2f46fd8ef3dff2 Dan Williams       2009-07-14  254  
b2f46fd8ef3dff2 Dan Williams       2009-07-14  255  	/* wait for any prerequisite operations */
b2f46fd8ef3dff2 Dan Williams       2009-07-14  256  	async_tx_quiesce(&submit->depend_tx);
b2f46fd8ef3dff2 Dan Williams       2009-07-14  257  
b2f46fd8ef3dff2 Dan Williams       2009-07-14  258  	if (!P(blocks, disks)) {
030b07720be0f3b Dan Williams       2009-10-19  259  		P(blocks, disks) = pq_scribble_page;
d69454bc9fdfb63 Yufen Yu           2020-08-20  260  		P(offsets, disks) = 0;
b2f46fd8ef3dff2 Dan Williams       2009-07-14  261  	}
b2f46fd8ef3dff2 Dan Williams       2009-07-14  262  	if (!Q(blocks, disks)) {
030b07720be0f3b Dan Williams       2009-10-19  263  		Q(blocks, disks) = pq_scribble_page;
d69454bc9fdfb63 Yufen Yu           2020-08-20  264  		Q(offsets, disks) = 0;
b2f46fd8ef3dff2 Dan Williams       2009-07-14  265  	}
d69454bc9fdfb63 Yufen Yu           2020-08-20  266  	do_sync_gen_syndrome(blocks, offsets, disks, len, submit);
b2f46fd8ef3dff2 Dan Williams       2009-07-14  267  
b2f46fd8ef3dff2 Dan Williams       2009-07-14  268  	return NULL;
b2f46fd8ef3dff2 Dan Williams       2009-07-14  269  }
b2f46fd8ef3dff2 Dan Williams       2009-07-14  270  EXPORT_SYMBOL_GPL(async_gen_syndrome);
b2f46fd8ef3dff2 Dan Williams       2009-07-14  271  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
