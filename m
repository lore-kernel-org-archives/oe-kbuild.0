Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797828719;
	b=5l3MR20lZUe84rfWanpDZqqhyibYPyMQXvopDSqARX7fFQjAP13L9CMBCmNFQghcRcjK
	 eh6HWk0g59rsGcz2bly0wC+ds2AQAh50dEX20XZE1SMnfIS7B7Os4AOYU7t9GXL5RCwRU
	 IrKQjR8Tqd61f9Y9UUJCRG1DjBRQyb5llHkS6hw7GSqXn81xyr6FuLE74Xwr2M/mW7gn6
	 nHNnx6JRYT5lUaXP7YQRVPfhY196pUxnj43V+LHvvmxhtBz/LsCTjWebQNczs78m2FATG
	 lx1QDZwA7yq4/y0Jv6OhmN2OkIWnzGeQT3vXPRzaLKI9bF6fxipjxACyGt25bGcBDCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797828719;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=iSiEXjZkZ9ogOMyYPv8Ej2hanDKADycPxozSLD+njkY=;
	b=w/BY4Tm1pp4G2f7W5/Ofsff7ob7KsKgyLPxjN3T1ZBb+2Nv7AnXeuhObxacmGoZd/ZLi
	 BNH54voVo5gVLTPch/A2Fg43iviHwNlKo5Si5MWoNx1XnDXETxCeFb8azDcqfw2Jc836+
	 xiz2BHNCpJ4UKntJ6t4iVQqkD1zNhZX1OqG7fIsCw3AJmcrE30Org2lTJGTCGIgafft+M
	 exZoAI8mTqE3WiLt0CeF99qZtpyMfU2oCpcFXIHsZyMGIBiD0f2EoIvi3irzEE7Ccvnsu
	 4fMwX2IBso2EAVDzZ+G0VAEZyWPalja2BCAikKhBt3zghxZGDH3Y8tIFfNyC2q5rJaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bVfhbztV;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A096A606A31A
	for <oe-kbuild@lists.linux.dev>; Mon, 21 Dec 2026 04:51:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A096A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=bVfhbztV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797828717; x=1829364717;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=iSiEXjZkZ9ogOMyYPv8Ej2hanDKADycPxozSLD+njkY=;
  b=bVfhbztVoCKt7oK8avctSNvHFjH3TmvUw3t5dJFRFH4gH87PkASbYH2I
   AiaH8d4INsJ7tjCMwdVRCPPl/YEInF79uhr6cJA7Nze02p8BOX+7pdB6N
   pJXgzq2IN1VtYxRMjFSWRSh4dlZS/THt/ztX4xhzG6PE8ChDV5g0OEmL6
   o6n3UyzGpoIc1czE0rgzJ0WRIno6kaCWL8W1UDHpAeNkic3ESsEuvNj1o
   N/TWFpkffpZPKQkgHHNUINUn6nhq1HO0G8205y94HFcmVHYmuQOHL2Tuu
   DD4RLw7OCXk50ULGXex3SsWtW3D2yVQq4Djp0gajboFTtsdFnURXEbMCM
   Q==;
X-CSE-ConnectionGUID: ZXK/QOW9QBiLEnRIqZ/iWA==
X-CSE-MsgGUID: 508dbEAjRxC8x4YOa4wrog==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="6928161"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="6928161"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 20:51:57 -0800
X-CSE-ConnectionGUID: DNIKAqSzRHaH0Hx6/Q2IIQ==
X-CSE-MsgGUID: HnoQ3XddTSa3+5CGAqrdgw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18871191"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 20 Dec 2026 20:51:56 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfVNK-000000000Jz-0OVj;
	Mon, 21 Dec 2026 04:51:54 +0000
Date: Mon, 21 Dec 2026 05:51:37 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH] wifi: nl80211: allow one or no RSSI threshold on
 range-only drivers
Message-ID: <20261221054516.Od12zgP1-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261212051240.159129-1-dqvinh101@gmail.com>
References: <20261212051240.159129-1-dqvinh101@gmail.com>
TO: Quang Vinh Dang <dqvinh101@gmail.com>
TO: Johannes Berg <johannes@sipsolutions.net>
CC: linux-wireless@vger.kernel.org

Hi Quang,

kernel test robot noticed the following build warnings:

[auto build test WARNING on wireless-next/main]
[also build test WARNING on wireless/main linus/master v7.4 next-20261218]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Quang-Vinh-Dang/wifi-nl80211-allow-one-or-no-RSSI-threshold-on-range-only-drivers/20261211-221240
base:   https://git.kernel.org/pub/scm/linux/kernel/git/wireless/wireless-next.git main
patch link:    https://lore.kernel.org/r/20261212051240.159129-1-dqvinh101%40gmail.com
patch subject: [PATCH] wifi: nl80211: allow one or no RSSI threshold on range-only drivers
:::::: branch date: 9 days ago
:::::: commit date: 9 days ago
config: m68k-randconfig-2200-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221054516.Od12zgP1-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261221054516.Od12zgP1-lkp@intel.com/

New smatch warnings:
net/wireless/nl80211.c:15768 nl80211_set_cqm_rssi() error: we previously assumed 'rdev->ops->set_cqm_rssi_config' could be null (see line 15735)

Old smatch warnings:
net/wireless/nl80211.c:4459 nl80211_set_wiphy() warn: iterator used outside loop: 'wdev'
net/wireless/nl80211.c:4940 nl80211_send_iface() error: we previously assumed 'rdev->ops->get_channel' could be null (see line 4863)

vim +15768 net/wireless/nl80211.c

4a4b8169501b18c Andrew Zaborowski 2017-02-10  15696  
d6dc1a386358979 Juuso Oikarinen   2010-03-23  15697  static int nl80211_set_cqm_rssi(struct genl_info *info,
4a4b8169501b18c Andrew Zaborowski 2017-02-10  15698  				const s32 *thresholds, int n_thresholds,
4a4b8169501b18c Andrew Zaborowski 2017-02-10  15699  				u32 hysteresis)
d6dc1a386358979 Juuso Oikarinen   2010-03-23  15700  {
4c476991062a0a5 Johannes Berg     2010-10-04  15701  	struct cfg80211_registered_device *rdev = info->user_ptr[0];
37c20b2effe987b Johannes Berg     2023-08-16  15702  	struct cfg80211_cqm_config *cqm_config = NULL, *old;
4c476991062a0a5 Johannes Berg     2010-10-04  15703  	struct net_device *dev = info->user_ptr[1];
1da5fcc86d71040 Johannes Berg     2013-08-06  15704  	struct wireless_dev *wdev = dev->ieee80211_ptr;
4a4b8169501b18c Andrew Zaborowski 2017-02-10  15705  	s32 prev = S32_MIN;
7d6904bf26b96ef Johannes Berg     2023-10-05  15706  	int i, err;
d6dc1a386358979 Juuso Oikarinen   2010-03-23  15707  
4a4b8169501b18c Andrew Zaborowski 2017-02-10  15708  	/* Check all values negative and sorted */
4a4b8169501b18c Andrew Zaborowski 2017-02-10  15709  	for (i = 0; i < n_thresholds; i++) {
4a4b8169501b18c Andrew Zaborowski 2017-02-10  15710  		if (thresholds[i] > 0 || thresholds[i] <= prev)
d6dc1a386358979 Juuso Oikarinen   2010-03-23  15711  			return -EINVAL;
d6dc1a386358979 Juuso Oikarinen   2010-03-23  15712  
4a4b8169501b18c Andrew Zaborowski 2017-02-10  15713  		prev = thresholds[i];
4a4b8169501b18c Andrew Zaborowski 2017-02-10  15714  	}
d6dc1a386358979 Juuso Oikarinen   2010-03-23  15715  
074ac8df9f93f2a Johannes Berg     2010-09-16  15716  	if (wdev->iftype != NL80211_IFTYPE_STATION &&
4c476991062a0a5 Johannes Berg     2010-10-04  15717  	    wdev->iftype != NL80211_IFTYPE_P2P_CLIENT)
4c476991062a0a5 Johannes Berg     2010-10-04  15718  		return -EOPNOTSUPP;
d6dc1a386358979 Juuso Oikarinen   2010-03-23  15719  
4a4b8169501b18c Andrew Zaborowski 2017-02-10  15720  	if (n_thresholds == 1 && thresholds[0] == 0) /* Disabling */
4a4b8169501b18c Andrew Zaborowski 2017-02-10  15721  		n_thresholds = 0;
4a4b8169501b18c Andrew Zaborowski 2017-02-10  15722  
7d6904bf26b96ef Johannes Berg     2023-10-05  15723  	old = wiphy_dereference(wdev->wiphy, wdev->cqm_config);
4a4b8169501b18c Andrew Zaborowski 2017-02-10  15724  
7e7efdda6adb385 Johannes Berg     2023-11-06  15725  	/* if already disabled just succeed */
7e7efdda6adb385 Johannes Berg     2023-11-06  15726  	if (!n_thresholds && !old)
7e7efdda6adb385 Johannes Berg     2023-11-06  15727  		return 0;
7e7efdda6adb385 Johannes Berg     2023-11-06  15728  
7e7efdda6adb385 Johannes Berg     2023-11-06  15729  	if (n_thresholds > 1) {
7e7efdda6adb385 Johannes Berg     2023-11-06  15730  		if (!wiphy_ext_feature_isset(&rdev->wiphy,
7e7efdda6adb385 Johannes Berg     2023-11-06  15731  					     NL80211_EXT_FEATURE_CQM_RSSI_LIST) ||
7e7efdda6adb385 Johannes Berg     2023-11-06  15732  		    !rdev->ops->set_cqm_rssi_range_config)
7e7efdda6adb385 Johannes Berg     2023-11-06  15733  			return -EOPNOTSUPP;
7e7efdda6adb385 Johannes Berg     2023-11-06  15734  	} else {
c7d383d9a5acc5f Quang Vinh Dang   2026-12-11 @15735  		if (!rdev->ops->set_cqm_rssi_config &&
c7d383d9a5acc5f Quang Vinh Dang   2026-12-11  15736  		    !rdev->ops->set_cqm_rssi_range_config)
7e7efdda6adb385 Johannes Berg     2023-11-06  15737  			return -EOPNOTSUPP;
7e7efdda6adb385 Johannes Berg     2023-11-06  15738  	}
7e7efdda6adb385 Johannes Berg     2023-11-06  15739  
37c20b2effe987b Johannes Berg     2023-08-16  15740  	if (n_thresholds) {
69050f8d6d075dc Kees Cook         2026-02-20  15741  		cqm_config = kzalloc_flex(*cqm_config, rssi_thresholds,
189f164e573e18d Kees Cook         2026-02-21  15742  					  n_thresholds);
076fc8775dafe99 Johannes Berg     2023-08-29  15743  		if (!cqm_config)
076fc8775dafe99 Johannes Berg     2023-08-29  15744  			return -ENOMEM;
4a4b8169501b18c Andrew Zaborowski 2017-02-10  15745  
4a4b8169501b18c Andrew Zaborowski 2017-02-10  15746  		cqm_config->rssi_hyst = hysteresis;
4a4b8169501b18c Andrew Zaborowski 2017-02-10  15747  		cqm_config->n_rssi_thresholds = n_thresholds;
4a4b8169501b18c Andrew Zaborowski 2017-02-10  15748  		memcpy(cqm_config->rssi_thresholds, thresholds,
40f231e75a1d986 Len Baker         2021-09-19  15749  		       flex_array_size(cqm_config, rssi_thresholds,
40f231e75a1d986 Len Baker         2021-09-19  15750  				       n_thresholds));
7e7efdda6adb385 Johannes Berg     2023-11-06  15751  		cqm_config->use_range_api = n_thresholds > 1 ||
7e7efdda6adb385 Johannes Berg     2023-11-06  15752  					    !rdev->ops->set_cqm_rssi_config;
4a4b8169501b18c Andrew Zaborowski 2017-02-10  15753  
37c20b2effe987b Johannes Berg     2023-08-16  15754  		rcu_assign_pointer(wdev->cqm_config, cqm_config);
7e7efdda6adb385 Johannes Berg     2023-11-06  15755  
7e7efdda6adb385 Johannes Berg     2023-11-06  15756  		if (cqm_config->use_range_api)
7e7efdda6adb385 Johannes Berg     2023-11-06  15757  			err = cfg80211_cqm_rssi_update(rdev, dev, cqm_config);
7e7efdda6adb385 Johannes Berg     2023-11-06  15758  		else
7e7efdda6adb385 Johannes Berg     2023-11-06  15759  			err = rdev_set_cqm_rssi_config(rdev, dev,
7e7efdda6adb385 Johannes Berg     2023-11-06  15760  						       thresholds[0],
7e7efdda6adb385 Johannes Berg     2023-11-06  15761  						       hysteresis);
37c20b2effe987b Johannes Berg     2023-08-16  15762  	} else {
37c20b2effe987b Johannes Berg     2023-08-16  15763  		RCU_INIT_POINTER(wdev->cqm_config, NULL);
7e7efdda6adb385 Johannes Berg     2023-11-06  15764  		/* if enabled as range also disable via range */
7e7efdda6adb385 Johannes Berg     2023-11-06  15765  		if (old->use_range_api)
7e7efdda6adb385 Johannes Berg     2023-11-06  15766  			err = rdev_set_cqm_rssi_range_config(rdev, dev, 0, 0);
7e7efdda6adb385 Johannes Berg     2023-11-06  15767  		else
7e7efdda6adb385 Johannes Berg     2023-11-06 @15768  			err = rdev_set_cqm_rssi_config(rdev, dev, 0, 0);
4a4b8169501b18c Andrew Zaborowski 2017-02-10  15769  	}
4a4b8169501b18c Andrew Zaborowski 2017-02-10  15770  
37c20b2effe987b Johannes Berg     2023-08-16  15771  	if (err) {
37c20b2effe987b Johannes Berg     2023-08-16  15772  		rcu_assign_pointer(wdev->cqm_config, old);
37c20b2effe987b Johannes Berg     2023-08-16  15773  		kfree_rcu(cqm_config, rcu_head);
37c20b2effe987b Johannes Berg     2023-08-16  15774  	} else {
37c20b2effe987b Johannes Berg     2023-08-16  15775  		kfree_rcu(old, rcu_head);
37c20b2effe987b Johannes Berg     2023-08-16  15776  	}
4a4b8169501b18c Andrew Zaborowski 2017-02-10  15777  
4a4b8169501b18c Andrew Zaborowski 2017-02-10  15778  	return err;
d6dc1a386358979 Juuso Oikarinen   2010-03-23  15779  }
d6dc1a386358979 Juuso Oikarinen   2010-03-23  15780  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
