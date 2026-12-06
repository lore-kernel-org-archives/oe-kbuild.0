Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796565738;
	b=DzRN+jNMQ7tdsxLNGYZ+7s+o05Q1vKAIKRYYyj4XXsmzPBh/CsBkUAFBZsNbIcCxp+ad
	 XWDDRdhCpqOf7K2rs3GSzqYA2WedpOvyhRbtRrmFR8+5xGugLSjCNbushksf93AFdOI0Q
	 3xEWMNJF9fridn4IyLQFDLK1Bizkfasxzl38fHRb0ErUFYAWo8ld+vjzJnj17mg/Z2Bki
	 OqW4pC7aO7ygBmUwwaNBC8LLvHNU9g3JSN4LDkGmYkrXBX0Dx1KMOjgK3o+Aqx5Q2q+Gm
	 C/mu76c+vlW3yarqwEabFfzfbfICgpD762XmmDGwtBvNBl+QPQ9ugnbPF6z5hfDe6RA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796565738;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=g7n3qg9bmTZdjAY7Xyb3MmU59WOF9XHixnjASUoQFYw=;
	b=1RqlxsviPPHK1nEo1o320Tm5T/3BStkZpio8soYAQJXtVzGUXb2oJZzkHOxPdz1CR8vN
	 61Cw8B0PEUtWnzn4y3Cl29E4EyT1hmQsF51kggqp0TAoNAg7hoo/fpVRiSZMDczjWMVvY
	 98CqPVDqdz6Rn+khZ0qVPiWxii8egitXiSvrKWqUeLBJhqObx0f6Sh41bevUJdsAQ0w7d
	 lLOYKcqbDsF+9NVNHPTVPXxx9Tl+U4gGO12JazQZ288+2C7kraA4+W4GAnTsT/Wft0saT
	 eyntYPMz7UlvmAQ20Hf420DqdhCE0abKZtu1hfKO+xcSMk7V/ucY+hxXpGIB0dfuFgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LyrFL2rC;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1025606A322
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 14:02:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1025606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LyrFL2rC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796565738; x=1828101738;
  h=date:from:to:cc:subject:message-id;
  bh=g7n3qg9bmTZdjAY7Xyb3MmU59WOF9XHixnjASUoQFYw=;
  b=LyrFL2rCF5a0bpY8kUTJWRtb+zQLub9p/ecssHU/MpqaPSKSgi/ebKd6
   Mv/VHlebJBF1zHb9bDsi+78t2tKk8J9VL3gDM8KgXYiL8wbiFRxsd/Nn7
   XjctveK1o/R/W1PmDYw91C9Y4MTbcG2PzNdrbH0OKGyvdyt9XF3EAGxCN
   boe2RxU29CeUApfWC6ZhIHvrZoyYA85fSKLkvzLd9X9dDt1wIB1/fGVLN
   IzcW19ZhqgenVdZd9n7X87iOjbqzLPbhtpfAcTniFl8Z/r/dBbB82pnWs
   avrQDi5wrdXarW2D2DoW0nEqcDWQO1MNE9p1sWAAEqq12R2kMGTYk7imr
   w==;
X-CSE-ConnectionGUID: mygVqmP2RFu2TbjhJDRRlQ==
X-CSE-MsgGUID: L384F/vfSO+Mfmj2bbk0bg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5587811"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5587811"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 06:02:16 -0800
X-CSE-ConnectionGUID: cGRQjPk0QkupaLnZWOFEhw==
X-CSE-MsgGUID: ynsHJ7/bTBWAF1HP4Mo9ZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14601287"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 06 Dec 2026 06:02:01 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaCoQ-0000000052k-1x6V;
	Sun, 06 Dec 2026 14:01:58 +0000
Date: Sun, 06 Dec 2026 15:01:25 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [frank-w-bpi-r2-4.14:7.3-main 156/156]
 drivers/net/ethernet/pensando/ionic/ionic_txrx.c:204 ionic_rx_build_skb()
 warn: '(((((((1) << 16)) < ((-1))) ?(((1) << 16)):((-1))) - (18 + 256 +
 ((((320)) + ((((1 << 6))) - 1)) & ~((((1 << 6))) - 1)))) + 18)'
 18446744073709551039 can't fit into 65535 '__...
Message-ID: <20261206145900.h8nEBw5q-lkp@intel.com>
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
TO: Frank Wunderlich <frank-w@public-files.de>

tree:   https://github.com/frank-w/BPI-R2-4.14 7.3-main
head:   b3629409dbaf638e0150d48fc2ede43968853289
commit: 87cd6b717e4069dca34e0866e57eaeb44d3b173e [156/156] net: ipv6: keep room for the mac header in dst_dev_overhead()
:::::: branch date: 15 hours ago
:::::: commit date: 2 months ago
config: loongarch-randconfig-2200-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206145900.h8nEBw5q-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 87cd6b717e40 ("net: ipv6: keep room for the mac header in dst_dev_overhead()")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261206145900.h8nEBw5q-lkp@intel.com/

smatch warnings:
drivers/net/ethernet/pensando/ionic/ionic_txrx.c:204 ionic_rx_build_skb() warn: '(((((((1) << 16)) < ((-1))) ?(((1) << 16)):((-1))) - (18 + 256 + ((((320)) + ((((1 << 6))) - 1)) & ~((((1 << 6))) - 1)))) + 18)' 18446744073709551039 can't fit into 65535 '__UNIQUE_ID_y__947'
drivers/net/ethernet/pensando/ionic/ionic_txrx.c:204 ionic_rx_build_skb() warn: assigning 18446744073709551039 to unsigned variable '__UNIQUE_ID_y__947'
drivers/net/ethernet/pensando/ionic/ionic_txrx.c:488 ionic_run_xdp() warn: '(((((((1) << 16)) < ((-1))) ?(((1) << 16)):((-1))) - (18 + 256 + ((((320)) + ((((1 << 6))) - 1)) & ~((((1 << 6))) - 1)))) + 18)' 18446744073709551039 can't fit into 65535 '__UNIQUE_ID_y__955'
drivers/net/ethernet/pensando/ionic/ionic_txrx.c:488 ionic_run_xdp() warn: assigning 18446744073709551039 to unsigned variable '__UNIQUE_ID_y__955'
drivers/net/ethernet/pensando/ionic/ionic_txrx.c:812 ionic_rx_fill() warn: 'first_buf_len' 4294966975 can't fit into 65535 '__UNIQUE_ID_y__961'

vim +204 drivers/net/ethernet/pensando/ionic/ionic_txrx.c

36a47c906b2324 Shannon Nelson 2024-03-06  178  
36a47c906b2324 Shannon Nelson 2024-03-06  179  static struct sk_buff *ionic_rx_build_skb(struct ionic_queue *q,
4dcd4575bfb17d Shannon Nelson 2024-03-06  180  					  struct ionic_rx_desc_info *desc_info,
f81da39bf4c0a5 Shannon Nelson 2024-02-14  181  					  unsigned int headroom,
f81da39bf4c0a5 Shannon Nelson 2024-02-14  182  					  unsigned int len,
f81da39bf4c0a5 Shannon Nelson 2024-02-14  183  					  unsigned int num_sg_elems,
180e35cdf035d1 Shannon Nelson 2024-02-14  184  					  bool synced)
0f3154e6bcb354 Shannon Nelson 2019-09-03  185  {
4b0a7539a3728f Shannon Nelson 2021-03-10  186  	struct ionic_buf_info *buf_info;
08f2e4b2b2008c Shannon Nelson 2019-10-23  187  	struct sk_buff *skb;
08f2e4b2b2008c Shannon Nelson 2019-10-23  188  	unsigned int i;
08f2e4b2b2008c Shannon Nelson 2019-10-23  189  	u16 frag_len;
08f2e4b2b2008c Shannon Nelson 2019-10-23  190  
4b0a7539a3728f Shannon Nelson 2021-03-10  191  	buf_info = &desc_info->bufs[0];
e75ccac1d0644c Shannon Nelson 2021-07-27  192  	prefetchw(buf_info->page);
08f2e4b2b2008c Shannon Nelson 2019-10-23  193  
89e572e7369fd9 Shannon Nelson 2021-03-10  194  	skb = napi_get_frags(&q_to_qcq(q)->napi);
89e572e7369fd9 Shannon Nelson 2021-03-10  195  	if (unlikely(!skb)) {
89e572e7369fd9 Shannon Nelson 2021-03-10  196  		net_warn_ratelimited("%s: SKB alloc failed on %s!\n",
36a47c906b2324 Shannon Nelson 2024-03-06  197  				     dev_name(q->dev), q->name);
2854242d23a7b3 Shannon Nelson 2024-03-06  198  		q_to_rx_stats(q)->alloc_err++;
08f2e4b2b2008c Shannon Nelson 2019-10-23  199  		return NULL;
89e572e7369fd9 Shannon Nelson 2021-03-10  200  	}
ac8813c0ab7d28 Shannon Nelson 2024-09-06  201  	skb_mark_for_recycle(skb);
08f2e4b2b2008c Shannon Nelson 2019-10-23  202  
f81da39bf4c0a5 Shannon Nelson 2024-02-14  203  	if (headroom)
36a47c906b2324 Shannon Nelson 2024-03-06 @204  		frag_len = min_t(u16, len,
36a47c906b2324 Shannon Nelson 2024-03-06  205  				 IONIC_XDP_MAX_LINEAR_MTU + VLAN_ETH_HLEN);
f81da39bf4c0a5 Shannon Nelson 2024-02-14  206  	else
ac8813c0ab7d28 Shannon Nelson 2024-09-06  207  		frag_len = min_t(u16, len, IONIC_PAGE_SIZE);
f81da39bf4c0a5 Shannon Nelson 2024-02-14  208  
36a47c906b2324 Shannon Nelson 2024-03-06  209  	if (unlikely(!buf_info->page))
36a47c906b2324 Shannon Nelson 2024-03-06  210  		goto err_bad_buf_page;
36a47c906b2324 Shannon Nelson 2024-03-06  211  	ionic_rx_add_skb_frag(q, skb, buf_info, headroom, frag_len, synced);
36a47c906b2324 Shannon Nelson 2024-03-06  212  	len -= frag_len;
4b0a7539a3728f Shannon Nelson 2021-03-10  213  	buf_info++;
4b0a7539a3728f Shannon Nelson 2021-03-10  214  
36a47c906b2324 Shannon Nelson 2024-03-06  215  	for (i = 0; i < num_sg_elems; i++, buf_info++) {
36a47c906b2324 Shannon Nelson 2024-03-06  216  		if (unlikely(!buf_info->page))
36a47c906b2324 Shannon Nelson 2024-03-06  217  			goto err_bad_buf_page;
ac8813c0ab7d28 Shannon Nelson 2024-09-06  218  		frag_len = min_t(u16, len, buf_info->len);
36a47c906b2324 Shannon Nelson 2024-03-06  219  		ionic_rx_add_skb_frag(q, skb, buf_info, 0, frag_len, synced);
36a47c906b2324 Shannon Nelson 2024-03-06  220  		len -= frag_len;
36a47c906b2324 Shannon Nelson 2024-03-06  221  	}
08f2e4b2b2008c Shannon Nelson 2019-10-23  222  
08f2e4b2b2008c Shannon Nelson 2019-10-23  223  	return skb;
36a47c906b2324 Shannon Nelson 2024-03-06  224  
36a47c906b2324 Shannon Nelson 2024-03-06  225  err_bad_buf_page:
36a47c906b2324 Shannon Nelson 2024-03-06  226  	dev_kfree_skb(skb);
36a47c906b2324 Shannon Nelson 2024-03-06  227  	return NULL;
0f3154e6bcb354 Shannon Nelson 2019-09-03  228  }
0f3154e6bcb354 Shannon Nelson 2019-09-03  229  

:::::: The code at line 204 was first introduced by commit
:::::: 36a47c906b23240b3d7fd0cc3f36d511d5b36700 ionic: refactor skb building

:::::: TO: Shannon Nelson <shannon.nelson@amd.com>
:::::: CC: David S. Miller <davem@davemloft.net>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
