Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212689;
	b=YwyeKTjJRn2JdocoC/5lraruFk5uJ5+OVuZvUyRbtQotm2EKccNVUVKHkpR7l74aWwgE
	 +OQLX4di3KUCuLiUn4B6E0IKLGq9MQGkLknBCmrLJYScHYiHx4BXI3E6CsQiZ/LOLUq0i
	 MHeaPzoar37z3KI5yg6fb4ljMF4hy+xJSzI78wsnw09c3+d/KP9mhKDeY/iEd+ppqQ+m3
	 6EZidhVPTs4j99Cwg5LiTd3DWAFsyasVSJBxcW2G82vNcX4WhbdinClf9UQ5OS9jOBegP
	 nzkeCniI/qgc8wSkfV8emKyD/PJRpO+4P+nVP3txOTM8yoQ0BZEI5n3fRQOo7qzwAuw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212689;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=1D8zdFAK/Afggl1HI0AwR9Ea1XDDKSR5LzqB/k+dthA=;
	b=JWFFy4pMQkJ8CVz2Ef2hxnJ+xlEblmNu13Nc9u+D/0bE7XiLHpZ+QbQ2O7OL6D+gbYbU
	 /tBFDHjtq6oi1BZgmUW9n4Zi2RcFYKxwLr9tj9CVHmYp+K+mkJLunLyVZ+Qxl2hdP8NJg
	 HAfEdztGW2io8PdhxanTyG1RUNvG4spQ/3MLM3lUi6qjlLMgLFlkxMmRxfRKXgCXAalMU
	 8y64jMES/Vp3ZQFLu1alxwdz8JZkg0L8z6K+SkxKfmXLTBmsPwDmNxxpYE4uWlB3JDyNh
	 m4oFPZD2+P0pcwYEU0NmN8q8Ys3W+dRBAnWLcU6fEOTE5O9GWpgEKrMP0Jmd0HRV0Fw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ndsIIty+;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2B50606A31A
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 11:58:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2B50606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ndsIIty+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796212689; x=1827748689;
  h=date:from:to:cc:subject:message-id;
  bh=1D8zdFAK/Afggl1HI0AwR9Ea1XDDKSR5LzqB/k+dthA=;
  b=ndsIIty+gkGxr/HsdrYFtndB6g6vvlRD7LFOOZbIv87wnR6tfmfIscdG
   M0iU2O+638pwXEo19FePeR0DU/JSJ2MElhbauovLx5xkUEh+0MyXGkXiE
   tY0OhSTknOrq4229i+m9mTtnDqPxmYq11Nrk7hwbjoj6eP5qGjpRIOrTL
   27HqT1MQ+YnBYpvgOSr/eFidIaj/IntGPB71LjbDeUwtnX1MQG4MCRu72
   A9krDvQpseWs/GdZTmhoMLy8gmPX2metcnawFkjYbnOTOpjjj/fADb3/K
   wxkQ+7PaX3N1lJnljPsMxClAt9F9DWY3fOHTYeN9sApDwoxlCnmnJ+yTP
   g==;
X-CSE-ConnectionGUID: wKgQtrVDS2O2xGLC7glrGw==
X-CSE-MsgGUID: BSP3ak2SSpah6fTe8wrOgQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5040349"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5040349"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 03:58:08 -0800
X-CSE-ConnectionGUID: IJ5+Z+OzR1Ko9opVvufw/g==
X-CSE-MsgGUID: eenWUI2cSk6HvNj5oBouBA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="15154449"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 02 Dec 2026 03:58:06 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYiyK-000000002xe-21Zx;
	Wed, 02 Dec 2026 11:58:04 +0000
Date: Wed, 02 Dec 2026 12:57:33 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 12237/13776]
 drivers/pinctrl/qcom/pinctrl-molokai.c:1701:9: sparse: warning: Initializer
 entry defined twice
Message-ID: <20261202124813.Ge3un8Hb-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/pinctrl/qcom/pinctrl-molokai.c:1701:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Venkat Yadlapati <venkat.yadlapati@yahoo.com>
CC: Bartosz Golaszewski <bartosz.golaszewski@oss.qualcomm.com>
CC: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   d138596e9f822033490b2e577ec2ea64f2aa246c
commit: 9a8c5283696715329c3397cfc7902b109fa2cc26 [12237/13776] pinctrl: qcom: Add Molokai TLMM driver
:::::: branch date: 20 hours ago
:::::: commit date: 2 days ago
config: arc-randconfig-r2306-20261130 (https://download.01.org/0day-ci/archive/20261202/20261202124813.Ge3un8Hb-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202124813.Ge3un8Hb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202124813.Ge3un8Hb-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/pinctrl/qcom/pinctrl-molokai.c:1701:9: sparse: warning: Initializer entry defined twice
   drivers/pinctrl/qcom/pinctrl-molokai.c:1702:9: sparse:   also defined here

vim +1701 drivers/pinctrl/qcom/pinctrl-molokai.c

9a8c5283696715 Venkat Yadlapati 2026-11-26  1699  
9a8c5283696715 Venkat Yadlapati 2026-11-26  1700  static const struct of_device_id molokai_tlmm_of_match[] = {
9a8c5283696715 Venkat Yadlapati 2026-11-26 @1701  	{ .compatible = "qcom,molokai-tlmm",},
9a8c5283696715 Venkat Yadlapati 2026-11-26  1702  	{},
9a8c5283696715 Venkat Yadlapati 2026-11-26  1703  };
9a8c5283696715 Venkat Yadlapati 2026-11-26  1704  MODULE_DEVICE_TABLE(of, molokai_tlmm_of_match);
9a8c5283696715 Venkat Yadlapati 2026-11-26  1705  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
