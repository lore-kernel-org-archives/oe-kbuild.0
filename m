Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798789060;
	b=y9zbwX+eDOd3qPcdHrhT6/Xqp/yMgPssuGeUHBZmMeuyh0OzW4+M25g3kmQtWpHgp1dY
	 OuI791TogRLh9AQryzNOCYwi6CARrNiIh0g/rJKAOg7OkTf//d+Uuslg0Obct/QhlFNsP
	 rOqMeBSjNNFxeFnawHKwRgLcrdC2URoDU6pOeU9aQBe8Oa0qtPrf3s5WadaPqqXTIVBgr
	 mC83OojgevBjpiZsN8LyEqtlHJ0++PzdxF247naCxA3t/vXkgC0ssI3Fd4qSmchJ7slHA
	 RVgyMVzut/XXW4fZohdo97iaPdEnYudjCqMNnis1hRVRbB4CB04hx+uhEk0nBRW1N1Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798789060;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=XFI1n6fWTHlNF7nq6UVlmAIJ9liezTuZ9esVSWEtmGU=;
	b=CFjjuIHviZH4c9IjNNsaN55dCnJnI0m/oeVIzNpCp+QmB4zQ5fRWCxnuWUo0IrMXUlQQ
	 Am2r1wvOla6+U3xv6N6Yb3t+FGRfVfryv+vdsrWDyHCGEcRlDrn19Qmg8fKb2vOnm0HT7
	 phqiNnI64OS0bJEKgcVI6DJQnMo+X0F+JMdeY5Ng15cUJthGykBRmBtAmxFB4dCESLO9B
	 o1yiylhX+iyBR1YBNryNLXxNe32sdRZEmWTEGxlAOTFhf5M7SrRHrpf/q0DwADYiarFmN
	 PNmFcpkkqcNZCBGd31TPmH/683qwkXZEnCCG0eus7FCMuGqqoP4wNS6qIoIP8a50Rxw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IisWOPPs;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1D7A8606A31F
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 07:37:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1D7A8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IisWOPPs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798789059; x=1830325059;
  h=date:from:to:cc:subject:message-id;
  bh=XFI1n6fWTHlNF7nq6UVlmAIJ9liezTuZ9esVSWEtmGU=;
  b=IisWOPPsHRllIHbYbHVEbdG+KeuIpCbDxt9p72oWiIo7tf1xz8InMAi2
   iVMU9rR70tzEXf9U2G0XMMkHen/HFcOP2jhSeiC+jPiSHIcQzrhxGlzNF
   1sdPQ2GGPhO7QYGV2inuGeuLqcc1SOTn04p+TjlZxNs97PvTqCo5PIcnj
   OcQULWsq4HpvElmi/nqnMft0EFfjI024Z4ItlQXXhcf/wVSu7xDlPit+H
   kUyo8BgqtGBUiBlwqIK1ji3uBvIVBdkIujUF8cBUHAyjc8DvQFA8WSHGP
   UNiIEQxCCoaYswth9TpwggJabSNP2k1/PPKf8SfU8dLwg7KoLZTTvXaey
   A==;
X-CSE-ConnectionGUID: jeEr9FQET1ypDN63wivDoA==
X-CSE-MsgGUID: LfR/A8baTvuVPEV/g1noLA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7569178"
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="7569178"
Received: from fmviesa005.fm.intel.com ([10.60.135.145])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 31 Dec 2026 23:37:38 -0800
X-CSE-ConnectionGUID: V9wC1CwWSA+YnIGnsARLgg==
X-CSE-MsgGUID: AKPc1Hu+SSi8nkllGRMacg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,139,1794902400"; 
   d="scan'208";a="21081994"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by fmviesa005.fm.intel.com with ESMTP; 31 Dec 2026 23:37:37 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjXCg-000000000qi-2uY0;
	Fri, 01 Jan 2027 07:37:34 +0000
Date: Fri, 01 Jan 2027 08:37:30 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [frank-w-bpi-r2-4.14:pr/239]
 drivers/interconnect/qcom/bcm-voter.c:102:77: sparse: sparse: restricted
 __le16 degrades to integer
Message-ID: <20270101083556.7NYfJd03-lkp@intel.com>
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
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Frank Wunderlich <frank-w@public-files.de>

tree:   https://github.com/frank-w/BPI-R2-4.14 pr/239
head:   c2d16d462690310ee8fe226b4470ece74b5eb8ea
commit: c96fc14322cee45cdf751cb4ae62c9eab25bc643 interconnect: qcom: add COMPILE_TEST
date:   5 months ago
:::::: branch date: 16 hours ago
:::::: commit date: 5 months ago
config: arm-randconfig-r2305-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101083556.7NYfJd03-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-508-g28d5bf99
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101083556.7NYfJd03-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: c96fc14322ce ("interconnect: qcom: add COMPILE_TEST")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20270101083556.7NYfJd03-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/interconnect/qcom/bcm-voter.c:102:77: sparse: sparse: restricted __le16 degrades to integer
   drivers/interconnect/qcom/bcm-voter.c:106:78: sparse: sparse: restricted __le16 degrades to integer
>> drivers/interconnect/qcom/bcm-voter.c:112:66: sparse: sparse: incorrect type in argument 2 (different base types) @@     expected unsigned int [usertype] base @@     got restricted __le32 [usertype] unit @@
   drivers/interconnect/qcom/bcm-voter.c:112:66: sparse:     expected unsigned int [usertype] base
   drivers/interconnect/qcom/bcm-voter.c:112:66: sparse:     got restricted __le32 [usertype] unit
   drivers/interconnect/qcom/bcm-voter.c:115:66: sparse: sparse: incorrect type in argument 2 (different base types) @@     expected unsigned int [usertype] base @@     got restricted __le32 [usertype] unit @@
   drivers/interconnect/qcom/bcm-voter.c:115:66: sparse:     expected unsigned int [usertype] base
   drivers/interconnect/qcom/bcm-voter.c:115:66: sparse:     got restricted __le32 [usertype] unit
--
>> drivers/interconnect/qcom/icc-rpmh.c:176:28: sparse: sparse: incorrect type in assignment (different base types) @@     expected restricted __le32 [usertype] unit @@     got unsigned int [usertype] @@
   drivers/interconnect/qcom/icc-rpmh.c:176:28: sparse:     expected restricted __le32 [usertype] unit
   drivers/interconnect/qcom/icc-rpmh.c:176:28: sparse:     got unsigned int [usertype]
>> drivers/interconnect/qcom/icc-rpmh.c:177:29: sparse: sparse: incorrect type in assignment (different base types) @@     expected restricted __le16 [usertype] width @@     got unsigned short [usertype] @@
   drivers/interconnect/qcom/icc-rpmh.c:177:29: sparse:     expected restricted __le16 [usertype] width
   drivers/interconnect/qcom/icc-rpmh.c:177:29: sparse:     got unsigned short [usertype]

vim +102 drivers/interconnect/qcom/bcm-voter.c

a1f4170dec440f Konrad Dybcio 2023-08-12   90  
976daac4a1c581 David Dai     2020-02-28   91  static void bcm_aggregate(struct qcom_icc_bcm *bcm)
976daac4a1c581 David Dai     2020-02-28   92  {
91e045b93db79a Mike Tipton   2020-09-03   93  	struct qcom_icc_node *node;
976daac4a1c581 David Dai     2020-02-28   94  	size_t i, bucket;
976daac4a1c581 David Dai     2020-02-28   95  	u64 agg_avg[QCOM_ICC_NUM_BUCKETS] = {0};
976daac4a1c581 David Dai     2020-02-28   96  	u64 agg_peak[QCOM_ICC_NUM_BUCKETS] = {0};
976daac4a1c581 David Dai     2020-02-28   97  	u64 temp;
976daac4a1c581 David Dai     2020-02-28   98  
976daac4a1c581 David Dai     2020-02-28   99  	for (bucket = 0; bucket < QCOM_ICC_NUM_BUCKETS; bucket++) {
976daac4a1c581 David Dai     2020-02-28  100  		for (i = 0; i < bcm->num_nodes; i++) {
91e045b93db79a Mike Tipton   2020-09-03  101  			node = bcm->nodes[i];
91e045b93db79a Mike Tipton   2020-09-03 @102  			temp = bcm_div(node->sum_avg[bucket] * bcm->aux_data.width,
91e045b93db79a Mike Tipton   2020-09-03  103  				       node->buswidth * node->channels);
976daac4a1c581 David Dai     2020-02-28  104  			agg_avg[bucket] = max(agg_avg[bucket], temp);
976daac4a1c581 David Dai     2020-02-28  105  
91e045b93db79a Mike Tipton   2020-09-03  106  			temp = bcm_div(node->max_peak[bucket] * bcm->aux_data.width,
91e045b93db79a Mike Tipton   2020-09-03  107  				       node->buswidth);
976daac4a1c581 David Dai     2020-02-28  108  			agg_peak[bucket] = max(agg_peak[bucket], temp);
976daac4a1c581 David Dai     2020-02-28  109  		}
976daac4a1c581 David Dai     2020-02-28  110  
cb30e0292db258 Mike Tipton   2020-09-03  111  		temp = agg_avg[bucket] * bcm->vote_scale;
91e045b93db79a Mike Tipton   2020-09-03 @112  		bcm->vote_x[bucket] = bcm_div(temp, bcm->aux_data.unit);
976daac4a1c581 David Dai     2020-02-28  113  
cb30e0292db258 Mike Tipton   2020-09-03  114  		temp = agg_peak[bucket] * bcm->vote_scale;
91e045b93db79a Mike Tipton   2020-09-03  115  		bcm->vote_y[bucket] = bcm_div(temp, bcm->aux_data.unit);
976daac4a1c581 David Dai     2020-02-28  116  	}
976daac4a1c581 David Dai     2020-02-28  117  
976daac4a1c581 David Dai     2020-02-28  118  	if (bcm->keepalive && bcm->vote_x[QCOM_ICC_BUCKET_AMC] == 0 &&
976daac4a1c581 David Dai     2020-02-28  119  	    bcm->vote_y[QCOM_ICC_BUCKET_AMC] == 0) {
976daac4a1c581 David Dai     2020-02-28  120  		bcm->vote_x[QCOM_ICC_BUCKET_AMC] = 1;
976daac4a1c581 David Dai     2020-02-28  121  		bcm->vote_x[QCOM_ICC_BUCKET_WAKE] = 1;
976daac4a1c581 David Dai     2020-02-28  122  		bcm->vote_y[QCOM_ICC_BUCKET_AMC] = 1;
976daac4a1c581 David Dai     2020-02-28  123  		bcm->vote_y[QCOM_ICC_BUCKET_WAKE] = 1;
976daac4a1c581 David Dai     2020-02-28  124  	}
976daac4a1c581 David Dai     2020-02-28  125  }
976daac4a1c581 David Dai     2020-02-28  126  

:::::: The code at line 102 was first introduced by commit
:::::: 91e045b93db79a2ef66e045ad0d1f8f9d348e1f4 interconnect: qcom: Fix small BW votes being truncated to zero

:::::: TO: Mike Tipton <mdtipton@codeaurora.org>
:::::: CC: Georgi Djakov <georgi.djakov@linaro.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
