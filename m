Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796177492;
	b=g4jd7QyWVhesOyprMS+xwzLhXP2YpwTCmH7tp1uqj0Xs5eN+aUdlGG3EOPIyF3MV0y2U
	 VXxhSC7y+j8g32bJGGsncm9S8Le/hzgnb0GQMdpMcrE9dmLnb54I+dvy8n+kgpMk013/1
	 prmYZc8hNeNpC7BAxbooXG6czmzSv0nT91/zSl4Dn4omkspvlU/wCLugc9lIfZk1hhkd6
	 843aVyy4QtmXKLcCnoNp1pIQtxkE8v35kjHCLHruxXkdSxqMvwiDt9aqvNHJj9sZZUEWU
	 ydwCJNUzpSFZ8fg0UGcmzND7VHeglWLi44tl9ZIGRF4Anj9uf1RNwg366LXma8tKkPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796177492;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ozxzrgZZwpNQzfy7ux5v82Btez7eUBO58mPVpEh1N80=;
	b=E1lWx6TGgIJsOIInw0oZHY0JgIT6w/TVDyKRjrj+hpgnat3Z7pQszRARprvTLWhFPcdg
	 SF/0gISRG5U0Yky4n2ydQv3NR7hmzgEB1hLBCr3MqUjvykb//8nar69VbOi5/MtRc13ya
	 Ag9Oj+4jmET8kbgL+2qAhVTJKSOMavVfjHEKqNGuKhQl3X8F5/tk343aJ4kRnZj+boV0w
	 6vnJ9QTAK4NEj8yhEc95QJa8zkwZo0GwacYKzq3KrD7JP46MEWp6iTwZpwOu9pxOsfOmK
	 5x4jOEJCPF6uGRENHQljbopuSlyrqCd2em2069Py1Hwo0qbjpO2OuVimu+fk7gieHPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T2+bih8h;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BAFCF606A31A
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 02:11:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BAFCF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=T2+bih8h
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796177492; x=1827713492;
  h=date:from:to:cc:subject:message-id;
  bh=ozxzrgZZwpNQzfy7ux5v82Btez7eUBO58mPVpEh1N80=;
  b=T2+bih8hmF/R4NZVcROvqSJBY3EZLHCMJ5B/JbfMcWjT7f2ForrdbwuB
   D060BeDHeb2t1+aZgdxhOjdqkdl80RGkHZqJCAoyrG2g8Obk28vpStpSb
   ZEnWWhLqdsYXnstsvwrrb9Mdq1zWc8Nt1xqPhbjhRIcpV6wMe12lPo3qj
   Essr0HvcBmFFDJ905XqGm3mIpfZeU9q6d9ncrUXkqft6LJ8tUQYWq9rD2
   Cx6+7efd9sHDP3RVB17AUxcWojpdnN+NIAHsmiZG4JjN4z37nhdTLIVKe
   ba0Rcc/EHJMR15M/0khj7e7ULXiDkgko6Ue8upxqeR5Q39LPTq4+wD0Ip
   g==;
X-CSE-ConnectionGUID: XaF0eY5DSe+D8M+FlVoUuw==
X-CSE-MsgGUID: qkRqBJeJTquAcUCmfOZDfg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5079960"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5079960"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 18:11:32 -0800
X-CSE-ConnectionGUID: +fjPF8OMTkmoBeUaAiNpuA==
X-CSE-MsgGUID: ixX+RjRlRqa4BOECMKWUBQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="13687802"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 01 Dec 2026 18:11:31 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYZoe-000000002dq-2KjZ;
	Wed, 02 Dec 2026 02:11:28 +0000
Date: Wed, 02 Dec 2026 03:10:53 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/phy/apple/atc.c:2278:9: sparse: warning: Initializer
 entry defined twice
Message-ID: <20261202030716.JadGrqH6-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/phy/apple/atc.c:2278:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Sven Peter <sven@kernel.org>
CC: Vinod Koul <vkoul@kernel.org>
CC: Janne Grunau <j@jannau.net>
CC: Hector Martin <marcan@marcan.st>
CC: Philipp Zabel <p.zabel@pengutronix.de>
CC: Neal Gompa <neal@gompa.dev>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   693c2e04e3f1d4c59af236e1211b7b8cb165a790
commit: 8e98ca1e74db2ae051c9b545d42b879efa5a2f6c phy: apple: Add Apple Type-C PHY
date:   11 months ago
:::::: branch date: 9 hours ago
:::::: commit date: 11 months ago
config: arm64-randconfig-r2311-20261201 (https://download.01.org/0day-ci/archive/20261202/20261202030716.JadGrqH6-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202030716.JadGrqH6-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 8e98ca1e74db ("phy: apple: Add Apple Type-C PHY")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202030716.JadGrqH6-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/phy/apple/atc.c:2026:32: sparse: warning: symbol 'atcphy_dwc3_reset_ops' was not declared. Should it be static?
>> drivers/phy/apple/atc.c:2278:9: sparse: warning: Initializer entry defined twice
   drivers/phy/apple/atc.c:2279:9: sparse:   also defined here

vim +2278 drivers/phy/apple/atc.c

8e98ca1e74db2a Sven Peter 2025-12-14  2276  
8e98ca1e74db2a Sven Peter 2025-12-14  2277  static const struct of_device_id atcphy_match[] = {
8e98ca1e74db2a Sven Peter 2025-12-14 @2278  	{ .compatible = "apple,t8103-atcphy" },
8e98ca1e74db2a Sven Peter 2025-12-14  2279  	{},
8e98ca1e74db2a Sven Peter 2025-12-14  2280  };
8e98ca1e74db2a Sven Peter 2025-12-14  2281  MODULE_DEVICE_TABLE(of, atcphy_match);
8e98ca1e74db2a Sven Peter 2025-12-14  2282  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
