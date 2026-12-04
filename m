Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796349819;
	b=bE4d9imUPNXo2GEmXerHT9Df2/8mIpZJKup2i33W0Y6J7kQrFtcDngsCjW8uB+TCkKfj
	 th5v8N+4/TrDWtW3AMuJaqZryEz1KFtb4QEyXPSYoYuL4vj1teG+vhyVbx6p3R+bylEU9
	 i13zfRnUiJG9uN/D5ysw+GoppLjySFfkcyqEapC8sf56syFpqBFNt4Exdmw9yvtdon6ew
	 6w7T9q0evpoAxnrXopceeYqoNtF3KjIBODhVC0FnNxBNN+9nuTVcTjlMaaU+RrHoTBjeV
	 mnNtmHQxoxSEtNG1saqUcyLcWSfULYsLXYU9/NUu1RKnViSxkmtG0F9xGGrvOi6F3Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796349819;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=rSYoBB/+k8TsaWMU4qTEvP+0mleYYnRvdZmyTv4gY0M=;
	b=wL5UxnIQ5zps/AZ+POsVhhXJNkLcvFYt1HO0h4HsTMu6sVQA1ieWw6AxsBIYPC1RXjXb
	 HJA9FUAP9lt961AT2KgVH9ml+WnsfCqNqhRNEXbpXc3Ku9Mh9NpaeDKIosA2dlqj8M88e
	 uQn7jy77mJ9+nrDg2okgWOlCa/Y3jCffMipxLqnbIgt36hSDdRcP5/WQ08SEl4dcsneXO
	 w6WlKfNg9flj38EJr2tJwYjMZxxDy/1N5zRRWOB43SLEri4/WHo6xI2odwOlVpsMae3Gg
	 mJgnXfzgIAmohOlZKkBGCONsZFxQrjkGZ5fCg8mC1DP89r9ooW5n6+tOfahapB2J46w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QtomEanB;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8802606A322
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 02:03:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8802606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QtomEanB
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796349818; x=1827885818;
  h=date:from:to:cc:subject:message-id;
  bh=rSYoBB/+k8TsaWMU4qTEvP+0mleYYnRvdZmyTv4gY0M=;
  b=QtomEanBoe+mftrUY0L4pcO5p3TAr3qK5+2EeMfaWiHlYM7lIvibvqvd
   3Fr9k9Y6aXvg9XmgeuI+xmzMiDSdD2AxipTowyOf2gxS54mt72T3/8nvd
   gCzfxGQgCTvUbElcQS/hwbvvoeZeVKueOsr0JeuvfX0DT3LT0VD3Fwsvk
   51EYn+FGjcUAU1zIdg2UaXhduEpG+DKFP/XmOgBiP0s7qCmpN4cV50DRX
   W6QShH2yZ/UbD+Z/PBYkY99odTac3UNY+Aw9lcKeXPBwIBx9NVc/J/k+9
   A2DE98Mag4W4MgR1jjgSz9j5PKuDzuwXFjdf8NVyAIh4tSZ7l8ZEuFyJO
   A==;
X-CSE-ConnectionGUID: APEBxC2MSNCqOMmoxY1gNg==
X-CSE-MsgGUID: 5v4/npG4SKqhwu1AJnKw0Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5322661"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5322661"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 18:03:37 -0800
X-CSE-ConnectionGUID: U+JVdK9dR8Cqur9xrsobIA==
X-CSE-MsgGUID: v06JMdz6TdShCBgx5090dg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13793613"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 03 Dec 2026 18:03:37 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZIe6-0000000047s-0ya5;
	Fri, 04 Dec 2026 02:03:34 +0000
Date: Fri, 04 Dec 2026 03:03:32 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 1150/15362]
 drivers/iio/adc/ti-ads1262.c:904:9: sparse: sparse: Initializer entry defined
 twice
Message-ID: <20261204030203.GfKY7Yz7-lkp@intel.com>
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
TO: Kurt Borja <kuurtb@gmail.com>
CC: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   0b5bb03d26a268f2606e3f574b277a1105136328
commit: 4d570c1dd56d1b667ac68ebac85be43fde607b23 [1150/15362] iio: adc: add the ti-ads1262 driver
:::::: branch date: 7 hours ago
:::::: commit date: 5 weeks ago
config: s390-randconfig-r2307-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204030203.GfKY7Yz7-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 3fe59a78409f353df4e03a79095b0cd4f155135b)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204030203.GfKY7Yz7-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204030203.GfKY7Yz7-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/iio/adc/ti-ads1262.c:904:9: sparse: sparse: Initializer entry defined twice
   drivers/iio/adc/ti-ads1262.c:905:9: sparse:   also defined here

vim +904 drivers/iio/adc/ti-ads1262.c

4d570c1dd56d1b Kurt Borja 2026-10-10  902  
4d570c1dd56d1b Kurt Borja 2026-10-10  903  static const struct of_device_id ads1262_of_match[] = {
4d570c1dd56d1b Kurt Borja 2026-10-10 @904  	{ .compatible = "ti,ads1262", .data = &ads1262_chip_info },
4d570c1dd56d1b Kurt Borja 2026-10-10  905  	{ }
4d570c1dd56d1b Kurt Borja 2026-10-10  906  };
4d570c1dd56d1b Kurt Borja 2026-10-10  907  MODULE_DEVICE_TABLE(of, ads1262_of_match);
4d570c1dd56d1b Kurt Borja 2026-10-10  908  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
