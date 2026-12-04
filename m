Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796348018;
	b=2KQt1P94zZApYg95yd6Xak/oq+8utKQcl1CRP5ARof8iBJiNHoDx49ce/OfMnSZd3M3Y
	 OJEa8tk4RiIWOyfe7cICZ9udsICGjD47DaaOQdmZxKSzMVF0qLlkkWZST30AU0E3vHwZJ
	 x3ckLXAvTKddFehXV3Mr15ZdL2D9/O5trgi8RiE+37vw4iANceFLoXLJaR4QMY+DoWdkE
	 xmBfnAOL+nsBqlmyk8gi3NUgk1IU4j4pt8vuCP6us1Nt5ADmi6AjMS40xqZ7KYdLDjkzF
	 EQnSRsn6VnzZdNRC/B/SoJIG3HrJBiCHvlDcWcA9YrUjwc7c3cfwwo7F4QAojYBqR3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796348018;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=DSOXxHfP+J5CkKzZpgiIAP9V2vV9c+VnXkpSJm9uBsA=;
	b=5VRoZyC4UEkVwwYaobe57rjbGzmtpCQoiZcl9IwLKa7g3qv4Ny2M6RPAxhPsJSs/0cPN
	 kE+p8WujhwcArenhvg3agqsKGBkd9RwmkdI/sIQt66RdNtExrmjk12g1kESoG6G+sF4gH
	 ImzkDRl06shAudjGxLV2DzpNheQb6iP7UnwhWcLDZj6Tfixg/xA+AMHaZ2+Fks/Oi+qRg
	 eviYswfYUACxFdxzZlYuFvDbk2U6WvgcWDTkrT6m5gZo2Oh90NBNK/bwT8rVI9u9EVObE
	 LWakYFjgJLUu3wOPOwogujhGfuEGhXuCPNeiyR54Rt5oRSSMMV/eXa/pMDg/Iq110kQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L8YWGDSD;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66858606A32F
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 01:33:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66858606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=L8YWGDSD
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796348018; x=1827884018;
  h=date:from:to:cc:subject:message-id;
  bh=DSOXxHfP+J5CkKzZpgiIAP9V2vV9c+VnXkpSJm9uBsA=;
  b=L8YWGDSDk8d1mThyy8DTY6N/xCPDbQsqgEzPLR9Mfeoigq81RV7F+dei
   nLKEtPOXAvdfQNq3FcPXFVecB6tNtPfXALHM5ikpxt13SIeCpUfoVPuev
   pjt5KorywYhXmYiP9ZAO/sjO+IaIPcPXYYFLHh5EQH5wl9TWg/tpmMZaw
   9K4N7rRzKu4lqP3ye2hWQwOOM1eJv2dkfpxcSHdyUQ5yL8tvGU4XXqs2d
   vZUp5QLIi9BnzbPalCloX9zDVnchzadHfRRQ7txu3Ip6I3EnoKyJxADof
   yncy7hMUg0ZZ9j2nZLGOhue9lynEKV1Xvop9vs5qpzr3IZqq15zZwtouO
   g==;
X-CSE-ConnectionGUID: B7Pge5A/ShaZKTWkl7koGw==
X-CSE-MsgGUID: hakHz7b5SUevTIUNc3vlGw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5223396"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5223396"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 17:33:37 -0800
X-CSE-ConnectionGUID: WKDliVLsQAaJOIfKsvP33g==
X-CSE-MsgGUID: c1tRPVD6Tqa0PrdRHCNhIQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14455317"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 03 Dec 2026 17:33:36 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZIB3-0000000047O-1zpb;
	Fri, 04 Dec 2026 01:33:33 +0000
Date: Fri, 04 Dec 2026 02:32:39 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 3475/15362]
 drivers/firmware/arm/sdei.c:1052:9: sparse: sparse: Initializer entry defined
 twice
Message-ID: <20261204023131.jpKm8trf-lkp@intel.com>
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
:::::: Manual check reason: "sparse: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Sudeep Holla <sudeep.holla@kernel.org>
CC: Yeoreum Yun <yeoreum.yun@arm.com>
CC: Suzuki K Poulose <suzuki.poulose@arm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: 49c49ca0c4d02848a9576f72c4741c38c5ba09de [3475/15362] firmware: arm: Group interface drivers under arm/
:::::: branch date: 6 hours ago
:::::: commit date: 4 weeks ago
config: arm64-randconfig-r2306-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204023131.jpKm8trf-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204023131.jpKm8trf-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204023131.jpKm8trf-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/firmware/arm/sdei.c:1052:9: sparse: sparse: Initializer entry defined twice
   drivers/firmware/arm/sdei.c:1053:9: sparse:   also defined here
--
>> drivers/firmware/arm/psci/psci.c:804:9: sparse: sparse: Initializer entry defined twice
   drivers/firmware/arm/psci/psci.c:805:9: sparse:   also defined here
--
>> drivers/firmware/arm/scmi/transports/optee.c:532:9: sparse: sparse: Initializer entry defined twice
   drivers/firmware/arm/scmi/transports/optee.c:533:9: sparse:   also defined here
--
>> drivers/firmware/arm/scmi/transports/smc.c:310:9: sparse: sparse: Initializer entry defined twice
   drivers/firmware/arm/scmi/transports/smc.c:311:9: sparse:   also defined here

vim +1052 drivers/firmware/arm/sdei.c

ad6eb31ef903559 drivers/firmware/arm_sdei.c James Morse 2018-01-08  1050  
ad6eb31ef903559 drivers/firmware/arm_sdei.c James Morse 2018-01-08  1051  static const struct of_device_id sdei_of_match[] = {
ad6eb31ef903559 drivers/firmware/arm_sdei.c James Morse 2018-01-08 @1052  	{ .compatible = "arm,sdei-1.0" },
ad6eb31ef903559 drivers/firmware/arm_sdei.c James Morse 2018-01-08  1053  	{}
ad6eb31ef903559 drivers/firmware/arm_sdei.c James Morse 2018-01-08  1054  };
ad6eb31ef903559 drivers/firmware/arm_sdei.c James Morse 2018-01-08  1055  

:::::: The code at line 1052 was first introduced by commit
:::::: ad6eb31ef90355993eb55ff77e0e855ae7d91e4c firmware: arm_sdei: Add driver for Software Delegated Exceptions

:::::: TO: James Morse <james.morse@arm.com>
:::::: CC: Catalin Marinas <catalin.marinas@arm.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
