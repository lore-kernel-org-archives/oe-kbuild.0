Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796564523;
	b=r7iIGIT6e+QuldD/tQ2yPQLtzXPYtta3/xZQV1eNsD5MXpzT4goEp/LpXc2R93ErY9iE
	 0Kt+X2pbyzEB0Iwpmcg4YY8BUAFIy55t+oX/q1+/CJt+L37dxOV0T8LYQQ8RtLo8HjgDG
	 isFtc/++qeHYpp6p10JSVv19+l6g5NL8EbPcfu0yd4Pxz/stwPKOvOrMa9pICpmgcGsV0
	 icKJJBszbAjrt487xJgstMEgj9dX+SPQKNsuD5+iN2N6xuy+LpNA1i+fZ3rGvB7I36nrt
	 elxEa/G/GmNM1DsUwPnDNBEFljkDDea323oVB/jUkzFFt5Yb/Rpo2U6ty08U1xscHTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796564523;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=IYMtF2qOFvUnCLWDqKSabu1ic/m+g6hkMHHPpWlbqwA=;
	b=rEXxnY6J8xBzU68/SNTLqQZi3Pp5Fx66CZ6HgFj165DZdiMayz+AJlFHpzk2cU6T8/jN
	 XhAdwc4pGfwakG6GrbKwedBk1gW1gdS3sNNQmosNXk5T7zOnaIM50h44bThhCso2Y7osZ
	 lTlklBpMKcCmmpxmrfmvmeNg0jD+okvfxYq4aANBk2HdBRUWcZShAcF5VFW6oHH8B5Kq/
	 aE3Jc7cxYx7a5SAiR+lVLVj7K78Kw2055XD/vsui5dvjjoCLBoixUcw+mgKWpTseyZh8Q
	 9uEibairVsUS9XUPiu25WfvnndMh+6AosKSSrTQZAiHsqZwnqrU0hiSE+5/3agkJ/ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AKDdabOG;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79D3E606A31F
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 13:42:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79D3E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AKDdabOG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796564523; x=1828100523;
  h=date:from:to:cc:subject:message-id;
  bh=IYMtF2qOFvUnCLWDqKSabu1ic/m+g6hkMHHPpWlbqwA=;
  b=AKDdabOGJJeH/JN3+aYKeMPELoG/mYOJa58FzIfY3khIcpBru2OBQh98
   7C0ltmEzI6tAzdj4FQ+D5qJQL2ks9X3nYk1TfBAbIl6bWh/eSilmpb0eU
   qPjmx4kou+osjCX0hU8WBiCkOiTjpULS1Rvs/I7QqGwQOU5PO8Uzp1SQc
   X3/QEnKFv2fdEFWyUfyy7qZ0vvBYVQMBE0ysbYwjr10Y5gagm9sCg6h+N
   ZnFVTe077k1XH3aOEdIZxddEIs85MnzufnHqGP/xFeuAjAlmbSJIDJR6Y
   1XKACokHTCmJFuozaXEa3f6E19bq3LOKnTlVFDHris0Uci7PlsNNjYFZ1
   A==;
X-CSE-ConnectionGUID: kuPBI3JKSduMEOly7FeSmA==
X-CSE-MsgGUID: 7fOFrSkOSkOK1+bOLd6u0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5348271"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5348271"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 05:42:02 -0800
X-CSE-ConnectionGUID: cG6s8No1REazLr2iAipWyg==
X-CSE-MsgGUID: prc2bEo3SOe7ecOxAPahiQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5949343"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 06 Dec 2026 05:42:00 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaCV4-0000000052Y-0bkh;
	Sun, 06 Dec 2026 13:41:58 +0000
Date: Sun, 06 Dec 2026 14:41:14 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [akpm-mm:mm-unstable 173/591]
 drivers/net/ethernet/pensando/ionic/ionic_txrx.c:204 ionic_rx_build_skb()
 warn: '(((((((1) << 16)) < ((-1))) ?(((1) << 16)):((-1))) - (18 + 256 +
 ((((320)) + ((((1 << 6))) - 1)) & ~((((1 << 6))) - 1)))) + 18)'
 18446744073709551039 can't fit into 65535 '__...
Message-ID: <20261206144031.Nl0cupFL-lkp@intel.com>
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
CC: David Hildenbrand <david@kernel.org>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
CC: mm-commits@vger.kernel.org
TO: Wen Jiang <jiangwen6@xiaomi.com>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>
CC: Barry Song <baohua@kernel.org>
CC: "Uladzislau Rezki (Sony)" <urezki@gmail.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/akpm/mm.git mm-unstable
head:   22fab53b81ff476fc0735a12c076b4a13c0da7fb
commit: 72b34395bc1d1544a3e24f2855083ab3b2512e75 [173/591] mm/vmalloc: use vmap_pte_set_huge()/vmap_pte_clear_huge() for PTE-level block mappings
:::::: branch date: 7 hours ago
:::::: commit date: 7 hours ago
config: loongarch-randconfig-2200-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206144031.Nl0cupFL-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261206144031.Nl0cupFL-lkp@intel.com/

smatch warnings:
drivers/net/ethernet/pensando/ionic/ionic_txrx.c:204 ionic_rx_build_skb() warn: '(((((((1) << 16)) < ((-1))) ?(((1) << 16)):((-1))) - (18 + 256 + ((((320)) + ((((1 << 6))) - 1)) & ~((((1 << 6))) - 1)))) + 18)' 18446744073709551039 can't fit into 65535 '__UNIQUE_ID_y__967'
drivers/net/ethernet/pensando/ionic/ionic_txrx.c:204 ionic_rx_build_skb() warn: assigning 18446744073709551039 to unsigned variable '__UNIQUE_ID_y__967'
drivers/net/ethernet/pensando/ionic/ionic_txrx.c:488 ionic_run_xdp() warn: '(((((((1) << 16)) < ((-1))) ?(((1) << 16)):((-1))) - (18 + 256 + ((((320)) + ((((1 << 6))) - 1)) & ~((((1 << 6))) - 1)))) + 18)' 18446744073709551039 can't fit into 65535 '__UNIQUE_ID_y__975'
drivers/net/ethernet/pensando/ionic/ionic_txrx.c:488 ionic_run_xdp() warn: assigning 18446744073709551039 to unsigned variable '__UNIQUE_ID_y__975'
drivers/net/ethernet/pensando/ionic/ionic_txrx.c:812 ionic_rx_fill() warn: 'first_buf_len' 4294966975 can't fit into 65535 '__UNIQUE_ID_y__981'

vim +204 drivers/net/ethernet/pensando/ionic/ionic_txrx.c

36a47c906b23240b Shannon Nelson 2024-03-06  178  
36a47c906b23240b Shannon Nelson 2024-03-06  179  static struct sk_buff *ionic_rx_build_skb(struct ionic_queue *q,
4dcd4575bfb17d0f Shannon Nelson 2024-03-06  180  					  struct ionic_rx_desc_info *desc_info,
f81da39bf4c0a544 Shannon Nelson 2024-02-14  181  					  unsigned int headroom,
f81da39bf4c0a544 Shannon Nelson 2024-02-14  182  					  unsigned int len,
f81da39bf4c0a544 Shannon Nelson 2024-02-14  183  					  unsigned int num_sg_elems,
180e35cdf035d1c2 Shannon Nelson 2024-02-14  184  					  bool synced)
0f3154e6bcb35496 Shannon Nelson 2019-09-03  185  {
4b0a7539a3728f0f Shannon Nelson 2021-03-10  186  	struct ionic_buf_info *buf_info;
08f2e4b2b2008ce4 Shannon Nelson 2019-10-23  187  	struct sk_buff *skb;
08f2e4b2b2008ce4 Shannon Nelson 2019-10-23  188  	unsigned int i;
08f2e4b2b2008ce4 Shannon Nelson 2019-10-23  189  	u16 frag_len;
08f2e4b2b2008ce4 Shannon Nelson 2019-10-23  190  
4b0a7539a3728f0f Shannon Nelson 2021-03-10  191  	buf_info = &desc_info->bufs[0];
e75ccac1d0644c9d Shannon Nelson 2021-07-27  192  	prefetchw(buf_info->page);
08f2e4b2b2008ce4 Shannon Nelson 2019-10-23  193  
89e572e7369fd9ad Shannon Nelson 2021-03-10  194  	skb = napi_get_frags(&q_to_qcq(q)->napi);
89e572e7369fd9ad Shannon Nelson 2021-03-10  195  	if (unlikely(!skb)) {
89e572e7369fd9ad Shannon Nelson 2021-03-10  196  		net_warn_ratelimited("%s: SKB alloc failed on %s!\n",
36a47c906b23240b Shannon Nelson 2024-03-06  197  				     dev_name(q->dev), q->name);
2854242d23a7b3a1 Shannon Nelson 2024-03-06  198  		q_to_rx_stats(q)->alloc_err++;
08f2e4b2b2008ce4 Shannon Nelson 2019-10-23  199  		return NULL;
89e572e7369fd9ad Shannon Nelson 2021-03-10  200  	}
ac8813c0ab7d2816 Shannon Nelson 2024-09-06  201  	skb_mark_for_recycle(skb);
08f2e4b2b2008ce4 Shannon Nelson 2019-10-23  202  
f81da39bf4c0a544 Shannon Nelson 2024-02-14  203  	if (headroom)
36a47c906b23240b Shannon Nelson 2024-03-06 @204  		frag_len = min_t(u16, len,
36a47c906b23240b Shannon Nelson 2024-03-06  205  				 IONIC_XDP_MAX_LINEAR_MTU + VLAN_ETH_HLEN);
f81da39bf4c0a544 Shannon Nelson 2024-02-14  206  	else
ac8813c0ab7d2816 Shannon Nelson 2024-09-06  207  		frag_len = min_t(u16, len, IONIC_PAGE_SIZE);
f81da39bf4c0a544 Shannon Nelson 2024-02-14  208  
36a47c906b23240b Shannon Nelson 2024-03-06  209  	if (unlikely(!buf_info->page))
36a47c906b23240b Shannon Nelson 2024-03-06  210  		goto err_bad_buf_page;
36a47c906b23240b Shannon Nelson 2024-03-06  211  	ionic_rx_add_skb_frag(q, skb, buf_info, headroom, frag_len, synced);
36a47c906b23240b Shannon Nelson 2024-03-06  212  	len -= frag_len;
4b0a7539a3728f0f Shannon Nelson 2021-03-10  213  	buf_info++;
4b0a7539a3728f0f Shannon Nelson 2021-03-10  214  
36a47c906b23240b Shannon Nelson 2024-03-06  215  	for (i = 0; i < num_sg_elems; i++, buf_info++) {
36a47c906b23240b Shannon Nelson 2024-03-06  216  		if (unlikely(!buf_info->page))
36a47c906b23240b Shannon Nelson 2024-03-06  217  			goto err_bad_buf_page;
ac8813c0ab7d2816 Shannon Nelson 2024-09-06  218  		frag_len = min_t(u16, len, buf_info->len);
36a47c906b23240b Shannon Nelson 2024-03-06  219  		ionic_rx_add_skb_frag(q, skb, buf_info, 0, frag_len, synced);
36a47c906b23240b Shannon Nelson 2024-03-06  220  		len -= frag_len;
36a47c906b23240b Shannon Nelson 2024-03-06  221  	}
08f2e4b2b2008ce4 Shannon Nelson 2019-10-23  222  
08f2e4b2b2008ce4 Shannon Nelson 2019-10-23  223  	return skb;
36a47c906b23240b Shannon Nelson 2024-03-06  224  
36a47c906b23240b Shannon Nelson 2024-03-06  225  err_bad_buf_page:
36a47c906b23240b Shannon Nelson 2024-03-06  226  	dev_kfree_skb(skb);
36a47c906b23240b Shannon Nelson 2024-03-06  227  	return NULL;
0f3154e6bcb35496 Shannon Nelson 2019-09-03  228  }
0f3154e6bcb35496 Shannon Nelson 2019-09-03  229  

:::::: The code at line 204 was first introduced by commit
:::::: 36a47c906b23240b3d7fd0cc3f36d511d5b36700 ionic: refactor skb building

:::::: TO: Shannon Nelson <shannon.nelson@amd.com>
:::::: CC: David S. Miller <davem@davemloft.net>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
