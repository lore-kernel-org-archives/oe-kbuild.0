Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796331987;
	b=KhGXabBwkPCxOzI5B63WR5qG4KeNPZ/9O05gpTGfoHfqnKruiJUhNeehGp350zmSuA2K
	 hVTLlClsetPPq4oTplU4Jc/HamavUH9K2slcB6QkHIh1htIdhKLXPJlrh37DiOpnU2XCf
	 wu+vn4M1Y978p1QMjBuwglD/xLyCZOl0NmImTF1/hxzE3HgCBBinCbmOvST5XVhRuqDb2
	 gsmo9SUbX5DMHvqSgWnesfRHW1+OgCscofqLyv9WySI6TDWUKR2wkmS6C4RYxOxeDeqIM
	 0WAmck57mSvduu71YZX81tl8nNjsvIbc8kiGlk58y6TV4fCJgmZlNylaEwBhLvZH6Xg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796331987;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Vu18Wm3C1e/w0lwirU1OL5pzPJBGcebH/sGmyWyNekc=;
	b=vNBp1AYaJYijddK0snEBFsnc/MS9F0MZ5Tsz1GeOHaQGlMKXAyg7IC3Q3O3CfZrsnyr3
	 vGhDpgPPolNDlAAKqtVAuSCwOziilQ1/DhkNlh1mPbsGF1JlPLMwigbiq4CAOum1C/zyc
	 Jsc9/vK8WnzO+dTxyi+TX0KkKVseLAGNBxUpAH4sSdthBt616YJqIESSjJk0Y0zwdMBXH
	 2OE/JWU49zb8elShXL082Qds/x41oF7q89pm4nzaLvf1FppPyQcEPBy2mieSZruPLVEi1
	 NUSwq0s5u8SNutn3voMFsyXwXNghZ05TLhUWszyq5qi6bSY38n5jVMsR9NmemHVSsZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=INX2IsYQ;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4FED606A32F
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 21:06:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4FED606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=INX2IsYQ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796331987; x=1827867987;
  h=date:from:to:cc:subject:message-id;
  bh=Vu18Wm3C1e/w0lwirU1OL5pzPJBGcebH/sGmyWyNekc=;
  b=INX2IsYQeXoJ+p2G1K08Md9VmTofB2L/+4Wh5g+W+StUUtWa6UzVFi7G
   gJPamLP5LaCB0RLQBr7Ok8k8lw40EulWc/KGCLyMuQSJo5yNs66kxjWGb
   l6KTYrYsMP1+Lvs+LhB/Q+MCwn6QzQ78Lm4MSB1OOG+Nor70mihnHPftk
   4ybdKgfKJK//SWspV0OmG3+kb8mlGj1x93d2o/ie01c4P2vn36bk28n3o
   97Xzg7DvGykbsg6+QGgGPTP9S1zpZihWUnHJIptH1oaNTRozDnQ4Gt13M
   dRbhqGn7/iNv/MTn/s/gUfW1jzIQxiU9l+FIyQhRmJZethvw0uqPyVIWi
   w==;
X-CSE-ConnectionGUID: +bPzGsLlRLOZgKNU5YlWAQ==
X-CSE-MsgGUID: Aj5qxmxIQkCNBMiuOWutkw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5313623"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5313623"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 13:06:26 -0800
X-CSE-ConnectionGUID: UdceurU3SfCyrLe4p+dXUA==
X-CSE-MsgGUID: 0dl1/OqsSu6vVTEExrr4Lg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14149132"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 03 Dec 2026 13:06:25 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZE0U-000000003xo-3CEr;
	Thu, 03 Dec 2026 21:06:22 +0000
Date: Thu, 03 Dec 2026 22:05:27 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: net/smc/smc_ib.c:671:18: sparse: sparse: Initializer entry
 defined twice
Message-ID: <20261203215819.9oZSRbNL-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

:::::: 
:::::: Manual check reason: "sparse: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Halil Pasic <pasic@linux.ibm.com>
CC: Paolo Abeni <pabeni@redhat.com>
CC: Sidraya Jayagond <sidraya@linux.ibm.com>
CC: Dust Li <dust.li@linux.alibaba.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: aef3cdb47bbbef9fea9512ed6c02d64394449d53 net/smc: make wr buffer count configurable
date:   1 year, 1 month ago
:::::: branch date: 4 hours ago
:::::: commit date: 1 year, 1 month ago
config: parisc-randconfig-r2307-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203215819.9oZSRbNL-lkp@intel.com/config)
compiler: hppa-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203215819.9oZSRbNL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: aef3cdb47bbb ("net/smc: make wr buffer count configurable")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203215819.9oZSRbNL-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> net/smc/smc_ib.c:671:18: sparse: sparse: Initializer entry defined twice
   net/smc/smc_ib.c:676:18: sparse:   also defined here

vim +671 net/smc/smc_ib.c

f38ba179c6ca94 Ursula Braun   2017-01-09  661  
f38ba179c6ca94 Ursula Braun   2017-01-09  662  /* create a queue pair within the protection domain for a link */
f38ba179c6ca94 Ursula Braun   2017-01-09  663  int smc_ib_create_queue_pair(struct smc_link *lnk)
f38ba179c6ca94 Ursula Braun   2017-01-09  664  {
f38ba179c6ca94 Ursula Braun   2017-01-09  665  	struct ib_qp_init_attr qp_attr = {
f38ba179c6ca94 Ursula Braun   2017-01-09  666  		.event_handler = smc_ib_qp_event_handler,
f38ba179c6ca94 Ursula Braun   2017-01-09  667  		.qp_context = lnk,
f38ba179c6ca94 Ursula Braun   2017-01-09  668  		.send_cq = lnk->smcibdev->roce_cq_send,
f38ba179c6ca94 Ursula Braun   2017-01-09  669  		.recv_cq = lnk->smcibdev->roce_cq_recv,
f38ba179c6ca94 Ursula Braun   2017-01-09  670  		.srq = NULL,
f38ba179c6ca94 Ursula Braun   2017-01-09 @671  		.cap = {
f38ba179c6ca94 Ursula Braun   2017-01-09  672  			.max_send_sge = SMC_IB_MAX_SEND_SGE,
27ef6a9981fe74 Guangguan Wang 2024-12-11  673  			.max_recv_sge = lnk->wr_rx_sge_cnt,
b632eb06973209 Guangguan Wang 2022-05-16  674  			.max_inline_data = 0,
f38ba179c6ca94 Ursula Braun   2017-01-09  675  		},
f38ba179c6ca94 Ursula Braun   2017-01-09  676  		.sq_sig_type = IB_SIGNAL_REQ_WR,
f38ba179c6ca94 Ursula Braun   2017-01-09  677  		.qp_type = IB_QPT_RC,
f38ba179c6ca94 Ursula Braun   2017-01-09  678  	};
f38ba179c6ca94 Ursula Braun   2017-01-09  679  	int rc;
f38ba179c6ca94 Ursula Braun   2017-01-09  680  
aef3cdb47bbbef Halil Pasic    2025-10-27  681  	/* include unsolicited rdma_writes as well,
aef3cdb47bbbef Halil Pasic    2025-10-27  682  	 * there are max. 2 RDMA_WRITE per 1 WR_SEND
aef3cdb47bbbef Halil Pasic    2025-10-27  683  	 */
aef3cdb47bbbef Halil Pasic    2025-10-27  684  	qp_attr.cap.max_send_wr = 3 * lnk->lgr->max_send_wr;
aef3cdb47bbbef Halil Pasic    2025-10-27  685  	qp_attr.cap.max_recv_wr = lnk->lgr->max_recv_wr;
f38ba179c6ca94 Ursula Braun   2017-01-09  686  	lnk->roce_qp = ib_create_qp(lnk->roce_pd, &qp_attr);
f38ba179c6ca94 Ursula Braun   2017-01-09  687  	rc = PTR_ERR_OR_ZERO(lnk->roce_qp);
f38ba179c6ca94 Ursula Braun   2017-01-09  688  	if (IS_ERR(lnk->roce_qp))
f38ba179c6ca94 Ursula Braun   2017-01-09  689  		lnk->roce_qp = NULL;
f38ba179c6ca94 Ursula Braun   2017-01-09  690  	else
f38ba179c6ca94 Ursula Braun   2017-01-09  691  		smc_wr_remember_qp_attr(lnk);
f38ba179c6ca94 Ursula Braun   2017-01-09  692  	return rc;
f38ba179c6ca94 Ursula Braun   2017-01-09  693  }
f38ba179c6ca94 Ursula Braun   2017-01-09  694  

:::::: The code at line 671 was first introduced by commit
:::::: f38ba179c6ca94ebeb0ac6a0956c4ea533151ad8 smc: work request (WR) base for use by LLC and CDC

:::::: TO: Ursula Braun <ubraun@linux.vnet.ibm.com>
:::::: CC: David S. Miller <davem@davemloft.net>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
