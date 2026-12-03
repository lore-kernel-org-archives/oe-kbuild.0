Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796321779;
	b=2c6AInh/2g3mNxE9YV3eAfCDsBU9/hTTuE3D6n7sp3R++lHegjTyHB3JxcnGY51UBVSr
	 Fcwd2VcERE/Qf0VjzGCr8s/d69z6wOX4cr/0SF+P3LQwngMNsB9KNDtnaWSbzDgGdvN7/
	 sT2WLOwrFUMSLcMz3xeuNih/JhkM3FTurs5JwYT7HP7Yg80DANnv9lt1gK0YzE4i3o55P
	 y/mR/9UxEwy9g3HrFA3RIOzrkqguvzWb+SXuPUAldu624jhqO/AD4nD+RT+QCMbKlPQm1
	 qM4PsR3Fi8wB67gLGMzH33bconj3oMdTSolj90SXud4KARDBUaDTdAVh8w60qreJ55A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796321779;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=4fMMjwAzmENCFQiLLDsvyMr3mIAhEoY9dMbpbL6qEdM=;
	b=JDh+VvzMAJpOXz1QQCUuCtR06PM/daqLtbL95LvKKZg8JgRfRbCgIXx6hSsglErkm2zC
	 fDrKPVdcAxx4kAN0vNrZ2dFPS1eRRn1z1dI9Jy8ElbqRPq4dOGBTczQFhFs6QqqQN32bn
	 ZhV6D3aiqNTTntcL0DLeGKfGIASLmbUch1k11KUuDkTf1Qf0s6vx23Rrt/jAjgzIwo7o+
	 KU0Cq9X18UFd3cmtDDQ1lTfLEPHilx9mY7owTZ3w5oOmat0Q//Bw731xqIk5l9lsC59VJ
	 Nnl0uOB/Z+zH2Et7/EaQiTsXPTjHpE89zgSZvLpVATkm4mqPkI4zHMEcnU+nZ22mq5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CoCJ2Kdl;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D49E0606A681
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 18:16:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D49E0606A681
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CoCJ2Kdl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796321779; x=1827857779;
  h=date:from:to:cc:subject:message-id;
  bh=4fMMjwAzmENCFQiLLDsvyMr3mIAhEoY9dMbpbL6qEdM=;
  b=CoCJ2KdlY7ogqewG/wvK+qynwCfCwhMhyIYhr/hRRHVavTLVCVUSPik5
   QdYjKt9FsyhDEVYkj/lwXY9eHcGqWy015kEi4wTDk/ErWrqD7c//sAosJ
   ECFUjkTF62Rd+YYnjBHkJ4K8MYzTzxKPpO+NnO3L3lF3e/+pkqvGfq/la
   tHLwxYkBV06kcIphctW4X8BBvz6YKWVdj5Njg5+yqQd51oUMMq5/h0jHe
   H1cCnCptal9gJSi+/SwSbNia0tqbMpH1svxtm0RFfQQijuN5mlI8nkotD
   Hv1tAxCSengwsxwXTpdQix6x97ini6zVg7WJ4SQvD6PgnikVRm3TW198T
   Q==;
X-CSE-ConnectionGUID: aDkPWGSUTzyWXKt2rcO/MQ==
X-CSE-MsgGUID: gKa8iIVcR1mDj7qJaid8sQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5204338"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5204338"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 10:16:16 -0800
X-CSE-ConnectionGUID: WXASVnh3Q5ahx3mRB/DhhQ==
X-CSE-MsgGUID: syiomn8ZRuWqyclua9IHHQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14066570"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 03 Dec 2026 10:16:15 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZBLp-000000003s4-0LpL;
	Thu, 03 Dec 2026 18:16:13 +0000
Date: Thu, 03 Dec 2026 19:15:53 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/net/dsa/motorcomm/chip.c:4963:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203190700.d7i2TuiL-lkp@intel.com>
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
TO: David Yang <mmyangfl@gmail.com>
CC: Jakub Kicinski <kuba@kernel.org>
CC: Andrew Lunn <andrew@lunn.ch>

Hi David,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 9c472a0d7c3893e568e1b61728d443a9d10bb3a8 net: dsa: motorcomm: Move to subdirectory
date:   3 months ago
:::::: branch date: 17 hours ago
:::::: commit date: 3 months ago
config: sparc-randconfig-r2310-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203190700.d7i2TuiL-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 16.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203190700.d7i2TuiL-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 9c472a0d7c38 ("net: dsa: motorcomm: Move to subdirectory")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203190700.d7i2TuiL-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/net/dsa/motorcomm/chip.c:4963:9: sparse: sparse: Initializer entry defined twice
   drivers/net/dsa/motorcomm/chip.c:4964:9: sparse:   also defined here

vim +4963 drivers/net/dsa/motorcomm/chip.c

186623f4aa724c drivers/net/dsa/yt921x.c David Yang 2025-10-17  4961  
186623f4aa724c drivers/net/dsa/yt921x.c David Yang 2025-10-17  4962  static const struct of_device_id yt921x_of_match[] = {
186623f4aa724c drivers/net/dsa/yt921x.c David Yang 2025-10-17 @4963  	{ .compatible = "motorcomm,yt9215" },
186623f4aa724c drivers/net/dsa/yt921x.c David Yang 2025-10-17  4964  	{}
186623f4aa724c drivers/net/dsa/yt921x.c David Yang 2025-10-17  4965  };
186623f4aa724c drivers/net/dsa/yt921x.c David Yang 2025-10-17  4966  MODULE_DEVICE_TABLE(of, yt921x_of_match);
186623f4aa724c drivers/net/dsa/yt921x.c David Yang 2025-10-17  4967  

:::::: The code at line 4963 was first introduced by commit
:::::: 186623f4aa724c46cbb4dbd5235cf6942215f5b5 net: dsa: yt921x: Add support for Motorcomm YT921x

:::::: TO: David Yang <mmyangfl@gmail.com>
:::::: CC: Jakub Kicinski <kuba@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
