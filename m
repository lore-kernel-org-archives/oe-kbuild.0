Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796159701;
	b=x3Nj71wlF9r88bNfrsI3HH6ahDYCtBOiTpzJRx1003HHARCbQMOfdgnv3dlJwNiupcYv
	 JSMyJxmFzHMkh4bdMDSpMWRszKok+uLAE0MYBh92Q6JM4T2nkxdLbYvSJSgEdaKLoWbM0
	 KozqDZ6nvnNPAKd4HqA5Mi4sdcYrgklmpnIiY6H2pIJ7H8LLqB1M2q7MoClJDzsNEHQ68
	 5iSgfZYxTAEDp27fXt8OFlTRhvVpshD5+sDDP++d9IId0mMR979XAe36vFM0/d0fpL7bM
	 EK1FYLgLCpA/bp2YzaLGlKoc7KBjHgmCM+T5vRYrjwVnh+6/JKU/Es5NQlw2PVOQqQw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796159701;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=EYrRiNReoV2Q77jf1doanP7+Y+PvQET6qpNyiwGl0L0=;
	b=XIj3I2CHaaNUMF8YQAgojuHTTA0fZ2IkkWUwV4VX0UUaVUZKbic1/eZHZfjFiWxu7fub
	 xr6sk94VH9CBweoH2nRRjuW7dXpLGHJTf9wMFof8pAtrMYe8ygYiVUckaS1LJlKV3eYLY
	 QBBrp1/jbFXoEnlrDL4LldbFOMTQ7X9avr+K+hjILGzglk8dy6h4JZSHBe3IQmMWTKIR2
	 iiqZWe2j/8oxoEpO6wZBKU0H1gjchMUfQIsqnstCfoYbd2K7Je8Zcqv68t5SUl7/LLlnd
	 31UyBu05RfSO87E8j/R92JLQtb6L1h1XWRVe9wU0CQLBJMMsxTFsDhEcew9MTnxMCfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YqW6s6UR;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D682C606A32C
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 21:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D682C606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YqW6s6UR
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796159701; x=1827695701;
  h=date:from:to:cc:subject:message-id;
  bh=EYrRiNReoV2Q77jf1doanP7+Y+PvQET6qpNyiwGl0L0=;
  b=YqW6s6URIK85fgKi+AqQ+GXaLcLZdTzkXOJ5R84iBrB4FXwxYZ+p6DH6
   oHpYPNWhmFuh9qbdIzHPpLEpq6p3FDtVBGlRCzgEvEZrY3Ib0z/5MwN+P
   DavWVdb7JRIIC2X+VCMF+pCO9lAN7CfWSLxp3KIIVYEQuAKD1iFPZ6uZT
   bwffPs72q4owIRRcGbUGnL1U7AU1lRtZv3BLma0pwUmeYl4oBZYqIT4Ek
   g6B3vB1K0/Uk/9V+sPSP56GSJaLAOHxxSHYVHfVGaA/MfIrKIl05PKp8R
   XPe9JfVhAdQ1uRdsiL1K1arxDrU3ZWa9dYTdu3cJsPHgUpb/TZsI8MOmb
   g==;
X-CSE-ConnectionGUID: 4/0WxjeATHyNvh+61YFmOw==
X-CSE-MsgGUID: eTAvKfzzSeqHO0vE4uhKlQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4974689"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4974689"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 13:15:00 -0800
X-CSE-ConnectionGUID: 6i2jDaHIQhOt9r0ldPasPQ==
X-CSE-MsgGUID: CgvlvdvxQOG7LsdrJ7IC5w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4783828"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 01 Dec 2026 13:14:58 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYVBf-000000002Po-1pMg;
	Tue, 01 Dec 2026 21:14:55 +0000
Date: Tue, 01 Dec 2026 22:13:57 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/thermal/qcom/qcom-spmi-mbg-tm.c:241:9: sparse:
 warning: Initializer entry defined twice
Message-ID: <20261201220834.Pzo39Q09-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/thermal/qcom/qcom-spmi-mbg-tm.c:241:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Daniel Lezcano <daniel.lezcano@oss.qualcomm.com>
CC: Dmitry Baryshkov <lumag@kernel.org>

Hi Daniel,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   693c2e04e3f1d4c59af236e1211b7b8cb165a790
commit: c5f7c0d35c552cbaf1f0630a9731a04f7fe03948 thermal/drivers/qcom/spm mbg tm: Fix missing bitfield header
date:   4 months ago
:::::: branch date: 4 hours ago
:::::: commit date: 4 months ago
config: arc-randconfig-r2306-20261130 (https://download.01.org/0day-ci/archive/20261201/20261201220834.Pzo39Q09-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201220834.Pzo39Q09-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: c5f7c0d35c55 ("thermal/drivers/qcom/spm mbg tm: Fix missing bitfield header")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201220834.Pzo39Q09-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/thermal/qcom/qcom-spmi-mbg-tm.c:241:9: sparse: warning: Initializer entry defined twice
   drivers/thermal/qcom/qcom-spmi-mbg-tm.c:242:9: sparse:   also defined here

vim +241 drivers/thermal/qcom/qcom-spmi-mbg-tm.c

c3dce117333c0e Satya Priya Kakitapalli 2026-07-22  239  
c3dce117333c0e Satya Priya Kakitapalli 2026-07-22  240  static const struct of_device_id mbg_tm_match_table[] = {
c3dce117333c0e Satya Priya Kakitapalli 2026-07-22 @241  	{ .compatible = "qcom,pm8775-mbg-tm" },
c3dce117333c0e Satya Priya Kakitapalli 2026-07-22  242  	{ }
c3dce117333c0e Satya Priya Kakitapalli 2026-07-22  243  };
c3dce117333c0e Satya Priya Kakitapalli 2026-07-22  244  MODULE_DEVICE_TABLE(of, mbg_tm_match_table);
c3dce117333c0e Satya Priya Kakitapalli 2026-07-22  245  

:::::: The code at line 241 was first introduced by commit
:::::: c3dce117333c0e2fbdb35228d4960442d2b1ef54 thermal/drivers/qcom: Add support for Qualcomm MBG thermal monitoring

:::::: TO: Satya Priya Kakitapalli <quic_skakitap@quicinc.com>
:::::: CC: Daniel Lezcano <daniel.lezcano@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
