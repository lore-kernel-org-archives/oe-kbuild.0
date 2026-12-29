Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798519067;
	b=F5Z14leKl3XKf1tWKBLiYm0JOYt4//BVpp3yHYBb3Tw1njQD9Yk9N/4B4PbhtNBrZA5J
	 hBC3enyYnio2ZMR7mkAATgrSQQh0JZtF9G+YShNVutiGv+oc1aiG6qRq4ZPfqOkKiXKdM
	 aF6oa+kkvfts9L8RSPvcwvkdNT3MPZGS/XAe0CA44W2KNH9ch5ZN1bjvDR4UmtC4c0suG
	 UHK24FMBCrYJByUDgI0s/AhoV/Cai0Rokie1Doi9oXoIZP5ejT8PNThGWMyZeMhGO2MlA
	 VqHlIarOk2US2PB2ShdtIbtQfIodB29M40rUSVRQ8xilgXSbdquqsrTcVVkP8YmacwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798519067;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=NL+DygRA5wBC66Pubhmsamo6Uz/rJQZEyBVXCBRZdFk=;
	b=QabBnpooWdxFmiOEBLs06RMCJ0W40P25HVkqMNjT3RxoeAaMKNB0vDviaV95+KCXo28z
	 F26vgX+N3zDt3DUa9XZBVy5K+rfuubQ6GMAcNAtbN9yRUNe61evVraGtNA32hkl50wNln
	 fCtNx8LyuRTg78ktEcc0hBIXDAcEu3ylVEyIs6bsDU/252f81UBNlumJB3AtAiSvq9UBZ
	 uHbh+FM2wx8PrCatGUVCthejidSOATZ2R0HFtuQG8h+KZt7aofKpuQV95K2Up0F1SowiS
	 8vX+JTNMG1nYHu1JhoMoHbfDOWwbcaG46oqzxmGn1Hq4Yo2uKIq1iZBIHiBCANW8oYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OkHtne2l;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53CC3606A31F
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 04:37:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53CC3606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OkHtne2l
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798519067; x=1830055067;
  h=date:from:to:cc:subject:message-id;
  bh=TxHUye3xKgwwY0XiU2QUBH4e8+6cShqK/PGcqLNhwfY=;
  b=OkHtne2ltXMBHldn/iPSXSW63kQTHFvx1mNfr2iEnrnk6OnsPC9P3TCI
   pet7Oxodc874XLWzrlzyxOIyoSmeEyaMLxycVmIB6r7rSpsKelrzwxpTk
   3Qw3jBZUJOzYQax6FxlD7k0Xu2fDVtget3EZTCObQzgHbqJ+/iBNEaynL
   BxpUF2gsSirzWvflAgxaVx8lHnZYDfGnVMJ6BUpFQp6R7tj0GjR/edTMJ
   /od8kXMVqKGSuhuVCXEhObddI2Yb0e8yI85GmHPuqz7/3h++IEGtrcasW
   3iBUpsCzlmARyeNUmopy/jw3VlpSN4M+lfIlyhYXedBvc3mAtR4q/l+Vu
   g==;
X-CSE-ConnectionGUID: T4Ni7p/FR72qKnZMgTlW7A==
X-CSE-MsgGUID: ACcLJIx1Skultowt/ZGxKQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="367278"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="367278"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 20:37:47 -0800
X-CSE-ConnectionGUID: w61CVfAMT+imZdUKsxfEcQ==
X-CSE-MsgGUID: LTX5IoEKSWuMlDWrC5TFYw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20902573"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 28 Dec 2026 20:37:46 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiOxz-0000000043X-2Ole;
	Tue, 29 Dec 2026 04:37:43 +0000
Date: Tue, 29 Dec 2026 05:37:00 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [pkshih-rtw:rtw-next 33/85] net/mac80211/tx.c:7179
 ieee80211_tx_control_port() error: testing array offset 'link_id' after use.
Message-ID: <20261229052642.HwwwAVSM-lkp@intel.com>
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
TO: Zhao Li <enderaoelyther@gmail.com>
CC: Johannes Berg <johannes.berg@intel.com>

tree:   https://github.com/pkshih/rtw rtw-next
head:   ce5f3ec3f7a011efd8c840e40d880b1cb47cda6a
commit: 08663bb48234404cd8af604c74e0b7e616e6c530 [33/85] wifi: mac80211: allow automatic control-port link selection
:::::: branch date: 7 hours ago
:::::: commit date: 8 hours ago
config: sparc64-randconfig-2200-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229052642.HwwwAVSM-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 14.4.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261229052642.HwwwAVSM-lkp@intel.com/

New smatch warnings:
net/mac80211/tx.c:7179 ieee80211_tx_control_port() error: testing array offset 'link_id' after use.

Old smatch warnings:
net/mac80211/tx.c:3706 ieee80211_xmit_fast_finish() error: we previously assumed 'key' could be null (see line 3674)

vim +/link_id +7179 net/mac80211/tx.c

eef25a6679adb3 Johannes Berg         2022-06-01  7055  
911806491425d7 Denis Kenzior         2018-03-26  7056  int ieee80211_tx_control_port(struct wiphy *wiphy, struct net_device *dev,
911806491425d7 Denis Kenzior         2018-03-26  7057  			      const u8 *buf, size_t len,
dca9ca2d588bd2 Markus Theil          2020-05-08  7058  			      const u8 *dest, __be16 proto, bool unencrypted,
51ba92052ebd84 Arend van Spriel      2026-07-31  7059  			      int link_id, u64 cookie)
911806491425d7 Denis Kenzior         2018-03-26  7060  {
911806491425d7 Denis Kenzior         2018-03-26  7061  	struct ieee80211_sub_if_data *sdata = IEEE80211_DEV_TO_SUB_IF(dev);
911806491425d7 Denis Kenzior         2018-03-26  7062  	struct ieee80211_local *local = sdata->local;
8516aa4f05b268 Johannes Berg         2026-08-03  7063  	struct ieee80211_tx_info *info;
a64a20fb270f24 Johannes Berg         2026-08-03  7064  	bool group_addressed;
10cb8e617560fc Markus Theil          2021-02-06  7065  	struct sta_info *sta;
911806491425d7 Denis Kenzior         2018-03-26  7066  	struct sk_buff *skb;
911806491425d7 Denis Kenzior         2018-03-26  7067  	struct ethhdr *ehdr;
b95d2ccd2ccb83 Johannes Berg         2020-03-26  7068  	u32 ctrl_flags = 0;
a7528198add88a Markus Theil          2020-05-27  7069  	u32 flags = 0;
dd820ed6336ad3 Johannes Berg         2022-07-19  7070  	int err;
911806491425d7 Denis Kenzior         2018-03-26  7071  
911806491425d7 Denis Kenzior         2018-03-26  7072  	/* Only accept CONTROL_PORT_PROTOCOL configured in CONNECT/ASSOCIATE
911806491425d7 Denis Kenzior         2018-03-26  7073  	 * or Pre-Authentication
911806491425d7 Denis Kenzior         2018-03-26  7074  	 */
911806491425d7 Denis Kenzior         2018-03-26  7075  	if (proto != sdata->control_port_protocol &&
911806491425d7 Denis Kenzior         2018-03-26  7076  	    proto != cpu_to_be16(ETH_P_PREAUTH))
911806491425d7 Denis Kenzior         2018-03-26  7077  		return -EINVAL;
911806491425d7 Denis Kenzior         2018-03-26  7078  
b95d2ccd2ccb83 Johannes Berg         2020-03-26  7079  	if (proto == sdata->control_port_protocol)
5af7fef39d7952 Markus Theil          2020-06-17  7080  		ctrl_flags |= IEEE80211_TX_CTRL_PORT_CTRL_PROTO |
5af7fef39d7952 Markus Theil          2020-06-17  7081  			      IEEE80211_TX_CTRL_SKIP_MPATH_LOOKUP;
b95d2ccd2ccb83 Johannes Berg         2020-03-26  7082  
911806491425d7 Denis Kenzior         2018-03-26  7083  	if (unencrypted)
a7528198add88a Markus Theil          2020-05-27  7084  		flags |= IEEE80211_TX_INTFL_DONT_ENCRYPT;
a7528198add88a Markus Theil          2020-05-27  7085  
10cb8e617560fc Markus Theil          2021-02-06  7086  	flags |= IEEE80211_TX_INTFL_NL80211_FRAME_TX;
911806491425d7 Denis Kenzior         2018-03-26  7087  
911806491425d7 Denis Kenzior         2018-03-26  7088  	skb = dev_alloc_skb(local->hw.extra_tx_headroom +
911806491425d7 Denis Kenzior         2018-03-26  7089  			    sizeof(struct ethhdr) + len);
911806491425d7 Denis Kenzior         2018-03-26  7090  	if (!skb)
911806491425d7 Denis Kenzior         2018-03-26  7091  		return -ENOMEM;
911806491425d7 Denis Kenzior         2018-03-26  7092  
911806491425d7 Denis Kenzior         2018-03-26  7093  	skb_reserve(skb, local->hw.extra_tx_headroom + sizeof(struct ethhdr));
911806491425d7 Denis Kenzior         2018-03-26  7094  
911806491425d7 Denis Kenzior         2018-03-26  7095  	skb_put_data(skb, buf, len);
911806491425d7 Denis Kenzior         2018-03-26  7096  
911806491425d7 Denis Kenzior         2018-03-26  7097  	ehdr = skb_push(skb, sizeof(struct ethhdr));
911806491425d7 Denis Kenzior         2018-03-26  7098  	memcpy(ehdr->h_dest, dest, ETH_ALEN);
67207bab934141 Andrei Otcheretianski 2022-06-30  7099  
9dd1953846c7cd Johannes Berg         2022-07-19  7100  	/* we may override the SA for MLO STA later */
67207bab934141 Andrei Otcheretianski 2022-06-30  7101  	if (link_id < 0) {
a64a20fb270f24 Johannes Berg         2026-08-03  7102  		link_id = IEEE80211_LINK_UNSPECIFIED;
8079e4fee5639c Johannes Berg         2020-02-24  7103  		memcpy(ehdr->h_source, sdata->vif.addr, ETH_ALEN);
67207bab934141 Andrei Otcheretianski 2022-06-30  7104  	} else {
67207bab934141 Andrei Otcheretianski 2022-06-30  7105  		struct ieee80211_bss_conf *link_conf;
67207bab934141 Andrei Otcheretianski 2022-06-30  7106  
67207bab934141 Andrei Otcheretianski 2022-06-30  7107  		rcu_read_lock();
67207bab934141 Andrei Otcheretianski 2022-06-30  7108  		link_conf = rcu_dereference(sdata->vif.link_conf[link_id]);
67207bab934141 Andrei Otcheretianski 2022-06-30  7109  		if (!link_conf) {
67207bab934141 Andrei Otcheretianski 2022-06-30  7110  			dev_kfree_skb(skb);
67207bab934141 Andrei Otcheretianski 2022-06-30  7111  			rcu_read_unlock();
67207bab934141 Andrei Otcheretianski 2022-06-30  7112  			return -ENOLINK;
67207bab934141 Andrei Otcheretianski 2022-06-30  7113  		}
67207bab934141 Andrei Otcheretianski 2022-06-30  7114  		memcpy(ehdr->h_source, link_conf->addr, ETH_ALEN);
67207bab934141 Andrei Otcheretianski 2022-06-30  7115  		rcu_read_unlock();
67207bab934141 Andrei Otcheretianski 2022-06-30  7116  	}
67207bab934141 Andrei Otcheretianski 2022-06-30  7117  
911806491425d7 Denis Kenzior         2018-03-26  7118  	ehdr->h_proto = proto;
911806491425d7 Denis Kenzior         2018-03-26  7119  
911806491425d7 Denis Kenzior         2018-03-26  7120  	skb->dev = dev;
10cb8e617560fc Markus Theil          2021-02-06  7121  	skb->protocol = proto;
911806491425d7 Denis Kenzior         2018-03-26  7122  	skb_reset_network_header(skb);
911806491425d7 Denis Kenzior         2018-03-26  7123  	skb_reset_mac_header(skb);
911806491425d7 Denis Kenzior         2018-03-26  7124  
10cb8e617560fc Markus Theil          2021-02-06  7125  	/* update QoS header to prioritize control port frames if possible,
4b482281eeb263 Dmitry Antipov        2024-09-13  7126  	 * prioritization also happens for control port frames send over
10cb8e617560fc Markus Theil          2021-02-06  7127  	 * AF_PACKET
10cb8e617560fc Markus Theil          2021-02-06  7128  	 */
10cb8e617560fc Markus Theil          2021-02-06  7129  	rcu_read_lock();
5b8528cb74fc5a Johannes Berg         2026-10-09  7130  
5b8528cb74fc5a Johannes Berg         2026-10-09  7131  	/* do_stop() synchronizes RCU before the interface type can change */
5b8528cb74fc5a Johannes Berg         2026-10-09  7132  	if (!ieee80211_sdata_running(sdata)) {
5b8528cb74fc5a Johannes Berg         2026-10-09  7133  		dev_kfree_skb(skb);
5b8528cb74fc5a Johannes Berg         2026-10-09  7134  		rcu_read_unlock();
5b8528cb74fc5a Johannes Berg         2026-10-09  7135  		return -ENETDOWN;
5b8528cb74fc5a Johannes Berg         2026-10-09  7136  	}
5b8528cb74fc5a Johannes Berg         2026-10-09  7137  
7f93ca31f7fd9b Felix Fietkau         2026-09-16  7138  	err = ieee80211_lookup_ra_sta(sdata, skb, &sta, true);
dd820ed6336ad3 Johannes Berg         2022-07-19  7139  	if (err) {
62b03f45c63524 Yang Yingliang        2022-08-18  7140  		dev_kfree_skb(skb);
dd820ed6336ad3 Johannes Berg         2022-07-19  7141  		rcu_read_unlock();
dd820ed6336ad3 Johannes Berg         2022-07-19  7142  		return err;
dd820ed6336ad3 Johannes Berg         2022-07-19  7143  	}
10cb8e617560fc Markus Theil          2021-02-06  7144  
a64a20fb270f24 Johannes Berg         2026-08-03  7145  	group_addressed = IS_ERR(sta);
d5a014204a3bfa Johannes Berg         2026-08-03  7146  	if (IS_ERR(sta))
d5a014204a3bfa Johannes Berg         2026-08-03  7147  		sta = NULL;
10cb8e617560fc Markus Theil          2021-02-06  7148  
d5a014204a3bfa Johannes Berg         2026-08-03  7149  	skb_set_queue_mapping(skb, ieee80211_select_queue(sdata, sta, skb));
9dd1953846c7cd Johannes Berg         2022-07-19  7150  
08663bb4823440 Zhao Li               2026-11-16  7151  	/* The SA must match the TA that ieee80211_build_hdr() will use. */
08663bb4823440 Zhao Li               2026-11-16  7152  	if (sta && sdata->vif.type == NL80211_IFTYPE_AP) {
08663bb4823440 Zhao Li               2026-11-16  7153  		err = ieee80211_ap_tx_addr_get(sdata, sta, ehdr->h_source,
08663bb4823440 Zhao Li               2026-11-16  7154  					       NULL);
08663bb4823440 Zhao Li               2026-11-16  7155  		if (err) {
08663bb4823440 Zhao Li               2026-11-16  7156  			dev_kfree_skb(skb);
08663bb4823440 Zhao Li               2026-11-16  7157  			rcu_read_unlock();
08663bb4823440 Zhao Li               2026-11-16  7158  			return err;
08663bb4823440 Zhao Li               2026-11-16  7159  		}
08663bb4823440 Zhao Li               2026-11-16  7160  	} else if (sta && sta->sta.mlo) {
9dd1953846c7cd Johannes Berg         2022-07-19  7161  		memcpy(ehdr->h_source, sdata->vif.addr, ETH_ALEN);
08663bb4823440 Zhao Li               2026-11-16  7162  	}
d5a014204a3bfa Johannes Berg         2026-08-03  7163  
8516aa4f05b268 Johannes Berg         2026-08-03  7164  	info = IEEE80211_SKB_CB(skb);
8516aa4f05b268 Johannes Berg         2026-08-03  7165  	memset(info, 0, sizeof(*info));
8516aa4f05b268 Johannes Berg         2026-08-03  7166  	info->flags = flags;
a64a20fb270f24 Johannes Berg         2026-08-03  7167  	ctrl_flags |= u32_encode_bits(link_id, IEEE80211_TX_CTRL_MLO_LINK);
8516aa4f05b268 Johannes Berg         2026-08-03  7168  	info->control.flags = ctrl_flags;
8516aa4f05b268 Johannes Berg         2026-08-03  7169  
a64a20fb270f24 Johannes Berg         2026-08-03  7170  	if (!group_addressed)
a64a20fb270f24 Johannes Berg         2026-08-03  7171  		ieee80211_store_ack_skb(local, skb, cookie);
a64a20fb270f24 Johannes Berg         2026-08-03  7172  
a64a20fb270f24 Johannes Berg         2026-08-03  7173  	skb = ieee80211_build_hdr(sdata, skb, sta);
d5a014204a3bfa Johannes Berg         2026-08-03  7174  	if (IS_ERR(skb)) {
10cb8e617560fc Markus Theil          2021-02-06  7175  		rcu_read_unlock();
d5a014204a3bfa Johannes Berg         2026-08-03  7176  		return PTR_ERR(skb);
10cb8e617560fc Markus Theil          2021-02-06  7177  	}
d5a014204a3bfa Johannes Berg         2026-08-03  7178  
08663bb4823440 Zhao Li               2026-11-16 @7179  	if (link_id != IEEE80211_LINK_UNSPECIFIED &&
08663bb4823440 Zhao Li               2026-11-16  7180  	    link_id != u32_get_bits(info->control.flags,
a64a20fb270f24 Johannes Berg         2026-08-03  7181  				    IEEE80211_TX_CTRL_MLO_LINK)) {
a64a20fb270f24 Johannes Berg         2026-08-03  7182  		ieee80211_free_txskb(&local->hw, skb);
10cb8e617560fc Markus Theil          2021-02-06  7183  		rcu_read_unlock();
a64a20fb270f24 Johannes Berg         2026-08-03  7184  		return -EINVAL;
a64a20fb270f24 Johannes Berg         2026-08-03  7185  	}
10cb8e617560fc Markus Theil          2021-02-06  7186  
e7441c9274a6a5 Denis Kenzior         2018-06-19  7187  	local_bh_disable();
d5a014204a3bfa Johannes Berg         2026-08-03  7188  	dev_sw_netstats_tx_add(dev, 1, skb->len);
d5a014204a3bfa Johannes Berg         2026-08-03  7189  	ieee80211_tpt_led_trig_tx(local, skb->len);
d5a014204a3bfa Johannes Berg         2026-08-03  7190  	ieee80211_xmit(sdata, sta, skb);
e7441c9274a6a5 Denis Kenzior         2018-06-19  7191  	local_bh_enable();
d5a014204a3bfa Johannes Berg         2026-08-03  7192  	rcu_read_unlock();
911806491425d7 Denis Kenzior         2018-03-26  7193  
911806491425d7 Denis Kenzior         2018-03-26  7194  	return 0;
911806491425d7 Denis Kenzior         2018-03-26  7195  }
8828f81ad4a2f4 Rajkumar Manoharan    2019-04-11  7196  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
