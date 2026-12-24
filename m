Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798084855;
	b=Jy5UGGv5K/l91S0Oa8gNd/jSyYivAZ5qyDq2dJrcsjQb5r8BVB+R3vh2DfGYDb+JopUR
	 iGxEUAG+jAyoOI4ps8Ork9mij2o8uIJJ0cZxBfsXtAaKUylzWlrQ9HcEqogWbq2NzOi1e
	 iBhoiNoidQ8+aKzY/0lb2zLdm4LtdLsLT7M921j3mMH9spLz1GROKpkGc/aAvqBg0kcdb
	 TVhyAuA0xtruHmhq/1RceL6JZuuMQ5G+TNe/yislIwfqpYZZJpnxWq13VmquyE77onyg6
	 j3QBG42X1HlkpyfKFbSRoGAptYVuKfIICgW+9sGVb5xHIHnHBrGZ4gRfv/wIjRBcXzA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798084855;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=k/EJVyjl9VVsZOhocf3f84NkdxMH9cUAYxBkAolbnGk=;
	b=gYGO6A+RDCLCPv9Zijuo1FgeX6CFZAhV+S9dLHk5jZch1OGGRdmUMy8t7iT7YmooDrtZ
	 6BJ6V1pw0/k2s56X8AEof40jFsMvz2xRBIIiPXVoGO9MMoYSMxg2GO9Gay3JZSmXs2e1G
	 EhUugYaigvV4UAbVbUtgvFWNM+mufAQUC5fJmLFgIkIiBzKANz5GWo9iCkMGqEEUY3iw6
	 9X/JFKoot1m/VGrO5rKIKHyzEnfDSBRCKIgA6iwAp9Zd4umtynZeV90uSkgc99uEagf9f
	 JAwqmwMoOKW1IRC7bCQkfqbKaPS9OzFp4/O9og2YwCvbGyiMAbYsG1T+GXAcOB+sVaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RjCMOUK9;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFCA4606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 04:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFCA4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=RjCMOUK9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798084854; x=1829620854;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=5GIunh+S8xeLGRby2lk+jKwHG6hbA7EaoOhKlzV0EB0=;
  b=RjCMOUK9voU8u2HWOtzrwheT6XkDhNGzj+8UfHToSW3Xf638vkdkQ2Ec
   oNxT1+xlNq9ZczQ/yFCDOGDrAYstnGghyZzbsLh5Xa8m0c3MBfYHC8PbJ
   tlcPK1ofvGDKsHys4kJol+aXWsP4+wnqAaobTnZxqXTMO8/AtJJGbULmx
   mPs50/TuX53mll/WYUHLeL85WLn3ik1AFtc+seBuTyryONX1/OLVHmnuC
   T0Kw/4orGKAK907ppChqUpvyXBSz65Q3l4oQs0YijSMkAdb1y55F+xIla
   MzP7yp0TwLnOGmbNeCQKSh7vwHBHIm1ok+pTLcZpEFdAnm66zUoLKwBs3
   g==;
X-CSE-ConnectionGUID: wvZ/vG9cToWtw2gAt8pSZw==
X-CSE-MsgGUID: 5Wd3S+sgTJK06esiWdDFkA==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="1952474"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="1952474"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 20:00:53 -0800
X-CSE-ConnectionGUID: YLh38XmCTb+JK+fLzjWPfA==
X-CSE-MsgGUID: 2ZPcmW4DQ/ikUfwDcU805A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19972152"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 23 Dec 2026 20:00:53 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xga0X-000000001fz-45UM;
	Thu, 24 Dec 2026 04:00:49 +0000
Date: Thu, 24 Dec 2026 05:00:43 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH mt76] wifi: mt76: mt7925: use the link's CQM RSSI
 threshold on an MLD
Message-ID: <20261224045931.I2zzEar4-lkp@intel.com>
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
In-Reply-To: <20261223-mt7925-cqm-rssi-v1-1-40c022315317@pm.me>
References: <20261223-mt7925-cqm-rssi-v1-1-40c022315317@pm.me>
TO: Craig Keller via B4 Relay <devnull+crgklr.pm.me@kernel.org>
TO: Felix Fietkau <nbd@nbd.name>
TO: Lorenzo Bianconi <lorenzo@kernel.org>
TO: Ryder Lee <ryder.lee@mediatek.com>
CC: Shayne Chen <shayne.chen@mediatek.com>
CC: Sean Wang <sean.wang@mediatek.com>
CC: Jack Kao <jack.kao@mediatek.com>
CC: Ming Yen Hsieh <mingyen.hsieh@mediatek.com>
CC: linux-wireless@vger.kernel.org
CC: stable@vger.kernel.org
CC: Craig Keller <crgklr@pm.me>

Hi Craig,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 7ec7ce74c41551aa39e0c1d6a69c4a2c66377c32]

url:    https://github.com/intel-lab-lkp/linux/commits/Craig-Keller-via-B4-Relay/wifi-mt76-mt7925-use-the-link-s-CQM-RSSI-threshold-on-an-MLD/20261223-155622
base:   7ec7ce74c41551aa39e0c1d6a69c4a2c66377c32
patch link:    https://lore.kernel.org/r/20261223-mt7925-cqm-rssi-v1-1-40c022315317%40pm.me
patch subject: [PATCH mt76] wifi: mt76: mt7925: use the link's CQM RSSI threshold on an MLD
:::::: branch date: 7 hours ago
:::::: commit date: 7 hours ago
config: arm-randconfig-2200-20261224 (https://download.01.org/0day-ci/archive/20261224/20261224045931.I2zzEar4-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261224045931.I2zzEar4-lkp@intel.com/

New smatch warnings:
drivers/net/wireless/mediatek/mt76/mt7925/mcu.c:546 mt7925_mcu_rssi_monitor_iter() error: buffer overflow 'vif->link_conf' 15 <= 16
drivers/net/wireless/mediatek/mt76/mt7925/mcu.c:546 mt7925_mcu_rssi_monitor_iter() error: buffer overflow 'vif->link_conf' 15 <= 16
drivers/net/wireless/mediatek/mt76/mt7925/mcu.c:546 mt7925_mcu_rssi_monitor_iter() error: buffer overflow 'vif->link_conf' 15 <= 16
drivers/net/wireless/mediatek/mt76/mt7925/mcu.c:546 mt7925_mcu_rssi_monitor_iter() error: buffer overflow 'vif->link_conf' 15 <= 16
drivers/net/wireless/mediatek/mt76/mt7925/mcu.c:546 mt7925_mcu_rssi_monitor_iter() error: buffer overflow 'vif->link_conf' 15 <= 16
drivers/net/wireless/mediatek/mt76/mt7925/mcu.c:546 mt7925_mcu_rssi_monitor_iter() error: buffer overflow 'vif->link_conf' 15 <= 16
drivers/net/wireless/mediatek/mt76/mt7925/mcu.c:546 mt7925_mcu_rssi_monitor_iter() error: buffer overflow 'vif->link_conf' 15 <= 16
drivers/net/wireless/mediatek/mt76/mt7925/mcu.c:546 mt7925_mcu_rssi_monitor_iter() error: buffer overflow 'vif->link_conf' 15 <= 16
drivers/net/wireless/mediatek/mt76/mt7925/mcu.c:546 mt7925_mcu_rssi_monitor_iter() error: buffer overflow 'vif->link_conf' 15 <= 16

Old smatch warnings:
drivers/net/wireless/mediatek/mt76/mt7925/mcu.c:1482 mt7925_mcu_set_mlo_roc() warn: variable dereferenced before check 'mconf' (see line 1447)

vim +546 drivers/net/wireless/mediatek/mt76/mt7925/mcu.c

c948b5da6bbec74 Deren Wu     2023-09-18  521  
2a035ae2062f38d Jack Kao     2025-10-01  522  static void
2a035ae2062f38d Jack Kao     2025-10-01  523  mt7925_mcu_rssi_monitor_iter(void *priv, u8 *mac,
2a035ae2062f38d Jack Kao     2025-10-01  524  			     struct ieee80211_vif *vif)
2a035ae2062f38d Jack Kao     2025-10-01  525  {
2a035ae2062f38d Jack Kao     2025-10-01  526  	struct mt7925_uni_rssi_monitor_event *event = priv;
5b25b9706cc7472 Craig Keller 2026-12-23  527  	struct ieee80211_bss_conf *link_conf = &vif->bss_conf;
2a035ae2062f38d Jack Kao     2025-10-01  528  	enum nl80211_cqm_rssi_threshold_event nl_event;
2a035ae2062f38d Jack Kao     2025-10-01  529  	s32 rssi = le32_to_cpu(event->rssi);
2a035ae2062f38d Jack Kao     2025-10-01  530  
2a035ae2062f38d Jack Kao     2025-10-01  531  	if (vif->type != NL80211_IFTYPE_STATION)
2a035ae2062f38d Jack Kao     2025-10-01  532  		return;
2a035ae2062f38d Jack Kao     2025-10-01  533  
2a035ae2062f38d Jack Kao     2025-10-01  534  	if (!(vif->driver_flags & IEEE80211_VIF_SUPPORTS_CQM_RSSI))
2a035ae2062f38d Jack Kao     2025-10-01  535  		return;
2a035ae2062f38d Jack Kao     2025-10-01  536  
5b25b9706cc7472 Craig Keller 2026-12-23  537  	/* mac80211 keeps an MLD's threshold in its links, the same in each,
5b25b9706cc7472 Craig Keller 2026-12-23  538  	 * and leaves vif->bss_conf at 0
5b25b9706cc7472 Craig Keller 2026-12-23  539  	 */
5b25b9706cc7472 Craig Keller 2026-12-23  540  	if (ieee80211_vif_is_mld(vif)) {
5b25b9706cc7472 Craig Keller 2026-12-23  541  		u16 active_links = READ_ONCE(vif->active_links);
5b25b9706cc7472 Craig Keller 2026-12-23  542  
5b25b9706cc7472 Craig Keller 2026-12-23  543  		if (!active_links)
5b25b9706cc7472 Craig Keller 2026-12-23  544  			return;
5b25b9706cc7472 Craig Keller 2026-12-23  545  
5b25b9706cc7472 Craig Keller 2026-12-23 @546  		link_conf = rcu_dereference(vif->link_conf[__ffs(active_links)]);
5b25b9706cc7472 Craig Keller 2026-12-23  547  	}
5b25b9706cc7472 Craig Keller 2026-12-23  548  
5b25b9706cc7472 Craig Keller 2026-12-23  549  	if (!link_conf || !link_conf->cqm_rssi_thold)
5b25b9706cc7472 Craig Keller 2026-12-23  550  		return;
5b25b9706cc7472 Craig Keller 2026-12-23  551  
5b25b9706cc7472 Craig Keller 2026-12-23  552  	if (rssi > link_conf->cqm_rssi_thold)
2a035ae2062f38d Jack Kao     2025-10-01  553  		nl_event = NL80211_CQM_RSSI_THRESHOLD_EVENT_HIGH;
2a035ae2062f38d Jack Kao     2025-10-01  554  	else
2a035ae2062f38d Jack Kao     2025-10-01  555  		nl_event = NL80211_CQM_RSSI_THRESHOLD_EVENT_LOW;
2a035ae2062f38d Jack Kao     2025-10-01  556  
2a035ae2062f38d Jack Kao     2025-10-01  557  	ieee80211_cqm_rssi_notify(vif, nl_event, rssi, GFP_KERNEL);
2a035ae2062f38d Jack Kao     2025-10-01  558  }
2a035ae2062f38d Jack Kao     2025-10-01  559  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
