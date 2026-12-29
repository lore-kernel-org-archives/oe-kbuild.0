Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798524651;
	b=WpWv2erTn9GKc10/YUepwuIltUqEWk/S5j6o2X2DSxBUFFAVOxqhMz6+QpggZmEeMf7m
	 4jZUb/6BM6bRJQrk4y2DeQIt7LHHyRt9BDxSxd1YJpE5O9hUAs0jQj8f2sNeuS8WWYMDA
	 InIKGQoDOOPzsese+2vVAsxUB3vdM+im5DJxnAEZo2Mpk/Fn/sQD/4OE/UYdcO0DmnGmH
	 flNXWjz/CVjH6oz62CLz6VBtweGcRDtLsl1xhzVaVqPp1S7g/kEJPO/rqsMo8iM/CnbrK
	 7jbtzCuuov84RFl+skHjzN32CjYXRRQ/u7FZhH638c6TSyoKbvhjhZ6i9zcjbave96Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798524651;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=0rk5rtUCE713V0aMCWtIxv2MH6eyfvXxOvlMTsgpno8=;
	b=EmdIINYVRtXTkR2DswdftbIpgdQ9YOmy8PDETGfAI898qlraszxSJ06q4mxNddItbcut
	 WQs+ZeZq9T9vqaSe7ryReW/eT3MRC+NfcxCrYquiQoPQVVnC5nTZiRQLAB/ntjQODSh8p
	 eqSUIVqqPCo9c5xoTmAX6pAFHUapO4veYX09hWalLS8gYPj9NPkSfJJS3zNlJHqw7AkDQ
	 0NIlhUf3RVY6mrx88R3dzleDK+M8/muLOHqmWdtOcHu4606mNgJw0aA2MRSjFEhPJX81d
	 rHt7SYJZhQuhEgU7trXrC5GHHLNTGIzKuNHogPNoR+AQNXkSXNVKUKTOyeIBAuT42Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WGYcHCFM;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EF29F606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 06:10:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EF29F606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WGYcHCFM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798524651; x=1830060651;
  h=date:from:to:cc:subject:message-id;
  bh=0rk5rtUCE713V0aMCWtIxv2MH6eyfvXxOvlMTsgpno8=;
  b=WGYcHCFMRUHevHMFFfKw4UHvLOeKJ8SfdMe0nkV3kGvDVL2qkg82fMnp
   iTpFHgeq7KcVD8I0uEQm2uBcYR7xBksbh/Qor3ZcBL93yxfafTZcRzYAu
   oL9GEy+ig0G18wHEybmUqpOx4sVdzBNzr5fag4l7+ZPHM8nrx2bHTN7X3
   bntZLYaLbiePCtggff4iAwatCIkrNoE3Ayvt21KyrA1fXhHL52rb4JL0r
   v0+VUt7bJZnfyxt3pURsrCFMkyR1blVo54kqzrHIFSD23V1qcQKfySyuG
   rLo4eJtpVkRA3dGu53GSf6ciPAddYUKCsaULQx1AS7JSNWkE5x3Q8Itmb
   g==;
X-CSE-ConnectionGUID: 7zxKWWYhQSazbn5PrOzQQg==
X-CSE-MsgGUID: xlgCF9gPQ8em7UJ60u9H1g==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7471335"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7471335"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 22:10:50 -0800
X-CSE-ConnectionGUID: 4ISYhQh4R8eJEYLf58pmNw==
X-CSE-MsgGUID: /aCqRs3aTZ2V804/Iyx+Mw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="17208951"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 28 Dec 2026 22:10:49 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiQQ2-0000000045X-3aN4;
	Tue, 29 Dec 2026 06:10:46 +0000
Date: Tue, 29 Dec 2026 07:10:42 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [pkshih-rtw:rtw-next 46/85] net/mac80211/iface.c:1490
 ieee80211_do_open() warn: missing unwind goto?
Message-ID: <20261229070225.LMj4lEng-lkp@intel.com>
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
TO: Xiang Mei <xmei5@asu.edu>
CC: Johannes Berg <johannes.berg@intel.com>

tree:   https://github.com/pkshih/rtw rtw-next
head:   ce5f3ec3f7a011efd8c840e40d880b1cb47cda6a
commit: 3b340de07b0c67ff80a96d435eb2b7367d0d87e8 [46/85] wifi: mac80211: keep AP_VLAN link state consistent on set_links failure
:::::: branch date: 8 hours ago
:::::: commit date: 10 hours ago
config: sparc64-randconfig-2200-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229070225.LMj4lEng-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 14.4.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261229070225.LMj4lEng-lkp@intel.com/

New smatch warnings:
net/mac80211/iface.c:1490 ieee80211_do_open() warn: missing unwind goto?

Old smatch warnings:
net/mac80211/iface.c:1998 ieee80211_setup_sdata() error: we previously assumed 'sdata->dev' could be null (see line 1955)

vim +1490 net/mac80211/iface.c

167e33f4f68cc8 Ayala Beker                  2016-09-20  1405  
35f20c14a103ca Johannes Berg                2010-06-10  1406  /*
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1407   * NOTE: Be very careful when changing this function, it must NOT return
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1408   * an error on interface type changes that have been pre-checked, so most
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1409   * checks should be in ieee80211_check_concurrent_iface.
35f20c14a103ca Johannes Berg                2010-06-10  1410   */
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1411  int ieee80211_do_open(struct wireless_dev *wdev, bool coming_up)
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1412  {
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1413  	struct ieee80211_sub_if_data *sdata = IEEE80211_WDEV_TO_SUB_IF(wdev);
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1414  	struct net_device *dev = wdev->netdev;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1415  	struct ieee80211_local *local = sdata->local;
15ddba5f43114c Anjaneyulu                   2023-06-04  1416  	u64 changed = 0;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1417  	int res;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1418  	u32 hw_reconf_flags = 0;
0d143fe1e2efc0 Johannes Berg                2008-09-11  1419  
2a8b665e6bcc3d Johannes Berg                2023-08-28  1420  	lockdep_assert_wiphy(local->hw.wiphy);
2a8b665e6bcc3d Johannes Berg                2023-08-28  1421  
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1422  	switch (sdata->vif.type) {
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1423  	case NL80211_IFTYPE_AP_VLAN: {
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1424  		struct ieee80211_sub_if_data *master;
075e08477d5170 Johannes Berg                2012-07-12  1425  
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1426  		if (!sdata->bss)
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1427  			return -ENOLINK;
ba8c3d6f16a1f9 Felix Fietkau                2015-03-27  1428  
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1429  		list_add(&sdata->u.vlan.list, &sdata->bss->vlans);
ba8c3d6f16a1f9 Felix Fietkau                2015-03-27  1430  
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1431  		master = container_of(sdata->bss,
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1432  				      struct ieee80211_sub_if_data, u.ap);
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1433  		sdata->control_port_protocol =
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1434  			master->control_port_protocol;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1435  		sdata->control_port_no_encrypt =
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1436  			master->control_port_no_encrypt;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1437  		sdata->control_port_over_nl80211 =
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1438  			master->control_port_over_nl80211;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1439  		sdata->control_port_no_preauth =
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1440  			master->control_port_no_preauth;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1441  		sdata->vif.cab_queue = master->vif.cab_queue;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1442  		memcpy(sdata->vif.hw_queue, master->vif.hw_queue,
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1443  		       sizeof(sdata->vif.hw_queue));
6092077ad09ce8 Johannes Berg                2024-01-29  1444  		sdata->vif.bss_conf.chanreq = master->vif.bss_conf.chanreq;
b2c0958b203784 Johannes Berg                2013-03-27  1445  
3b340de07b0c67 Xiang Mei                    2026-11-28  1446  		res = ieee80211_apvlan_link_setup(sdata, master->vif.valid_links);
3b340de07b0c67 Xiang Mei                    2026-11-28  1447  		if (res)
3b340de07b0c67 Xiang Mei                    2026-11-28  1448  			goto err_stop;
3b340de07b0c67 Xiang Mei                    2026-11-28  1449  
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1450  		sdata->crypto_tx_tailroom_needed_cnt +=
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1451  			master->crypto_tx_tailroom_needed_cnt;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1452  
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1453  		break;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1454  		}
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1455  	case NL80211_IFTYPE_AP:
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1456  	case NL80211_IFTYPE_MESH_POINT:
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1457  	case NL80211_IFTYPE_STATION:
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1458  	case NL80211_IFTYPE_MONITOR:
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1459  	case NL80211_IFTYPE_ADHOC:
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1460  	case NL80211_IFTYPE_P2P_DEVICE:
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1461  	case NL80211_IFTYPE_OCB:
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1462  	case NL80211_IFTYPE_NAN:
55f23d68f93a4c Peddolla Harshavardhan Reddy 2026-04-20  1463  	case NL80211_IFTYPE_PD:
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1464  		/* no special treatment */
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1465  		break;
d6c470def51cd9 Miri Korenblit               2026-03-26  1466  	case NL80211_IFTYPE_NAN_DATA:
d6c470def51cd9 Miri Korenblit               2026-03-26  1467  		if (WARN_ON(!rcu_access_pointer(sdata->u.nan_data.nmi)))
d6c470def51cd9 Miri Korenblit               2026-03-26  1468  			return -ENOLINK;
d6c470def51cd9 Miri Korenblit               2026-03-26  1469  		break;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1470  	case NL80211_IFTYPE_UNSPECIFIED:
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1471  	case NUM_NL80211_IFTYPES:
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1472  	case NL80211_IFTYPE_P2P_CLIENT:
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1473  	case NL80211_IFTYPE_P2P_GO:
70d9c59909df63 Johannes Berg                2020-11-09  1474  	case NL80211_IFTYPE_WDS:
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1475  		/* cannot happen */
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1476  		WARN_ON(1);
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1477  		break;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1478  	}
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1479  
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1480  	if (local->open_count == 0) {
c4fdb0818d38fb Johannes Berg                2023-06-04  1481  		/* here we can consider everything in good order (again) */
c4fdb0818d38fb Johannes Berg                2023-06-04  1482  		local->reconfig_failure = false;
c4fdb0818d38fb Johannes Berg                2023-06-04  1483  
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1484  		res = drv_start(local);
ad73dea1a4ac26 Miri Korenblit               2026-03-25  1485  		if (res) {
ad73dea1a4ac26 Miri Korenblit               2026-03-25  1486  			/*
d6c470def51cd9 Miri Korenblit               2026-03-26  1487  			 * no need to worry about AP_VLAN/NAN_DATA cleanup since
d6c470def51cd9 Miri Korenblit               2026-03-26  1488  			 * in that case we can't have open_count == 0
ad73dea1a4ac26 Miri Korenblit               2026-03-25  1489  			 */
ad73dea1a4ac26 Miri Korenblit               2026-03-25 @1490  			return res;
ad73dea1a4ac26 Miri Korenblit               2026-03-25  1491  		}
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1492  		ieee80211_led_radio(local, true);
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1493  		ieee80211_mod_tpt_led_trig(local,
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1494  					   IEEE80211_TPT_LEDTRIG_FL_RADIO, 0);
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1495  	}
5c21e8100dfd57 Ben Greear                   2018-10-23  1496  
b2c0958b203784 Johannes Berg                2013-03-27  1497  	/*
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1498  	 * Copy the hopefully now-present MAC address to
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1499  	 * this interface, if it has the special null one.
b2c0958b203784 Johannes Berg                2013-03-27  1500  	 */
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1501  	if (dev && is_zero_ether_addr(dev->dev_addr)) {
de1352ead8a8cb Jakub Kicinski               2021-10-19  1502  		eth_hw_addr_set(dev, local->hw.wiphy->perm_addr);
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1503  		memcpy(dev->perm_addr, dev->dev_addr, ETH_ALEN);
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1504  
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1505  		if (!is_valid_ether_addr(dev->dev_addr)) {
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1506  			res = -EADDRNOTAVAIL;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1507  			goto err_stop;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1508  		}
b2c0958b203784 Johannes Berg                2013-03-27  1509  	}
b2c0958b203784 Johannes Berg                2013-03-27  1510  
52cebabb1264a5 Felix Fietkau                2024-11-15  1511  	sdata->vif.addr_valid = sdata->vif.type != NL80211_IFTYPE_MONITOR ||
52cebabb1264a5 Felix Fietkau                2024-11-15  1512  				(sdata->u.mntr.flags & MONITOR_FLAG_ACTIVE);
b2c0958b203784 Johannes Berg                2013-03-27  1513  	switch (sdata->vif.type) {
b2c0958b203784 Johannes Berg                2013-03-27  1514  	case NL80211_IFTYPE_AP_VLAN:
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1515  		/* no need to tell driver, but set carrier and chanctx */
bfd8403adddd09 Johannes Berg                2022-05-16  1516  		if (sdata->bss->active) {
90233b0ad215ef Muna Sinada                  2025-03-25  1517  			struct ieee80211_link_data *link;
90233b0ad215ef Muna Sinada                  2025-03-25  1518  
90233b0ad215ef Muna Sinada                  2025-03-25  1519  			for_each_link_data(sdata, link) {
90233b0ad215ef Muna Sinada                  2025-03-25  1520  				ieee80211_link_vlan_copy_chanctx(link);
90233b0ad215ef Muna Sinada                  2025-03-25  1521  			}
90233b0ad215ef Muna Sinada                  2025-03-25  1522  
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1523  			netif_carrier_on(dev);
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1524  			ieee80211_set_vif_encap_ops(sdata);
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1525  		} else {
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1526  			netif_carrier_off(dev);
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1527  		}
b2c0958b203784 Johannes Berg                2013-03-27  1528  		break;
b2c0958b203784 Johannes Berg                2013-03-27  1529  	case NL80211_IFTYPE_MONITOR:
9d40f7e3277427 Felix Fietkau                2024-10-09  1530  		if ((sdata->u.mntr.flags & MONITOR_FLAG_ACTIVE) ||
9d40f7e3277427 Felix Fietkau                2024-10-09  1531  		    ieee80211_hw_check(&local->hw, NO_VIRTUAL_MONITOR)) {
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1532  			res = drv_add_interface(local, sdata);
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1533  			if (res)
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1534  				goto err_stop;
286e696770654d Alexander Wetzel             2025-02-04  1535  		} else {
a5aa46f1ac4f53 Benjamin Berg                2025-11-10  1536  			/* add/configure if there is no non-monitor interface */
a5aa46f1ac4f53 Benjamin Berg                2025-11-10  1537  			if (local->virt_monitors == local->open_count) {
a5aa46f1ac4f53 Benjamin Berg                2025-11-10  1538  				res = ieee80211_add_virtual_monitor(local, sdata);
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1539  				if (res)
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1540  					goto err_stop;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1541  			}
a5aa46f1ac4f53 Benjamin Berg                2025-11-10  1542  
129860044c6110 Alexander Wetzel             2025-02-20  1543  			local->virt_monitors++;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1544  
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1545  			/* must be before the call to ieee80211_configure_filter */
129860044c6110 Alexander Wetzel             2025-02-20  1546  			if (local->virt_monitors == 1) {
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1547  				local->hw.conf.flags |= IEEE80211_CONF_MONITOR;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1548  				hw_reconf_flags |= IEEE80211_CONF_CHANGE_MONITOR;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1549  			}
286e696770654d Alexander Wetzel             2025-02-04  1550  		}
b2c0958b203784 Johannes Berg                2013-03-27  1551  
129860044c6110 Alexander Wetzel             2025-02-20  1552  		local->monitors++;
129860044c6110 Alexander Wetzel             2025-02-20  1553  
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1554  		ieee80211_adjust_monitor_flags(sdata, 1);
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1555  		ieee80211_configure_filter(local);
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1556  		ieee80211_recalc_offload(local);
b2c0958b203784 Johannes Berg                2013-03-27  1557  		ieee80211_recalc_idle(local);
31eba5bc56a932 Felix Fietkau                2013-05-28  1558  
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1559  		netif_carrier_on(dev);
c7b5355b37a59c Ilan Peer                    2025-09-08  1560  		list_add_tail_rcu(&sdata->u.mntr.list, &local->mon_list);
b2c0958b203784 Johannes Berg                2013-03-27  1561  		break;
ad73dea1a4ac26 Miri Korenblit               2026-03-25  1562  	case NL80211_IFTYPE_AP:
ad73dea1a4ac26 Miri Korenblit               2026-03-25  1563  		sdata->bss = &sdata->u.ap;
ad73dea1a4ac26 Miri Korenblit               2026-03-25  1564  		fallthrough;
b2c0958b203784 Johannes Berg                2013-03-27  1565  	default:
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1566  		if (coming_up) {
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1567  			ieee80211_del_virtual_monitor(local);
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1568  			ieee80211_set_sdata_offload_flags(sdata);
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1569  
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1570  			res = drv_add_interface(local, sdata);
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1571  			if (res)
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1572  				goto err_stop;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1573  
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1574  			ieee80211_set_vif_encap_ops(sdata);
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1575  			res = ieee80211_check_queues(sdata,
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1576  				ieee80211_vif_type_p2p(&sdata->vif));
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1577  			if (res)
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1578  				goto err_del_interface;
b2c0958b203784 Johannes Berg                2013-03-27  1579  		}
b2c0958b203784 Johannes Berg                2013-03-27  1580  
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1581  		if (sdata->vif.type == NL80211_IFTYPE_AP) {
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1582  			local->fif_pspoll++;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1583  			local->fif_probe_req++;
b2c0958b203784 Johannes Berg                2013-03-27  1584  
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1585  			ieee80211_configure_filter(local);
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1586  		} else if (sdata->vif.type == NL80211_IFTYPE_ADHOC) {
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1587  			local->fif_probe_req++;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1588  		}
46238845bd609a Johannes Berg                2014-10-21  1589  
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1590  		if (sdata->vif.probe_req_reg)
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1591  			drv_config_iface_filter(local, sdata,
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1592  						FIF_PROBE_REQ,
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1593  						FIF_PROBE_REQ);
b2c0958b203784 Johannes Berg                2013-03-27  1594  
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1595  		if (sdata->vif.type != NL80211_IFTYPE_P2P_DEVICE &&
55f23d68f93a4c Peddolla Harshavardhan Reddy 2026-04-20  1596  		    sdata->vif.type != NL80211_IFTYPE_NAN &&
55f23d68f93a4c Peddolla Harshavardhan Reddy 2026-04-20  1597  		    sdata->vif.type != NL80211_IFTYPE_PD)
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1598  			changed |= ieee80211_reset_erp_info(sdata);
d8675a63518c61 Johannes Berg                2022-06-17  1599  		ieee80211_link_info_change_notify(sdata, &sdata->deflink,
d8675a63518c61 Johannes Berg                2022-06-17  1600  						  changed);
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1601  
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1602  		switch (sdata->vif.type) {
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1603  		case NL80211_IFTYPE_STATION:
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1604  		case NL80211_IFTYPE_ADHOC:
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1605  		case NL80211_IFTYPE_AP:
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1606  		case NL80211_IFTYPE_MESH_POINT:
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1607  		case NL80211_IFTYPE_OCB:
d6c470def51cd9 Miri Korenblit               2026-03-26  1608  		case NL80211_IFTYPE_NAN_DATA:
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1609  			netif_carrier_off(dev);
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1610  			break;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1611  		case NL80211_IFTYPE_P2P_DEVICE:
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1612  		case NL80211_IFTYPE_NAN:
55f23d68f93a4c Peddolla Harshavardhan Reddy 2026-04-20  1613  		case NL80211_IFTYPE_PD:
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1614  			break;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1615  		default:
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1616  			/* not reached */
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1617  			WARN_ON(1);
b2c0958b203784 Johannes Berg                2013-03-27  1618  		}
b2c0958b203784 Johannes Berg                2013-03-27  1619  
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1620  		/*
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1621  		 * Set default queue parameters so drivers don't
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1622  		 * need to initialise the hardware if the hardware
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1623  		 * doesn't start up with sane defaults.
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1624  		 * Enable QoS for anything but station interfaces.
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1625  		 */
b3e2130bf5f6c6 Johannes Berg                2022-06-24  1626  		ieee80211_set_wmm_default(&sdata->deflink, true,
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1627  			sdata->vif.type != NL80211_IFTYPE_STATION);
34d4bc4d41d282 Johannes Berg                2010-08-27  1628  	}
34d4bc4d41d282 Johannes Berg                2010-08-27  1629  
75636525fbfa78 Johannes Berg                2008-07-09  1630  	/*
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1631  	 * set_multicast_list will be invoked by the networking core
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1632  	 * which will check whether any increments here were done in
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1633  	 * error and sync them down to the hardware as filter flags.
75636525fbfa78 Johannes Berg                2008-07-09  1634  	 */
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1635  	if (sdata->flags & IEEE80211_SDATA_ALLMULTI)
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1636  		atomic_inc(&local->iff_allmultis);
75636525fbfa78 Johannes Berg                2008-07-09  1637  
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1638  	if (coming_up)
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1639  		local->open_count++;
f142c6b906da45 Johannes Berg                2012-06-18  1640  
0a44dfc0707495 Johannes Berg                2024-01-29  1641  	if (local->open_count == 1)
0a44dfc0707495 Johannes Berg                2024-01-29  1642  		ieee80211_hw_conf_init(local);
0a44dfc0707495 Johannes Berg                2024-01-29  1643  	else if (hw_reconf_flags)
b74947b4f6ff7c Roopni Devanathan            2025-06-15  1644  		ieee80211_hw_config(local, -1, hw_reconf_flags);
cf0277e714a0db Johannes Berg                2010-01-05  1645  
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1646  	ieee80211_recalc_ps(local);
5a490510ba5fce Johannes Berg                2015-04-22  1647  
c95014e1d05b5a Alexander Wetzel             2022-09-20  1648  	set_bit(SDATA_STATE_RUNNING, &sdata->state);
c95014e1d05b5a Alexander Wetzel             2022-09-20  1649  
cf0277e714a0db Johannes Berg                2010-01-05  1650  	return 0;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1651   err_del_interface:
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1652  	drv_remove_interface(local, sdata);
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1653   err_stop:
78183e8331958f Johannes Berg                2026-09-04  1654  	if (!local->open_count) {
78183e8331958f Johannes Berg                2026-09-04  1655  		ieee80211_led_radio(local, false);
78183e8331958f Johannes Berg                2026-09-04  1656  		ieee80211_mod_tpt_led_trig(local, 0,
78183e8331958f Johannes Berg                2026-09-04  1657  					   IEEE80211_TPT_LEDTRIG_FL_RADIO);
1decf05d0f4de7 Emmanuel Grumbach            2024-06-18  1658  		drv_stop(local, false);
78183e8331958f Johannes Berg                2026-09-04  1659  	}
d6c470def51cd9 Miri Korenblit               2026-03-26  1660  	if (sdata->vif.type == NL80211_IFTYPE_NAN_DATA)
d6c470def51cd9 Miri Korenblit               2026-03-26  1661  		RCU_INIT_POINTER(sdata->u.nan_data.nmi, NULL);
0cd8080e46b834 Johannes Berg                2023-08-28  1662  	if (sdata->vif.type == NL80211_IFTYPE_AP_VLAN)
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1663  		list_del(&sdata->u.vlan.list);
ad73dea1a4ac26 Miri Korenblit               2026-03-25  1664  	/* Might not be initialized yet, but it is harmless */
ad73dea1a4ac26 Miri Korenblit               2026-03-25  1665  	sdata->bss = NULL;
4b7afb52c8e2b4 Felix Fietkau                2020-09-08  1666  	return res;
cf0277e714a0db Johannes Berg                2010-01-05  1667  }
50ff477a8639fa John Crispin                 2019-11-25  1668  

:::::: The code at line 1490 was first introduced by commit
:::::: ad73dea1a4ac26c3ee95dd9c7a01ebe5ce299ac1 wifi: mac80211: cleanup error path of ieee80211_do_open

:::::: TO: Miri Korenblit <miriam.rachel.korenblit@intel.com>
:::::: CC: Johannes Berg <johannes.berg@intel.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
