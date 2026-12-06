Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796576648;
	b=DDb9riz3zm7KKTdYncQFNwG2VrRkVt/erjFkQkHE5pxKbtaL8OT1wdblhGZuVE1WG2sq
	 b7ZG44g01t2s9CS5x2KZqV0bxAmuK5bqMVXtEJ77na138nZ6uhf2BfR2zacvjFq3BEQXV
	 l2/vbeKcbNTGl5bVbCLPKfyIHttbEpHDUSPbjyGv7ARMJ/s3ObLOofJTW1XNkHwJ5EfWG
	 tOGILs0xazD21SVs6rN0FGDNFFUrSGOJtlvNhuVkaFIuwsdtj0CgbsJhB1wHbkUpc8NIv
	 LHsXDYmOQOpeL106hXzrLnJiOgtAm2BuA+d9fWjoZx3bcKxg/8oCquvt95g4lTkhEIA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796576648;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Drc0iOpuSES4+LP0gVvZCyTCYYMZH47fh2JqF5lm0Ks=;
	b=4gyKmd6D7xRmCYM9MagYj2tpAUKokTIt1NsYn7UOHp/mFK+j+fFAA1ij41H3SYaVpQ5c
	 o3kxPc5XP1/HO1OGgfgOoBi2EHP5xATIIWHZfv0npONNvRiy3ZcnKxI7Ytu1kTSb0SR8L
	 AQrg6deiOl3oTvZtI7LQfosqVltvZStilLFdgN81Qamvik1nXZ5YtiL3z67TEOLarj7qH
	 jkvF3zdwP461XIBfS+UU+kXzwrokMHnmAxO2jI0Pc01otcTc/pwYy2QLkQhKDln/IcO3b
	 w/L6CnYwKuHzhl3DEKa+kPc7mLaTD4Btzv8oCyAJtLa+8AQeXM6ZeYwUqJo3K4+B3UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z7Nt2GTb;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9C5F606A32F
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 17:04:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9C5F606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Z7Nt2GTb
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796576647; x=1828112647;
  h=date:from:to:cc:subject:message-id;
  bh=Drc0iOpuSES4+LP0gVvZCyTCYYMZH47fh2JqF5lm0Ks=;
  b=Z7Nt2GTbgvFtuBrDRyYSb0rJmM6nO5RwTHsES0vhCMMzSV5uq9regRo3
   3SVrxfr6BOAiSdVLXX7LvjueC2nYn0/zUXVo68HQ64tkgQdls5YP28+h4
   /lc+XW4mjXcKqvVyi+t9JlGa8JKkoh4dcnVMBtXj6RbGn/p/MWEwqtnpu
   ovz7TbvG0SXG9Kw6zitrLQIugCFurhVx4lKp8/GgOUUCKmgfYec4F/ViO
   JRhDlMnlafRXmyTFH5tnMYvR+vfeeZWJ4iSMDBhEKyEJFRwRRoivO+kck
   TMe8a7p2N2zHJkjyyDup7WYAQgaxxLQmskHkogahH8/DHUA6W5/xn87nW
   w==;
X-CSE-ConnectionGUID: 2bc3S/AVR5iTp/mT/zZaAQ==
X-CSE-MsgGUID: /E1fJaQpRr6GUR5HFegL7A==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5471170"
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="5471170"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 09:04:05 -0800
X-CSE-ConnectionGUID: vcczF1BGRIiDNaT4CeokTA==
X-CSE-MsgGUID: yDKpVqpiR0a3elQrvZXADg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,82,1794902400"; 
   d="scan'208";a="14411578"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 06 Dec 2026 09:04:05 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaFec-0000000054Y-0ptq;
	Sun, 06 Dec 2026 17:04:02 +0000
Date: Sun, 06 Dec 2026 18:03:08 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [sashal-next:fs-next 26/33]
 drivers/net/ethernet/pensando/ionic/ionic_txrx.c:204 ionic_rx_build_skb()
 warn: '(((((((1) << 16)) < ((-1))) ?(((1) << 16)):((-1))) - (18 + 256 +
 ((((320)) + ((((1 << 6))) - 1)) & ~((((1 << 6))) - 1)))) + 18)'
 18446744073709551039 can't fit into 65535 '__...
Message-ID: <20261206175437.NddTUdNA-lkp@intel.com>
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
TO: Christian Brauner <brauner@kernel.org>
CC: Sasha Levin <sashal@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/sashal/linux-next.git fs-next
head:   4b4d1da95e39c934f0b20fef781e90eca85ce5ea
commit: db454413e4ae1ccd6d66e1b4e88ecf75870f9683 [26/33] Merge 'vfs-brauner' from https://git.kernel.org/pub/scm/linux/kernel/git/vfs/vfs.git (vfs.all)
:::::: branch date: 3 hours ago
:::::: commit date: 2 days ago
config: loongarch-randconfig-2200-20261206 (https://download.01.org/0day-ci/archive/20261206/20261206175437.NddTUdNA-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261206175437.NddTUdNA-lkp@intel.com/

smatch warnings:
drivers/net/ethernet/pensando/ionic/ionic_txrx.c:204 ionic_rx_build_skb() warn: '(((((((1) << 16)) < ((-1))) ?(((1) << 16)):((-1))) - (18 + 256 + ((((320)) + ((((1 << 6))) - 1)) & ~((((1 << 6))) - 1)))) + 18)' 18446744073709551039 can't fit into 65535 '__UNIQUE_ID_y__963'
drivers/net/ethernet/pensando/ionic/ionic_txrx.c:204 ionic_rx_build_skb() warn: assigning 18446744073709551039 to unsigned variable '__UNIQUE_ID_y__963'
drivers/net/ethernet/pensando/ionic/ionic_txrx.c:488 ionic_run_xdp() warn: '(((((((1) << 16)) < ((-1))) ?(((1) << 16)):((-1))) - (18 + 256 + ((((320)) + ((((1 << 6))) - 1)) & ~((((1 << 6))) - 1)))) + 18)' 18446744073709551039 can't fit into 65535 '__UNIQUE_ID_y__971'
drivers/net/ethernet/pensando/ionic/ionic_txrx.c:488 ionic_run_xdp() warn: assigning 18446744073709551039 to unsigned variable '__UNIQUE_ID_y__971'
drivers/net/ethernet/pensando/ionic/ionic_txrx.c:812 ionic_rx_fill() warn: 'first_buf_len' 4294966975 can't fit into 65535 '__UNIQUE_ID_y__977'

vim +204 drivers/net/ethernet/pensando/ionic/ionic_txrx.c

36a47c906b23240 Shannon Nelson 2024-03-06  178  
36a47c906b23240 Shannon Nelson 2024-03-06  179  static struct sk_buff *ionic_rx_build_skb(struct ionic_queue *q,
4dcd4575bfb17d0 Shannon Nelson 2024-03-06  180  					  struct ionic_rx_desc_info *desc_info,
f81da39bf4c0a54 Shannon Nelson 2024-02-14  181  					  unsigned int headroom,
f81da39bf4c0a54 Shannon Nelson 2024-02-14  182  					  unsigned int len,
f81da39bf4c0a54 Shannon Nelson 2024-02-14  183  					  unsigned int num_sg_elems,
180e35cdf035d1c Shannon Nelson 2024-02-14  184  					  bool synced)
0f3154e6bcb3549 Shannon Nelson 2019-09-03  185  {
4b0a7539a3728f0 Shannon Nelson 2021-03-10  186  	struct ionic_buf_info *buf_info;
08f2e4b2b2008ce Shannon Nelson 2019-10-23  187  	struct sk_buff *skb;
08f2e4b2b2008ce Shannon Nelson 2019-10-23  188  	unsigned int i;
08f2e4b2b2008ce Shannon Nelson 2019-10-23  189  	u16 frag_len;
08f2e4b2b2008ce Shannon Nelson 2019-10-23  190  
4b0a7539a3728f0 Shannon Nelson 2021-03-10  191  	buf_info = &desc_info->bufs[0];
e75ccac1d0644c9 Shannon Nelson 2021-07-27  192  	prefetchw(buf_info->page);
08f2e4b2b2008ce Shannon Nelson 2019-10-23  193  
89e572e7369fd9a Shannon Nelson 2021-03-10  194  	skb = napi_get_frags(&q_to_qcq(q)->napi);
89e572e7369fd9a Shannon Nelson 2021-03-10  195  	if (unlikely(!skb)) {
89e572e7369fd9a Shannon Nelson 2021-03-10  196  		net_warn_ratelimited("%s: SKB alloc failed on %s!\n",
36a47c906b23240 Shannon Nelson 2024-03-06  197  				     dev_name(q->dev), q->name);
2854242d23a7b3a Shannon Nelson 2024-03-06  198  		q_to_rx_stats(q)->alloc_err++;
08f2e4b2b2008ce Shannon Nelson 2019-10-23  199  		return NULL;
89e572e7369fd9a Shannon Nelson 2021-03-10  200  	}
ac8813c0ab7d281 Shannon Nelson 2024-09-06  201  	skb_mark_for_recycle(skb);
08f2e4b2b2008ce Shannon Nelson 2019-10-23  202  
f81da39bf4c0a54 Shannon Nelson 2024-02-14  203  	if (headroom)
36a47c906b23240 Shannon Nelson 2024-03-06 @204  		frag_len = min_t(u16, len,
36a47c906b23240 Shannon Nelson 2024-03-06  205  				 IONIC_XDP_MAX_LINEAR_MTU + VLAN_ETH_HLEN);
f81da39bf4c0a54 Shannon Nelson 2024-02-14  206  	else
ac8813c0ab7d281 Shannon Nelson 2024-09-06  207  		frag_len = min_t(u16, len, IONIC_PAGE_SIZE);
f81da39bf4c0a54 Shannon Nelson 2024-02-14  208  
36a47c906b23240 Shannon Nelson 2024-03-06  209  	if (unlikely(!buf_info->page))
36a47c906b23240 Shannon Nelson 2024-03-06  210  		goto err_bad_buf_page;
36a47c906b23240 Shannon Nelson 2024-03-06  211  	ionic_rx_add_skb_frag(q, skb, buf_info, headroom, frag_len, synced);
36a47c906b23240 Shannon Nelson 2024-03-06  212  	len -= frag_len;
4b0a7539a3728f0 Shannon Nelson 2021-03-10  213  	buf_info++;
4b0a7539a3728f0 Shannon Nelson 2021-03-10  214  
36a47c906b23240 Shannon Nelson 2024-03-06  215  	for (i = 0; i < num_sg_elems; i++, buf_info++) {
36a47c906b23240 Shannon Nelson 2024-03-06  216  		if (unlikely(!buf_info->page))
36a47c906b23240 Shannon Nelson 2024-03-06  217  			goto err_bad_buf_page;
ac8813c0ab7d281 Shannon Nelson 2024-09-06  218  		frag_len = min_t(u16, len, buf_info->len);
36a47c906b23240 Shannon Nelson 2024-03-06  219  		ionic_rx_add_skb_frag(q, skb, buf_info, 0, frag_len, synced);
36a47c906b23240 Shannon Nelson 2024-03-06  220  		len -= frag_len;
36a47c906b23240 Shannon Nelson 2024-03-06  221  	}
08f2e4b2b2008ce Shannon Nelson 2019-10-23  222  
08f2e4b2b2008ce Shannon Nelson 2019-10-23  223  	return skb;
36a47c906b23240 Shannon Nelson 2024-03-06  224  
36a47c906b23240 Shannon Nelson 2024-03-06  225  err_bad_buf_page:
36a47c906b23240 Shannon Nelson 2024-03-06  226  	dev_kfree_skb(skb);
36a47c906b23240 Shannon Nelson 2024-03-06  227  	return NULL;
0f3154e6bcb3549 Shannon Nelson 2019-09-03  228  }
0f3154e6bcb3549 Shannon Nelson 2019-09-03  229  

:::::: The code at line 204 was first introduced by commit
:::::: 36a47c906b23240b3d7fd0cc3f36d511d5b36700 ionic: refactor skb building

:::::: TO: Shannon Nelson <shannon.nelson@amd.com>
:::::: CC: David S. Miller <davem@davemloft.net>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
