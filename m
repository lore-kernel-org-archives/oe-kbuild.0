Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798536416;
	b=T1TIuPz5eTcC6CdXU6JcENCjjJaElaSOBC0qnBQYC1R8GX2mQnOPwb5laKKPei7r2rk7
	 OkggADC09qHqMrLrOFPkM3StJr9t/TZx3hvTnscHV8TLEeI70IQe5wuDwQEFmO+GwOpf6
	 Y/vSUnYRpWO97YO5oU2FcYtV4fv+l5IV57gh2VRvFoqscsWaauRqsVoTziJqTT8ZdTp8H
	 mDz9pNrVTFNGfnOtLxhravVv/ZpGjUdx5ork4FP7rLB1wuEOKXgPa2omOFbvtsqhJVsAP
	 ljxFI34J1TBOVp3kJP4OkNrxXr9xXBmUGAR8Cyo6zkGayf/w5EWRP/T1oDxSxd6aAlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798536416;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=so6QC/u9+xmfPSrCU5wiC+lYS4eiCsaNzL5E7//+Azw=;
	b=0CHKBR/Ljv3iGo2ZRJy4MJfJ3QB/ueHm0E4TBwIp2KmjMMycN03OZJVOR/idrGGebI4+
	 E0aerwFKpXSQ/Xj5uu08Up9iG3paY1RyrT0yvN0Wp3DGNdmrdRoRjY/mmgMj5Tz8mgAAh
	 UXnO6aI9LLYuQI3AaWvYVa7km1mfD6oOLGfJ5izVWWruijhAzrZDKZBgVu1TVRuavMw+g
	 pa6kpnf0GXwwMPK0hekWyy6sAHkSWvreAv/srTjV5wknm5FzWYMnu95pJIt56h4OiEUHU
	 Gtp3xs912wCcFnDuYSk91poFoHfHlLolpNrTRcsWJEtdA9SosY42Mjl2vWqUmPibJ0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="h/eun3ww";
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0ED86606A682
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 09:26:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0ED86606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=h/eun3ww
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798536417; x=1830072417;
  h=date:from:to:cc:subject:message-id;
  bh=so6QC/u9+xmfPSrCU5wiC+lYS4eiCsaNzL5E7//+Azw=;
  b=h/eun3wwLJtUkrN1lGS/0WTkzoZGqkuB9ZkOGOpRzRO29NSXyRJtSkwS
   yXw4BaAknMS57rdNTy3x4mg8SgN1ZLUn4JjzlLSITwEWQtil2guwaSefD
   KlOUzWei1tBfCzIcCHeyG2BGaQ//mp0x6ZZGOKpbikXVL0YEPeD9fHlIN
   ZFMOmD4jb9/IEPrO7Rfu4eMuYBwm4RRHDVFUuF2ofmpxU/JMY2oXlxXA9
   DAU2lvHAVmkG4I28+Sd4wSo+TMyBdz7j/A7xF38bifnV+384ryYmkRZYK
   PPpNyqqDslR9klCDtGPsEV24e+BX4sXhO9NOKffQELc0OOq6g9WTZeU+J
   g==;
X-CSE-ConnectionGUID: qSz6B6Y0Q0+nLgae28Q4fQ==
X-CSE-MsgGUID: OLrd/OQHRumDC49SYL91eQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7405075"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7405075"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Dec 2026 01:26:55 -0800
X-CSE-ConnectionGUID: l5kgQOuERxSKBQ4VDGIskA==
X-CSE-MsgGUID: qLujtwIJT0KCW+BIkGmZuQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="22371581"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 29 Dec 2026 01:26:54 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiTTn-0000000049l-0tWS;
	Tue, 29 Dec 2026 09:26:51 +0000
Date: Tue, 29 Dec 2026 10:26:02 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [pkshih-rtw:rtw 7/24]
 drivers/net/wireless/st/cw1200/sta.c:1385:1-20: __cw1200_do_unjoin() asserts
 &priv->conf_mutex is held but lacks __must_hold(&priv->conf_mutex) or
 __must_hold_shared(&priv->conf_mutex)
Message-ID: <20261229101755.k17cXcIB-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Sasha Levin <sashal@kernel.org>
CC: Johannes Berg <johannes.berg@intel.com>

tree:   https://github.com/pkshih/rtw rtw
head:   8a4df7805a923c5064cfbd342a3a37816f262368
commit: acd6b8195992a106df4ba5cddbac8a0c6edb6031 [7/24] wifi: cw1200: fix conf_mutex self-deadlock on a failed join
:::::: branch date: 13 hours ago
:::::: commit date: 21 hours ago
config: x86_64-randconfig-2102-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229101755.k17cXcIB-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261229101755.k17cXcIB-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/net/wireless/st/cw1200/sta.c:1385:1-20: __cw1200_do_unjoin() asserts &priv->conf_mutex is held but lacks __must_hold(&priv->conf_mutex) or __must_hold_shared(&priv->conf_mutex)

vim +1385 drivers/net/wireless/st/cw1200/sta.c

a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1378  
acd6b8195992a1 drivers/net/wireless/st/cw1200/sta.c Sasha Levin    2026-12-18  1379  static void __cw1200_do_unjoin(struct cw1200_common *priv)
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1380  {
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1381  	struct wsm_reset reset = {
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1382  		.reset_statistics = true,
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1383  	};
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1384  
acd6b8195992a1 drivers/net/wireless/st/cw1200/sta.c Sasha Levin    2026-12-18 @1385  	lockdep_assert_held(&priv->conf_mutex);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1386  
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1387  	priv->join_pending = false;
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1388  
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1389  	if (atomic_read(&priv->scan.in_progress)) {
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1390  		if (priv->delayed_unjoin)
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1391  			wiphy_dbg(priv->hw->wiphy, "Delayed unjoin is already scheduled.\n");
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1392  		else
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1393  			priv->delayed_unjoin = true;
acd6b8195992a1 drivers/net/wireless/st/cw1200/sta.c Sasha Levin    2026-12-18  1394  		return;
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1395  	}
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1396  
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1397  	priv->delayed_link_loss = false;
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1398  
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1399  	if (!priv->join_status)
acd6b8195992a1 drivers/net/wireless/st/cw1200/sta.c Sasha Levin    2026-12-18  1400  		return;
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1401  
5a6e0cf70743f3 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-08-02  1402  	if (priv->join_status == CW1200_JOIN_STATUS_AP)
acd6b8195992a1 drivers/net/wireless/st/cw1200/sta.c Sasha Levin    2026-12-18  1403  		return;
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1404  
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1405  	cancel_work_sync(&priv->update_filtering_work);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1406  	cancel_work_sync(&priv->set_beacon_wakeup_period_work);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1407  	priv->join_status = CW1200_JOIN_STATUS_PASSIVE;
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1408  
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1409  	/* Unjoin is a reset. */
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1410  	wsm_flush_tx(priv);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1411  	wsm_keep_alive_period(priv, 0);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1412  	wsm_reset(priv, &reset);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1413  	wsm_set_output_power(priv, priv->output_power * 10);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1414  	priv->join_dtim_period = 0;
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1415  	cw1200_setup_mac(priv);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1416  	cw1200_free_event_queue(priv);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1417  	cancel_work_sync(&priv->event_handler);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1418  	cw1200_update_listening(priv, priv->listening);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1419  	cw1200_cqm_bssloss_sm(priv, 0, 0, 0);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1420  
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1421  	/* Disable Block ACKs */
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1422  	wsm_set_block_ack_policy(priv, 0, 0);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1423  
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1424  	priv->disable_beacon_filter = false;
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1425  	cw1200_update_filtering(priv);
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1426  	memset(&priv->association_mode, 0,
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1427  	       sizeof(priv->association_mode));
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1428  	memset(&priv->bss_params, 0, sizeof(priv->bss_params));
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1429  	priv->setbssparams_done = false;
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1430  	memset(&priv->firmware_ps_mode, 0,
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1431  	       sizeof(priv->firmware_ps_mode));
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1432  
a910e4a94f6923 drivers/net/wireless/cw1200/sta.c    Solomon Peachy 2013-05-24  1433  	pr_debug("[STA] Unjoin completed.\n");
acd6b8195992a1 drivers/net/wireless/st/cw1200/sta.c Sasha Levin    2026-12-18  1434  }
acd6b8195992a1 drivers/net/wireless/st/cw1200/sta.c Sasha Levin    2026-12-18  1435  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
