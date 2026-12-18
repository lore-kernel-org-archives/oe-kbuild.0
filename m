Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797587577;
	b=fTRAeIwEQuCJtMLqbLB9qJHfRF5RH7GPa1DFNw9ZqmyqEmww1eE+f8V952C92oZn9CTZ
	 r1+ZB+ow8uPgGmaFyd4CmrM8o2W6pw5vLfJn41L2decfag10M3pjI81xqZk2xvh2aFG8H
	 U8HICUbTzRMRmGUqUnBV2pHdV89D0wED7SLiEFXKf3L4GM28Z2hT9hYxZIbsZgVSEhjVK
	 EPAooQPouTHDRv3hSzuBcN17x7F46I/p4fnAzrYqpQ2ZyKfMw+ss4Akt7QPFYgnoNo2hx
	 aBrt6AFVeczsqS0kDcXM4ZXkl5OGQpQGblWyARj0Uz/OMaDOZuaN/ACP0/NvnCO0LNg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797587577;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=k0R5Bpq42JD/W5HkcHjhEPXfnQQyAIdF7ROutQvLg0Y=;
	b=SPBTh4I2EbiwqsMAKGTa/wFed84uo4lcEssKM8QHP70uBg+uMuci2tzpCa3Hmwc3huR8
	 c36AnbfBoX+dCQOvjbgGonaiv4lvNkg3AZbUc9ku5habNmIzagbdp2cuuVmIhYq2HZdrj
	 BiG2yPX0zgB8/+4Ds1q8ASB0CpbXsYexKmGRtQLhP0YfHjaWGvtg3rImrMKcVqQTJCfyQ
	 9vQ0J+hU+6asWs3fr6S/DyJ/5vjYdtZTgdqwgXb5MD/ELHJXAuzwe2nM2GBkta7HxXswV
	 HsbzLfpWj5MjO4EBbpVtywfkFZr0Ic8xCEISewIaWEyhjxtiRKVTfZIiNCmeCCDoFvQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fz+N1De3;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECC9B606A32D
	for <oe-kbuild@lists.linux.dev>; Fri, 18 Dec 2026 09:52:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECC9B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fz+N1De3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797587577; x=1829123577;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=k0R5Bpq42JD/W5HkcHjhEPXfnQQyAIdF7ROutQvLg0Y=;
  b=fz+N1De3OqwohuCS8ufmJhfJIgfoa4656+vggxwFkHc2FWdFycOvGTqD
   ZmRAr0ccNWpWswrcJhSGwsW99MpuQTosMkL7yjHV0er6AckpKjFRNXGsP
   0wfdqpaDEqOtggnoTLsTsaIERiaivE7bwghWD7qkUB0rVGYluEsp+GoZl
   yubSgum/EPM/lQ9D4KyrXCYeDEyjjMqnsxOTSx4xKgqcPJv9HmChObLzK
   CmfBwM3hP1trKZgQBjqhyIKRiXJ4XmItimlFEfXD3DyIiTRak3BXAE1aP
   eH37Cvhz2V5yH9iqLB/u82Ppxxwb5yaxIBZoE3b0jY3U0mENeI7YMwPbV
   w==;
X-CSE-ConnectionGUID: /e2Iv5jmSJiYfQq7xuY0Lw==
X-CSE-MsgGUID: M57hPt2aRbGBI30Um/dj5g==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6680888"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6680888"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 01:52:57 -0800
X-CSE-ConnectionGUID: RCQoqCrSS5e2hOV1gIHOBA==
X-CSE-MsgGUID: r8EEBOgYTQ6QCLQdFlluQw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="19653638"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 18 Dec 2026 01:52:55 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeUdx-000000004Xh-2Igs;
	Fri, 18 Dec 2026 09:52:53 +0000
Date: Fri, 18 Dec 2026 10:52:24 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v2 2/3] md: add polled clone and suspend deferral
 infrastructure
Message-ID: <20261218104731.1fMMlSQg-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261217065839.3994629-3-changfengnan@bytedance.com>
References: <20261217065839.3994629-3-changfengnan@bytedance.com>
TO: Fengnan Chang <changfengnan@bytedance.com>
TO: Song Liu <song@kernel.org>
TO: Yu Kuai <yukuai@fygo.io>
TO: Jens Axboe <axboe@kernel.dk>
CC: Li Nan <magiclinan@didiglobal.com>
CC: Xiao Ni <xiao@kernel.org>
CC: Christoph Hellwig <hch@lst.de>
CC: linux-raid@vger.kernel.org
CC: linux-block@vger.kernel.org
CC: linux-kernel@vger.kernel.org

Hi Fengnan,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f]

url:    https://github.com/intel-lab-lkp/linux/commits/Fengnan-Chang/block-fall-back-to-IRQ-queue-when-poll-tag-allocation-would-sleep/20261217-065837
base:   b6a9fa34ce4187cb69d3c588a4bbffc31ce5db8f
patch link:    https://lore.kernel.org/r/20261217065839.3994629-3-changfengnan%40bytedance.com
patch subject: [PATCH v2 2/3] md: add polled clone and suspend deferral infrastructure
:::::: branch date: 24 hours ago
:::::: commit date: 24 hours ago
config: arm64-randconfig-r2308-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218104731.1fMMlSQg-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 11.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261218/20261218104731.1fMMlSQg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261218104731.1fMMlSQg-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   drivers/md/md.c: note: in included file (through arch/arm64/include/asm/atomic.h, include/linux/atomic.h, include/asm-generic/bitops/atomic.h, ...):
   arch/arm64/include/asm/cmpxchg.h:87:1: sparse: sparse: cast truncates bits from constant value (ffffffff becomes ff)
   arch/arm64/include/asm/cmpxchg.h:87:1: sparse: sparse: cast truncates bits from constant value (ffffffff becomes ffff)
   arch/arm64/include/asm/cmpxchg.h:87:1: sparse: sparse: cast truncates bits from constant value (ffffffff becomes ff)
   arch/arm64/include/asm/cmpxchg.h:87:1: sparse: sparse: cast truncates bits from constant value (ffffffff becomes ffff)
>> arch/arm64/include/asm/cmpxchg.h:170:1: sparse: sparse: cast truncates bits from constant value (fffffffd becomes fd)
>> arch/arm64/include/asm/cmpxchg.h:170:1: sparse: sparse: cast truncates bits from constant value (fffffffd becomes fffd)
>> arch/arm64/include/asm/cmpxchg.h:172:1: sparse: sparse: cast truncates bits from constant value (fffffffe becomes fe)
>> arch/arm64/include/asm/cmpxchg.h:172:1: sparse: sparse: cast truncates bits from constant value (fffffffe becomes fffe)

vim +170 arch/arm64/include/asm/cmpxchg.h

10b663aef1c247 Catalin Marinas 2012-03-05  168  
305d454aaa292b Will Deacon     2015-10-08  169  __CMPXCHG_GEN()
305d454aaa292b Will Deacon     2015-10-08 @170  __CMPXCHG_GEN(_acq)
305d454aaa292b Will Deacon     2015-10-08  171  __CMPXCHG_GEN(_rel)
305d454aaa292b Will Deacon     2015-10-08 @172  __CMPXCHG_GEN(_mb)
10b663aef1c247 Catalin Marinas 2012-03-05  173  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
