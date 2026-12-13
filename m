Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797135619;
	b=fDbNOKXB8psN2SDUi0wUpxqPd67JtwPt2q651mdhg/unxcZMtvcyhbBlFlkTnZnfkx0I
	 PwvP/ac953FkR3eRu14MyCnFSsRqUPpITtflRaOWh1hRtpoJxk2hRpTr6X8ngQ4vgROMl
	 Mk1L9QtMi6t0PkEAKZyRIo/kIVp5JyO/h6QN2MYhDykMdWuJ4b5iWzgQ4IHn3PLfBe84u
	 J4hBbeNYJBbyMfSP4DnB3Tx0c4TcmSJVQe4GMkorTSHTEQCM/DmkM6aeJK1KRXHhmgU4l
	 M3xMRoV7FN32KOUNo1eV5giHkVAdK5zDT0ETCcg9Vl1hxUBYABCCjKgRWEdbKS6VXdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797135619;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=0m2UZXwRGvlAkoUZM5ftCo8WSBqRVg9csfnot+VrfWo=;
	b=ih2ChvrZcVZ6fygZ4LJqf85K1LvDHlzSgcNOGP/9u7Slzlq6DHstO5Ez7kglFWQljUvC
	 RqG5trminMTl23kQdz70hjK1m75gXQDHkyLyLcOsSkdJGmspf5lCL0LKOo4yd5VIen6I3
	 sHnpuODVUgOtbnwyIqynrSdZ0QOMK36WtDFkvE5LARChBLb/R+/01xJpDND+bVHa7CeiS
	 UOnlTwzyvl8iq245W1/x/vlqGEnOq6d5TWxe5LTOCAsolySXdZIR9j8lTxTRaOd8WYYpv
	 xNeS4WQFn98o0djVrP2puZW3wCP/4YrU5g4zUbbxrvqwIc7xV5NZGhS4g0/eXXLDdoA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="KNC6Hs/G";
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E8B6A606A32F
	for <oe-kbuild@lists.linux.dev>; Sun, 13 Dec 2026 04:20:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E8B6A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=KNC6Hs/G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797135619; x=1828671619;
  h=date:from:to:cc:subject:message-id;
  bh=0m2UZXwRGvlAkoUZM5ftCo8WSBqRVg9csfnot+VrfWo=;
  b=KNC6Hs/GD1Q2fWHVOAjXJQk5nLfppZSuiDWWmEuBqQxCMLtUVMYOg1BX
   ZD13YCOKbOQo+sNcEgHu4FEmCQ/3mP23YjHJM+jB5MA3XrV3Sj/jRv9rN
   gpcysbIHYsIK1KuvKlwa5BYI40gi6bAkGrAUQQhyjkkVpLZNFkQ8ULl+Y
   w77AVDxR7VaGmm4W3IIUlcCrS2JZwIGO+ObItA1ZoaS461cDBRi0O3P0k
   tHkka/LIGIHRMew1YhcYDEuFC00Y0pcqkxiglpwoLtmbQoY5wbjwayV2h
   C5v/W2ERsW/azwhWx0D/oeHGCzoJy+nz+nJpr/ucilE9V1KgFvZAoFCiy
   A==;
X-CSE-ConnectionGUID: xgD4UqzGRq6YIHHbIe3cbg==
X-CSE-MsgGUID: i+p6ty1XQtGggCXWeuvzKg==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6073091"
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="6073091"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 20:20:19 -0800
X-CSE-ConnectionGUID: OB6J/MO4SxKcr4DViU52cA==
X-CSE-MsgGUID: jZlIQ3nNQLumxjsqXZ5eZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,97,1794902400"; 
   d="scan'208";a="16193796"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 12 Dec 2026 20:20:17 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcb4J-000000002KJ-1EI6;
	Sun, 13 Dec 2026 04:20:15 +0000
Date: Sun, 13 Dec 2026 05:19:21 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [kkdwivedi:typed-arena 2/16]
 drivers/net/ethernet/pensando/ionic/ionic_txrx.c:204 ionic_rx_build_skb()
 warn: '(((((((1) << 16)) < ((-1))) ?(((1) << 16)):((-1))) - (18 + 256 +
 ((((320)) + ((((1 << 6))) - 1)) & ~((((1 << 6))) - 1)))) + 18)'
 18446744073709551039 can't fit into 65535 '__...
Message-ID: <20261213051532.xLyfAadz-lkp@intel.com>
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
TO: Kumar Kartikeya Dwivedi <memxor@gmail.com>

tree:   https://github.com/kkdwivedi/linux typed-arena
head:   d1c1d9f490cbad527052c0f63a883ce1e5651198
commit: e72bcf28b2a02b3c54dcc3aa0359e984c29bd42b [2/16] mm: Add lockless kernel PMD populate, clear and range-flush helpers
:::::: branch date: 6 hours ago
:::::: commit date: 23 hours ago
config: loongarch-randconfig-2200-20261213 (https://download.01.org/0day-ci/archive/20261213/20261213051532.xLyfAadz-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261213051532.xLyfAadz-lkp@intel.com/

smatch warnings:
drivers/net/ethernet/pensando/ionic/ionic_txrx.c:204 ionic_rx_build_skb() warn: '(((((((1) << 16)) < ((-1))) ?(((1) << 16)):((-1))) - (18 + 256 + ((((320)) + ((((1 << 6))) - 1)) & ~((((1 << 6))) - 1)))) + 18)' 18446744073709551039 can't fit into 65535 '__UNIQUE_ID_y__1074'
drivers/net/ethernet/pensando/ionic/ionic_txrx.c:204 ionic_rx_build_skb() warn: assigning 18446744073709551039 to unsigned variable '__UNIQUE_ID_y__1074'
drivers/net/ethernet/pensando/ionic/ionic_txrx.c:488 ionic_run_xdp() warn: '(((((((1) << 16)) < ((-1))) ?(((1) << 16)):((-1))) - (18 + 256 + ((((320)) + ((((1 << 6))) - 1)) & ~((((1 << 6))) - 1)))) + 18)' 18446744073709551039 can't fit into 65535 '__UNIQUE_ID_y__1088'
drivers/net/ethernet/pensando/ionic/ionic_txrx.c:488 ionic_run_xdp() warn: assigning 18446744073709551039 to unsigned variable '__UNIQUE_ID_y__1088'
drivers/net/ethernet/pensando/ionic/ionic_txrx.c:812 ionic_rx_fill() warn: 'first_buf_len' 4294966975 can't fit into 65535 '__UNIQUE_ID_y__1094'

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
