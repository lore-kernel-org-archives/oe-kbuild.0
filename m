Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796219471;
	b=LZngnAEhBHXLWg8B1FNLhp3FdDI65Xad87VXdL6Mf7IOEa7EQX8JZa16vQHcgE0oWU3G
	 PX7uewa8bS5caWCXmBwcQ+zp+A2yPY0elnKy9S27C/FE63KSLe9K6ce5oSG67PuiTFl98
	 nd0g90heqsNxI+dGo+FM5lGOOgm+C7ZcYtuawnZsPCF8U5djty+oTEtNlZeEN5xWxAea1
	 9+MWUADBGYFext9xNadx7gpshg/eYqrRvRoW6qI5yt+TsOj4otUHYcW/C2fDIX2QlS3eq
	 hHlz9qgNQhfIxvy8UPDcVjgMSGYrn45/YxCxpamN/YVkgnM4js5z2gyOce6MR/nl7SA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796219471;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=bDHjg7qkcvY0eQvJw6VyD9cOaSOadWJdFjkPcJFNFzU=;
	b=s1wzRQthUTTYVctARiW1D2YoRWpvoIIWyuo/o+Hg5yvY2vTLxV5r+BMsEdv69SL3xQuA
	 aIbzLwULm/RSvRIa17rP1DL05TNjdgkHOQwJtX0t8juZoU66Ejim6QC+7pIkrBoTa7fOb
	 ++Ar2OZTqgLbryM3B0qvDDTHt+FtvT6rf9mqGYgAi2TLNmoE/zIutoyZOn2ISPsSVT7Yr
	 l/S2Wanw1uvS6knBbhR92yNGm/Q397EHcNm7R8nJnt3mhwD9syyqMlowyG9DAy7onDVe/
	 4pwuIKai2+LGCIwIfC0pWbL0BFBCzxu0EyYZlG3uMJ0Ir+0fUWoPEX66xnCAMWMpmng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HQGRSaV6;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F1ED606A32C
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 13:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F1ED606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HQGRSaV6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796219471; x=1827755471;
  h=date:from:to:cc:subject:message-id;
  bh=bDHjg7qkcvY0eQvJw6VyD9cOaSOadWJdFjkPcJFNFzU=;
  b=HQGRSaV6xCMSFh6DwMVOhQI555gxuVRfEBTvgP7PuhuQdKHfkqdyfdIn
   k3TfMf+xbQYEqXRiu6SUybFAYx1iKurDwwW+EJmpzlQT02YU45JNsSmfc
   QT+a2c1Qp28+8ve7XYj/O/iRFneZcXJd2xnhlW0cwtyS8toJIrYiPh76M
   2Ti+vNfbOj4W/VG6gxnrBcenRsVM3gbrNaMLmn4lXmALdriPcKXzTLwqn
   SyEGMh7bjg27a6kfY8aE8wEWXNqvIq2aYFLrq5ADNm4caMuhf208HGDc5
   EAS+R1oHdADPG5dMNcTGdW79/N03/iJC9Qckib4NEqj2brVsM63VC9jsA
   g==;
X-CSE-ConnectionGUID: AUgM2v4lTnGtHaMkg2Xdsg==
X-CSE-MsgGUID: EoRfKz3lSXapbKKbQ97WHA==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5055524"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5055524"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 05:51:11 -0800
X-CSE-ConnectionGUID: tbl4MY0HQpiS3SZe7lm8OA==
X-CSE-MsgGUID: MuLQEtSeQ8KCeGcbSY/HrA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13900103"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 02 Dec 2026 05:51:09 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYkjj-0000000030o-1XsX;
	Wed, 02 Dec 2026 13:51:07 +0000
Date: Wed, 02 Dec 2026 14:50:20 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [bcain:hexagon 38/102] drivers/clk/clk-qcs6490-cdsp.c:157:9:
 sparse: warning: Initializer entry defined twice
Message-ID: <20261202144412.004MQ8JA-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/clk/clk-qcs6490-cdsp.c:157:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Brian Cain <brian.cain@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/bcain/linux.git hexagon
head:   82b1d711952768ad0734c46b4ade218fa43ad0bd
commit: c5a061052d96add49502fc643d5cc1737cfaba24 [38/102] clk: add the core clock of the QCS6490 CDSP
:::::: branch date: 12 hours ago
:::::: commit date: 14 hours ago
config: arm-randconfig-r2301-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202144412.004MQ8JA-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 31d2179357f4fa69013af12b6480307c9ce750d4)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202144412.004MQ8JA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202144412.004MQ8JA-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/clk/clk-qcs6490-cdsp.c:157:9: sparse: warning: Initializer entry defined twice
   drivers/clk/clk-qcs6490-cdsp.c:158:9: sparse:   also defined here

vim +157 drivers/clk/clk-qcs6490-cdsp.c

c5a061052d96ad Brian Cain 2026-09-25  155  
c5a061052d96ad Brian Cain 2026-09-25  156  static const struct of_device_id q6cc_of_match[] = {
c5a061052d96ad Brian Cain 2026-09-25 @157  	{ .compatible = "qcom,qcs6490-cdsp-q6cc" },
c5a061052d96ad Brian Cain 2026-09-25  158  	{}
c5a061052d96ad Brian Cain 2026-09-25  159  };
c5a061052d96ad Brian Cain 2026-09-25  160  MODULE_DEVICE_TABLE(of, q6cc_of_match);
c5a061052d96ad Brian Cain 2026-09-25  161  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
