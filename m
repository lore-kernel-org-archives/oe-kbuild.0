Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796179960;
	b=OYP128HcqftMlbvcUxyxh1PLg+pya0YbtP6asrIZwnYDqyNVCQpaO8cYNDiIB53DTRU+
	 LnBF0DOVq7ge8WXprMaZtmzJmKveke2VBSbsTVDSwrw2o/fn6rPOeIWGWZ3GslBbop2DD
	 3hkiOewZhJCWJaQWaCunt8LWjIZnj+1UyETe1LTbfbMcpfyQpX9d+I5jBD8NERGTxbxNf
	 YOTAC+he3bF7YWCbtgzSkFgO5uAu9UR2NGd50/+Jxv7HUpjWJgngHd4YrMeqKVJrQxT0j
	 TYSf8XI4zaEVWVe7J8NEeZf5AJkFcVwlvDu6zNz7FJUHpI0DpXqkkTzzdD2buneTncw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796179960;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=V0Ja2l53doDxZUvFt991r+P//wWITLQax4IQftrK9Vg=;
	b=CbjjhL5PyuKeWk0wTaEfqJhyqTF80eEc+KPsWYC+pJbLFAX86fkmm/eMzofGQkn3FmjO
	 f1t8KFq3WB4Am/CFxOtPzveg61B/HiyrUCGUlgK2lHZ0h+Dw68k8ARzEzJToAiizrCXqh
	 OikXyspSiVw1InrATMgGE83NkZw9SQcj9Dz+TGKi4FDZUXN7n4PUxByTxpxN3/MrN/MR2
	 gyygvirzGLEaTl2axo/jncGRnkMtq2muHObUABt5gHwrEt/doSgmOUc6Te0nuCFXgMMjg
	 sgke7zGwH496gR6+QoOXAP9WwIMjDopWR5mMBGvXYsIqmAQMr4FfQi3uDdarO+W/RfA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VX81lFJ+;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4389D606A31A
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 02:52:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4389D606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VX81lFJ+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796179959; x=1827715959;
  h=date:from:to:cc:subject:message-id;
  bh=V0Ja2l53doDxZUvFt991r+P//wWITLQax4IQftrK9Vg=;
  b=VX81lFJ+l1dlwmhqXjhe232Rh135wQxEWzcfO9sNtu13kwTv6AWs0ZoM
   CoHVABqjM3udjN63Sj3w4eA+vTyFxzSHQnt1yDJjGkSRlPvwkyZooaJPn
   Q62dGyWg1lOzrSSaSAckO6CfyKnr3XJT18zKwNzv+0KFxE9ohd4oIF2V8
   zFzu/2bJmdOVL+OBNQ5Ldw+ciT+/EdVMDb68+xZsEhhzhZLpQxLo9yqQd
   TcSVzNL7yG3hdt9BhtUff+CsXnU7I0+r53k4cxTADFaOleJhA+io/ovPm
   Q2CGqde4L91NdtxPhhEIR8KhbPO/vmo/QFgCrZO6pe4tWETzGtgzQjvJt
   A==;
X-CSE-ConnectionGUID: fI4kZp6YQT+oK5MxmeSu/w==
X-CSE-MsgGUID: ASsuQXCSSi2Bb7M4ePmusA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4937999"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4937999"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 18:52:38 -0800
X-CSE-ConnectionGUID: 8x2vciE7SsiDHhQZRLhN5A==
X-CSE-MsgGUID: xLtwWG3ZSx6+FIp8GpqSsw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13901397"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 01 Dec 2026 18:52:38 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYaSS-000000002g6-0IVM;
	Wed, 02 Dec 2026 02:52:36 +0000
Date: Wed, 02 Dec 2026 03:52:10 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 7567/13776]
 drivers/ufs/host/ufs-starfive.c:264:9: sparse: warning: Initializer entry
 defined twice
Message-ID: <20261202035047.I8K6PQXA-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/ufs/host/ufs-starfive.c:264:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Minda Chen <minda.chen@starfivetech.com>
CC: "Martin K. Petersen (Oracle)" <mkp@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   d138596e9f822033490b2e577ec2ea64f2aa246c
commit: 715aa02a2de96435dbcffc5481c5bc191c547539 [7567/13776] scsi: ufs: starfive: Add UFS support for StarFive JHB100 SoC
:::::: branch date: 11 hours ago
:::::: commit date: 12 days ago
config: arc-randconfig-r2306-20261130 (https://download.01.org/0day-ci/archive/20261202/20261202035047.I8K6PQXA-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202035047.I8K6PQXA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202035047.I8K6PQXA-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/ufs/host/ufs-starfive.c:264:9: sparse: warning: Initializer entry defined twice
   drivers/ufs/host/ufs-starfive.c:265:9: sparse:   also defined here

vim +264 drivers/ufs/host/ufs-starfive.c

715aa02a2de964 Minda Chen 2026-11-12  262  
715aa02a2de964 Minda Chen 2026-11-12  263  static const struct of_device_id ufs_starfive_pltfm_match[] = {
715aa02a2de964 Minda Chen 2026-11-12 @264  	{ .compatible = "starfive,jhb100-ufs", },
715aa02a2de964 Minda Chen 2026-11-12  265  	{ /* sentinel */ }
715aa02a2de964 Minda Chen 2026-11-12  266  };
715aa02a2de964 Minda Chen 2026-11-12  267  MODULE_DEVICE_TABLE(of, ufs_starfive_pltfm_match);
715aa02a2de964 Minda Chen 2026-11-12  268  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
