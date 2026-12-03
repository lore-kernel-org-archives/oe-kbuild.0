Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316674;
	b=um5C3Psnbb6+7TF6QzWP2310/b0V3kyE4F5MHvPvGnqK08AQ2u5oE+uhwJSOqfP6VLvI
	 K6RICqVdMMeqKw56Gho8RImLYPTMHn1+/RbWWTlmk8GsLT/EqLPy3fUoX267hVZXNIIOC
	 Exd1N563QqFxDoJddT2OUH1Nu2fqFQ1C6s05fORUJFsmSqyVXMKtD5OOp9B2Lqh3YaBiM
	 RajKwTnIkBU0qCAAUk+fiS3dWSebT0k0cHBciLE+W5Ern69nGrsWDE6uqPSeqHh06qkAg
	 3ZbjIKoRgjn0nIPReevzTzBdey6R8yWetF7gd/J/neqAixvyggnkF6FhGsxYYtGwfGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316674;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=aoeY3PiD3DqmLpbBwu4LPP8A5lHsvFh/UUgw55BGIGY=;
	b=hjP7laPIXfqCXDVP83YJ0JIxF6r7QLhSF4Q5xuLGZbsYIm1iLEPxXwy4Jd+zfQiFvbKS
	 Of3UJhmGNySfYBK2B1+Soyvyp13ENh/cxvQwCsfHyoJOsqsOC6/qGPHm5eNDQQ7FLMFgA
	 /rSNvIbQNKVb+261qoRM2AHQ4M0OzoXzIGEjnkpiYb7d3HtWKDQPdjffuSt2hfrt4xZrH
	 01IsSdklM3f46ZYN/+7T+JKT1dz7ici9ZvY4XeyrUvPSR7ETD4ksmO3N3TnsDnyxkCiiA
	 mtGMSIfBUQg31W8YNrzI0S5m7Fqb2GdSyT5EJORBMYbHMw2/hRdsc7t+Tr3dTGhBnBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="lHxTI1/V";
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 238E9606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 16:51:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 238E9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=lHxTI1/V
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796316673; x=1827852673;
  h=date:from:to:cc:subject:message-id;
  bh=aoeY3PiD3DqmLpbBwu4LPP8A5lHsvFh/UUgw55BGIGY=;
  b=lHxTI1/VhHnebUtxQB6TVwkpCU+AWjBJowh4p87+iPQ4fjGof67FGb7f
   dLV68mdiQRtfjSX0G9kw9QIZ2heYuwc8m2iUaiyZSJGh2UftefA/UXe8k
   dQBq85y7aKByCpjb9pljZr8bFFG9ULGcHxz7U3WPHv896AywHR+S/0PeB
   Q11BwCIT9PADOnPkzapM8SZ6Y3c/QIL6ptw0y5yTwzZyIRotHIn1pWQh8
   Xezx88Bfvz7pBTjFtt4KxoGJfVmFagVi6amIUGdpaoCGJv0h8JQaYtV2U
   2wi1lEciQhqzDKaNfVENhsrnJHewRaXPTpqEXOJOF67crQJ0/A/W2l2Pt
   g==;
X-CSE-ConnectionGUID: eraZIxWoTfKdPitaI5YfHQ==
X-CSE-MsgGUID: LU7peSSbQWu+Kqh7yQLnlw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5302507"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5302507"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:51:12 -0800
X-CSE-ConnectionGUID: tcWVM1jrSzKlHfv/Of688A==
X-CSE-MsgGUID: Z+mO13A4Q1qghmwelSfLAw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="14048249"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 03 Dec 2026 08:51:12 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZA1V-000000003pi-0DOb;
	Thu, 03 Dec 2026 16:51:09 +0000
Date: Thu, 03 Dec 2026 17:50:41 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/net/ethernet/amd/xgbe/xgbe-selftest.c:106:17:
 sparse: sparse: Initializer entry defined twice
Message-ID: <20261203174202.gqcC8Wwg-lkp@intel.com>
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
TO: Raju Rangoju <Raju.Rangoju@amd.com>
CC: Paolo Abeni <pabeni@redhat.com>
CC: Maxime Chevallier <maxime.chevallier@bootlin.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 862a64c83faf7708e7e79498193ff5270543a68d amd-xgbe: introduce support ethtool selftest
date:   1 year, 1 month ago
:::::: branch date: 15 hours ago
:::::: commit date: 1 year, 1 month ago
config: arm64-randconfig-r2307-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203174202.gqcC8Wwg-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203174202.gqcC8Wwg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 862a64c83faf ("amd-xgbe: introduce support ethtool selftest")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203174202.gqcC8Wwg-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/net/ethernet/amd/xgbe/xgbe-selftest.c:106:17: sparse: sparse: Initializer entry defined twice
   drivers/net/ethernet/amd/xgbe/xgbe-selftest.c:106:17: sparse:   also defined here

vim +106 drivers/net/ethernet/amd/xgbe/xgbe-selftest.c

862a64c83faf770 Raju Rangoju 2025-10-31   98  
862a64c83faf770 Raju Rangoju 2025-10-31   99  static int __xgbe_test_loopback(struct xgbe_prv_data *pdata,
862a64c83faf770 Raju Rangoju 2025-10-31  100  				struct net_packet_attrs *attr)
862a64c83faf770 Raju Rangoju 2025-10-31  101  {
862a64c83faf770 Raju Rangoju 2025-10-31  102  	struct net_test_priv *tdata;
862a64c83faf770 Raju Rangoju 2025-10-31  103  	struct sk_buff *skb = NULL;
862a64c83faf770 Raju Rangoju 2025-10-31  104  	int ret = 0;
862a64c83faf770 Raju Rangoju 2025-10-31  105  
862a64c83faf770 Raju Rangoju 2025-10-31 @106  	tdata = kzalloc(sizeof(*tdata), GFP_KERNEL);
862a64c83faf770 Raju Rangoju 2025-10-31  107  	if (!tdata)
862a64c83faf770 Raju Rangoju 2025-10-31  108  		return -ENOMEM;
862a64c83faf770 Raju Rangoju 2025-10-31  109  
862a64c83faf770 Raju Rangoju 2025-10-31  110  	tdata->ok = false;
862a64c83faf770 Raju Rangoju 2025-10-31  111  	init_completion(&tdata->comp);
862a64c83faf770 Raju Rangoju 2025-10-31  112  
862a64c83faf770 Raju Rangoju 2025-10-31  113  	tdata->pt.type = htons(ETH_P_IP);
862a64c83faf770 Raju Rangoju 2025-10-31  114  	tdata->pt.func = xgbe_test_loopback_validate;
862a64c83faf770 Raju Rangoju 2025-10-31  115  	tdata->pt.dev = pdata->netdev;
862a64c83faf770 Raju Rangoju 2025-10-31  116  	tdata->pt.af_packet_priv = tdata;
862a64c83faf770 Raju Rangoju 2025-10-31  117  	tdata->packet = attr;
862a64c83faf770 Raju Rangoju 2025-10-31  118  
862a64c83faf770 Raju Rangoju 2025-10-31  119  	dev_add_pack(&tdata->pt);
862a64c83faf770 Raju Rangoju 2025-10-31  120  
862a64c83faf770 Raju Rangoju 2025-10-31  121  	skb = net_test_get_skb(pdata->netdev, xgbe_test_id, attr);
862a64c83faf770 Raju Rangoju 2025-10-31  122  	if (!skb) {
862a64c83faf770 Raju Rangoju 2025-10-31  123  		ret = -ENOMEM;
862a64c83faf770 Raju Rangoju 2025-10-31  124  		goto cleanup;
862a64c83faf770 Raju Rangoju 2025-10-31  125  	}
862a64c83faf770 Raju Rangoju 2025-10-31  126  
862a64c83faf770 Raju Rangoju 2025-10-31  127  	xgbe_test_id++;
862a64c83faf770 Raju Rangoju 2025-10-31  128  	ret = dev_direct_xmit(skb, attr->queue_mapping);
862a64c83faf770 Raju Rangoju 2025-10-31  129  	if (ret)
862a64c83faf770 Raju Rangoju 2025-10-31  130  		goto cleanup;
862a64c83faf770 Raju Rangoju 2025-10-31  131  
862a64c83faf770 Raju Rangoju 2025-10-31  132  	if (!attr->timeout)
862a64c83faf770 Raju Rangoju 2025-10-31  133  		attr->timeout = NET_LB_TIMEOUT;
862a64c83faf770 Raju Rangoju 2025-10-31  134  
862a64c83faf770 Raju Rangoju 2025-10-31  135  	wait_for_completion_timeout(&tdata->comp, attr->timeout);
862a64c83faf770 Raju Rangoju 2025-10-31  136  	ret = tdata->ok ? 0 : -ETIMEDOUT;
862a64c83faf770 Raju Rangoju 2025-10-31  137  
862a64c83faf770 Raju Rangoju 2025-10-31  138  	if (ret)
862a64c83faf770 Raju Rangoju 2025-10-31  139  		netdev_err(pdata->netdev, "Response timedout: ret %d\n", ret);
862a64c83faf770 Raju Rangoju 2025-10-31  140  cleanup:
862a64c83faf770 Raju Rangoju 2025-10-31  141  	dev_remove_pack(&tdata->pt);
862a64c83faf770 Raju Rangoju 2025-10-31  142  	kfree(tdata);
862a64c83faf770 Raju Rangoju 2025-10-31  143  	return ret;
862a64c83faf770 Raju Rangoju 2025-10-31  144  }
862a64c83faf770 Raju Rangoju 2025-10-31  145  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
