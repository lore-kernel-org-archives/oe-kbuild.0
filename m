Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796188006;
	b=26Mn8ULYpYxq3l+XYe5rv5tBiCCDNbeR5mYKC6WXgAFnVWpCHmgVuIbVYInSCUl7js6i
	 COmqnMZWOPJlm8D2f6wrfNAMSSG3Qza1nTUipIIjhxWY3FNaFb0jr0QwRkooWcMLLJiHK
	 tliBtkSdtz50nPiV6sG7WfLBN9CIPCqW4aGm/Cd0N5QV7RFZ1oRYOexXKoRY56NDxGCiX
	 Ic/nKs5VaqUyW6gqEmJhZaquYXkCpqcL8s/MGkEaa+8IO7qqmySjJNF4sz/g8VUsaeYPR
	 cgWPGaz+PQ5VVKvwxTED8snjwZsGJ0/njVOqhTFbUvXWm7DEC6HvPC+pmULkX0GZkUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796188006;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=E1Qm99TXV7YxhrHtOdSFSw7cYDeXt36dHSGHSOGYTWU=;
	b=BGIQ1JXglinqOtHnDHbfESk0YmuWH3xf4GlHTmKIX+CZ09AJfQCaD47D3z39zOY9uVJb
	 isK8puGQzlRyJ3W9wDcZmmDCN+WMN7JXyavI29j4ObekzdMh87MOgGWjBPj40rFBRbRST
	 a6eAPSdM4MSNHjXgHORLqm9NsVvk8D5V005+C0/5LG7RoeKT8aBglZv2XiOarodftFhLi
	 lm99xMd007hE2vWsvg+Os4KO/plo0dk2UM5vDmWVqk4ITDx8lNrMhC4c9zP7Ed7HasQOh
	 NVbJKqZVVVrwg0952sYgPuHiVhsYCPopJi4HkA6h3/mz91JF0vOuIGpCeTmUc8ZllRQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U4HrLMZi;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79E96606A31A
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 05:06:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79E96606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U4HrLMZi
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796188007; x=1827724007;
  h=date:from:to:cc:subject:message-id;
  bh=E1Qm99TXV7YxhrHtOdSFSw7cYDeXt36dHSGHSOGYTWU=;
  b=U4HrLMZiwUE5XY2yvtiHQehCM6nY5cqrOQ2V1l2IRfYGuZcDTJmsKXmv
   ZSOq7oHqOXO0hxhmnFgpihjImvWaTO2OfVk+ydDaYJpJlyyc1Jz4TabYe
   cw5i7K1Qz7kl5eErcClzwGH4UjQHSkLG5yVOIzYwt0+Yjo3GnPUZ+PQlk
   B0W2A3VIdDWZQ7HSW4N40KdYxPDCeYczxwtuwRPswDVnraPSSwvdAdlZs
   b7QFTTLLvJJTEaDCl8nJTsFDzMUDafv9U3a1ysgtmB/Dc1VO58G2V2rDd
   S8XI07j80SFFbUF1mWB/2obQo0Zp8ljpVyiiqQHn83DU6T5HWxJktv310
   Q==;
X-CSE-ConnectionGUID: abdrNgzPQkW5Vpk9FXG+hg==
X-CSE-MsgGUID: RV5Oc7BOThaJeHaHQRTYwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5086298"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5086298"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 21:06:46 -0800
X-CSE-ConnectionGUID: gATinE48TI+kdzK+ynW66A==
X-CSE-MsgGUID: mLOyyv1pQrap57G16mRt3g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="13748377"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 01 Dec 2026 21:06:45 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYcYF-000000002m2-0BdO;
	Wed, 02 Dec 2026 05:06:43 +0000
Date: Wed, 02 Dec 2026 06:06:05 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 3479/13776]
 drivers/firmware/arm/sdei.c:1052:9: sparse: warning: Initializer entry
 defined twice
Message-ID: <20261202055606.kQJXi9B6-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/firmware/arm/sdei.c:1052:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Sudeep Holla <sudeep.holla@kernel.org>
CC: Yeoreum Yun <yeoreum.yun@arm.com>
CC: Suzuki K Poulose <suzuki.poulose@arm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   d138596e9f822033490b2e577ec2ea64f2aa246c
commit: 49c49ca0c4d02848a9576f72c4741c38c5ba09de [3479/13776] firmware: arm: Group interface drivers under arm/
:::::: branch date: 13 hours ago
:::::: commit date: 3 weeks ago
config: arm64-randconfig-r2311-20261201 (https://download.01.org/0day-ci/archive/20261202/20261202055606.kQJXi9B6-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202055606.kQJXi9B6-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202055606.kQJXi9B6-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/firmware/arm/sdei.c:1052:9: sparse: warning: Initializer entry defined twice
   drivers/firmware/arm/sdei.c:1053:9: sparse:   also defined here

vim +1052 drivers/firmware/arm/sdei.c

ad6eb31ef90355 drivers/firmware/arm_sdei.c James Morse 2018-01-08  1050  
ad6eb31ef90355 drivers/firmware/arm_sdei.c James Morse 2018-01-08  1051  static const struct of_device_id sdei_of_match[] = {
ad6eb31ef90355 drivers/firmware/arm_sdei.c James Morse 2018-01-08 @1052  	{ .compatible = "arm,sdei-1.0" },
ad6eb31ef90355 drivers/firmware/arm_sdei.c James Morse 2018-01-08  1053  	{}
ad6eb31ef90355 drivers/firmware/arm_sdei.c James Morse 2018-01-08  1054  };
ad6eb31ef90355 drivers/firmware/arm_sdei.c James Morse 2018-01-08  1055  

:::::: The code at line 1052 was first introduced by commit
:::::: ad6eb31ef90355993eb55ff77e0e855ae7d91e4c firmware: arm_sdei: Add driver for Software Delegated Exceptions

:::::: TO: James Morse <james.morse@arm.com>
:::::: CC: Catalin Marinas <catalin.marinas@arm.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
