Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796350484;
	b=DeaH6JEFsUVlRJIaNKCqzmllf6mCZJJhmPfg+NBdzlu55dtHbrUuajCXwDuxMusbmvv/
	 KK5kmeY6hcAs1nDt+Bmuz0tq8XJV8Lr0yge262n3bGofpGTmuK+zMTjYpXUsO9Ff1IlOI
	 7WcqZ55OlVinU5ChmucKZh59JEth5VxNSP0jx4tQUF5WNdTUPNZQD57XEI9OtfeXJbS6Y
	 sa91FXMXPfRsfoBW518YZQom/25bBX6KzJPHNa8A3FSRXUTozesFGoSotzAFqpt7hZzgO
	 y2VIrBiand02EqhlleFCHAa3gtjceTn2MLCX8uTwVfVI+uJ1upGbAlldwW3hdWQHfzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796350484;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=IrbeF9TO8CMsopUjKJYp3DB4se2+KWXUKKF2A0T8cgg=;
	b=s6+Jd+EfWWOQ3eM+lx6YIeQRVjoioEBkRlSyyB202HeNsDTyAxY3ZYzPwHdmSFEyc9Gl
	 bYfePes1YVL3dWDAbMqMn7f5+yEJQNVj51VbO/SjHvKvn2D0UyD/kYsp568r701Grx82a
	 5pbeW85uLz2THYbQBrr7aFfSk0Q49IqbGVCtolNLEJ9ktTp4FFtrXMO3U/NLCixEEnY2E
	 8a1RTYfINtLU2+NgmtaEuoSx+y2Kpu8tx6g95lgiwEUUkoaUcEr/AFuifHD0imM2KL/EH
	 xiCyrnNuADrqH/1zMgXoPzuODAglMAbnyRPcqxbI0/DOj/SuacsG8vflUTnb09qa6xg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XnBrPtyJ;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 458C7606A682
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 02:14:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 458C7606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XnBrPtyJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796350481; x=1827886481;
  h=date:from:to:cc:subject:message-id;
  bh=IrbeF9TO8CMsopUjKJYp3DB4se2+KWXUKKF2A0T8cgg=;
  b=XnBrPtyJLelbA0/Rt+/mAlWoJ7vPeXKTmlOWsE1Fy7axJZ5Kwz+e80H3
   GLTEK5IuA0XQTUmmlaMFI5ZdB+J0mNyTd7sGenuy61qTBG6TqfggEcDNf
   2ayZy2bY3dQXaGIGh3/FOmBZ/fEFgFh33OtBbs7116QSXh68d7wkAEFSR
   7faaJXBif3gN/M96etWHQvs1mTtHvSNyIxeBTBZDJZ+8HtuuIEiSrtdKd
   ybskSbZzcFRauU2RTMmdsjXe9zzRrOIPoOnPjEXJB5TWek1yTJ9M5LUqw
   vBHAPXz+5prbnEo4LbQR276VkLm7RtxtrGM6/qG8n5m2tP4W9yij0Eurx
   A==;
X-CSE-ConnectionGUID: 4jRbCrC9SNqCBFwJ9cmQsg==
X-CSE-MsgGUID: B/57jXE4T9aYjufI4umZdA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5344657"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5344657"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 18:14:38 -0800
X-CSE-ConnectionGUID: SlIyAUy8QR2Bb4hTMSOTVQ==
X-CSE-MsgGUID: Jtzi3+PTTDKZhBEFPQPQlA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="15610413"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 03 Dec 2026 18:14:37 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZIok-00000000482-1x0l;
	Fri, 04 Dec 2026 02:14:34 +0000
Date: Fri, 04 Dec 2026 03:14:22 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/net/ethernet/wangxun/libwx/wx_ethtool.c:815:21:
 sparse: sparse: Initializer entry defined twice
Message-ID: <20261204031010.v6tGwTDs-lkp@intel.com>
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
TO: Mengyuan Lou <mengyuanlou@net-swift.com>
CC: Jakub Kicinski <kuba@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 0ce45ae881fd9041b6ce242de33faa59d8c6cba5 net: libwx: add support for set_ringparam in wx_ethtool_ops_vf
date:   5 months ago
:::::: branch date: 9 hours ago
:::::: commit date: 5 months ago
config: powerpc-randconfig-r2304-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204031010.v6tGwTDs-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 3fe59a78409f353df4e03a79095b0cd4f155135b)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204031010.v6tGwTDs-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 0ce45ae881fd ("net: libwx: add support for set_ringparam in wx_ethtool_ops_vf")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204031010.v6tGwTDs-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/net/ethernet/wangxun/libwx/wx_ethtool.c:815:21: sparse: sparse: Initializer entry defined twice
   drivers/net/ethernet/wangxun/libwx/wx_ethtool.c:815:21: sparse:   also defined here

vim +815 drivers/net/ethernet/wangxun/libwx/wx_ethtool.c

e556f011e2df317 Mengyuan Lou 2025-09-24  778  
0ce45ae881fd904 Mengyuan Lou 2026-07-10  779  static int wx_set_ringparam_vf(struct net_device *netdev,
0ce45ae881fd904 Mengyuan Lou 2026-07-10  780  			       struct ethtool_ringparam *ring,
0ce45ae881fd904 Mengyuan Lou 2026-07-10  781  			       struct kernel_ethtool_ringparam *kernel_ring,
0ce45ae881fd904 Mengyuan Lou 2026-07-10  782  			       struct netlink_ext_ack *extack)
0ce45ae881fd904 Mengyuan Lou 2026-07-10  783  {
0ce45ae881fd904 Mengyuan Lou 2026-07-10  784  	struct wx *wx = netdev_priv(netdev);
0ce45ae881fd904 Mengyuan Lou 2026-07-10  785  	u32 new_rx_count, new_tx_count;
0ce45ae881fd904 Mengyuan Lou 2026-07-10  786  	struct wx_ring *temp_ring;
0ce45ae881fd904 Mengyuan Lou 2026-07-10  787  	int i, err = 0;
0ce45ae881fd904 Mengyuan Lou 2026-07-10  788  
0ce45ae881fd904 Mengyuan Lou 2026-07-10  789  	new_tx_count = clamp_t(u32, ring->tx_pending, WX_MIN_TXD, WX_MAX_TXD);
0ce45ae881fd904 Mengyuan Lou 2026-07-10  790  	new_tx_count = ALIGN(new_tx_count, WX_REQ_TX_DESCRIPTOR_MULTIPLE);
0ce45ae881fd904 Mengyuan Lou 2026-07-10  791  
0ce45ae881fd904 Mengyuan Lou 2026-07-10  792  	new_rx_count = clamp_t(u32, ring->rx_pending, WX_MIN_RXD, WX_MAX_RXD);
0ce45ae881fd904 Mengyuan Lou 2026-07-10  793  	new_rx_count = ALIGN(new_rx_count, WX_REQ_RX_DESCRIPTOR_MULTIPLE);
0ce45ae881fd904 Mengyuan Lou 2026-07-10  794  
0ce45ae881fd904 Mengyuan Lou 2026-07-10  795  	if (new_tx_count == wx->tx_ring_count &&
0ce45ae881fd904 Mengyuan Lou 2026-07-10  796  	    new_rx_count == wx->rx_ring_count)
0ce45ae881fd904 Mengyuan Lou 2026-07-10  797  		return 0;
0ce45ae881fd904 Mengyuan Lou 2026-07-10  798  
0ce45ae881fd904 Mengyuan Lou 2026-07-10  799  	mutex_lock(&wx->reset_lock);
0ce45ae881fd904 Mengyuan Lou 2026-07-10  800  	set_bit(WX_STATE_RESETTING, wx->state);
0ce45ae881fd904 Mengyuan Lou 2026-07-10  801  
0ce45ae881fd904 Mengyuan Lou 2026-07-10  802  	if (!netif_running(wx->netdev)) {
0ce45ae881fd904 Mengyuan Lou 2026-07-10  803  		for (i = 0; i < wx->num_tx_queues; i++)
0ce45ae881fd904 Mengyuan Lou 2026-07-10  804  			wx->tx_ring[i]->count = new_tx_count;
0ce45ae881fd904 Mengyuan Lou 2026-07-10  805  		for (i = 0; i < wx->num_rx_queues; i++)
0ce45ae881fd904 Mengyuan Lou 2026-07-10  806  			wx->rx_ring[i]->count = new_rx_count;
0ce45ae881fd904 Mengyuan Lou 2026-07-10  807  		wx->tx_ring_count = new_tx_count;
0ce45ae881fd904 Mengyuan Lou 2026-07-10  808  		wx->rx_ring_count = new_rx_count;
0ce45ae881fd904 Mengyuan Lou 2026-07-10  809  
0ce45ae881fd904 Mengyuan Lou 2026-07-10  810  		goto clear_reset;
0ce45ae881fd904 Mengyuan Lou 2026-07-10  811  	}
0ce45ae881fd904 Mengyuan Lou 2026-07-10  812  
0ce45ae881fd904 Mengyuan Lou 2026-07-10  813  	/* allocate temporary buffer to store rings in */
0ce45ae881fd904 Mengyuan Lou 2026-07-10  814  	i = max_t(int, wx->num_tx_queues, wx->num_rx_queues);
0ce45ae881fd904 Mengyuan Lou 2026-07-10 @815  	temp_ring = kvmalloc_objs(struct wx_ring, i);
0ce45ae881fd904 Mengyuan Lou 2026-07-10  816  	if (!temp_ring) {
0ce45ae881fd904 Mengyuan Lou 2026-07-10  817  		err = -ENOMEM;
0ce45ae881fd904 Mengyuan Lou 2026-07-10  818  		goto clear_reset;
0ce45ae881fd904 Mengyuan Lou 2026-07-10  819  	}
0ce45ae881fd904 Mengyuan Lou 2026-07-10  820  
0ce45ae881fd904 Mengyuan Lou 2026-07-10  821  	wxvf_down(wx);
0ce45ae881fd904 Mengyuan Lou 2026-07-10  822  	/* wx_set_ring() may partially apply changes before
0ce45ae881fd904 Mengyuan Lou 2026-07-10  823  	 * returning an error. The error indicates that not all
0ce45ae881fd904 Mengyuan Lou 2026-07-10  824  	 * requested ring parameters could be configured.
0ce45ae881fd904 Mengyuan Lou 2026-07-10  825  	 */
0ce45ae881fd904 Mengyuan Lou 2026-07-10  826  	err = wx_set_ring(wx, new_tx_count, new_rx_count, temp_ring);
0ce45ae881fd904 Mengyuan Lou 2026-07-10  827  	if (err)
0ce45ae881fd904 Mengyuan Lou 2026-07-10  828  		wx_err(wx, "failed to set ring parameters: %d", err);
0ce45ae881fd904 Mengyuan Lou 2026-07-10  829  	wx_configure_vf(wx);
0ce45ae881fd904 Mengyuan Lou 2026-07-10  830  	wxvf_up_complete(wx);
0ce45ae881fd904 Mengyuan Lou 2026-07-10  831  	kvfree(temp_ring);
0ce45ae881fd904 Mengyuan Lou 2026-07-10  832  clear_reset:
0ce45ae881fd904 Mengyuan Lou 2026-07-10  833  	clear_bit(WX_STATE_RESETTING, wx->state);
0ce45ae881fd904 Mengyuan Lou 2026-07-10  834  	mutex_unlock(&wx->reset_lock);
0ce45ae881fd904 Mengyuan Lou 2026-07-10  835  	return err;
0ce45ae881fd904 Mengyuan Lou 2026-07-10  836  }
0ce45ae881fd904 Mengyuan Lou 2026-07-10  837  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
