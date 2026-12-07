Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796626898;
	b=Z1r1uAT5bH2lFIcxA6g5a1wzU9utw3SLr8Ea9bxhKW6bMVSQo7qKB630cw2sBvU6rFWo
	 Es7Fw88BiPNtPv5DYG+ntEqNyfETth9xnkJgnoul0wDVr6RVea5fnN+3KvOhEf4rMV0ld
	 bWFp1Anw4YHa3tT8JhADTdjuHdlxFPTalh/cU6xXKhaL+1e+Sz5357LK0Y9hhUH+bbWK2
	 q/nsDypT7RFrFaFXxv1Tot1Hi5jWlKio6vBEKDKTZfcFaWFldISjazE4IrFACp+uCkuXt
	 FNybEQ2++sJ1dvTO5xibVoGFsQvrei3Rwq7BWbYjFiq+Wy2qEnyn+phNTVi3dqZKang==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796626898;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=JnK3OZYfqDyW1Zl6zEf+UacfoRuwc0mhPmA9SHYztLc=;
	b=vWzEU3KfrElcG52DUTLsAdWBKEsMNu91r50+xmtdz+FqJCbeu0InBS/H4J9Q+qbI7Ngd
	 6i+ApzFirzVrmAK+/q7JBHD0+h/od91DIuU9RlpoKrpmGrl+W13VDSWY3LYThIVFhcP65
	 ZZNJIuBSueqgRxP3hJlv62yyirwxOo5e5Ho2/vdn3eOaN+Y2WqitkshLBfSgFjgwtwZjZ
	 nrHt0TIvbwZmNQuDaOdR9CYnhGWwqMbiotJgDfNY6GWNN/owlnSxUuev53Z+XNbxSHwuF
	 S3Y6HuxznKFfcIRbTqOO/uN6Z5OAVlkWIeQ6Th1dRCzPhrpA7HS6lcH0lXMSJfsFj6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XBk5F3wU;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 171F2606A324
	for <oe-kbuild@lists.linux.dev>; Mon,  7 Dec 2026 07:01:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 171F2606A324
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XBk5F3wU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796626898; x=1828162898;
  h=date:from:to:cc:subject:message-id;
  bh=JnK3OZYfqDyW1Zl6zEf+UacfoRuwc0mhPmA9SHYztLc=;
  b=XBk5F3wUU2efXxMyV0ZXn3AtX6ICyqDecR+vX8BazbSFGDscpgFhwq+r
   N0UURemHWZe4+VYX2G9DQqf1iGqMFIDl4szEHrmh7tHuGmX0btJeOtskd
   mLc/h4O4/1hbJJbWAiD/1o5Q0sX5Cae8G+NKYJK6n2aL5iLDOZSnh733q
   9yL/Fos9uQyaAHsxlzHqw/s1I7SrKbJuveiovrPreYzsYyIF1Frc+HjwT
   dA1CyqvKEdLv064MkUDv7jjHQcqnSevgniaNtvrdSpxcS7Qbwb30b13rk
   p1bVqOZiRhaJzkxlaSZS+Y5dvxVGHWKxiNeLWuXjYXOQiCxAlj7ogeI6y
   w==;
X-CSE-ConnectionGUID: VCO/bdR3QxqlIB1jqQ85LQ==
X-CSE-MsgGUID: A1aMlPL1QximJq5e7WTRBg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5570837"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5570837"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 23:01:37 -0800
X-CSE-ConnectionGUID: qluCLVmoRWWVQzGmRoIjyw==
X-CSE-MsgGUID: 5xeG3j4gRqisCYyc9/9syw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="14889908"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa002.fm.intel.com with ESMTP; 06 Dec 2026 23:01:36 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaSj8-000000005PP-0cuY;
	Mon, 07 Dec 2026 07:01:34 +0000
Date: Mon, 07 Dec 2026 08:00:53 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/rpmsg/qcom_glink_smem.c:115:48: sparse: sparse:
 incorrect type in argument 2 (different address spaces)
Message-ID: <20261207075508.YlWxsH66-lkp@intel.com>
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
:::::: Manual check reason: "only suspicious fbc files changed"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Nathan Chancellor <nathan@kernel.org>

Hi Nathan,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   292ac9b693fa0ccb541abb54c60a8507507ce364
commit: 2b358510d5cc56164f83110ca1499c95a5a352cd kbuild: AutoFDO: Update split machine function argument for upstream rename
date:   8 weeks ago
:::::: branch date: 8 hours ago
:::::: commit date: 8 weeks ago
config: um-randconfig-r2301-20261207 (https://download.01.org/0day-ci/archive/20261207/20261207075508.YlWxsH66-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 41615e87e7aabd6a85e3cb2f1bbfaced36e0f9fb)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207075508.YlWxsH66-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 2b358510d5cc ("kbuild: AutoFDO: Update split machine function argument for upstream rename")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261207075508.YlWxsH66-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/rpmsg/qcom_glink_smem.c:115:48: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got void * @@
   drivers/rpmsg/qcom_glink_smem.c:115:48: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/rpmsg/qcom_glink_smem.c:115:48: sparse:     got void *
>> drivers/rpmsg/qcom_glink_smem.c:118:47: sparse: sparse: incorrect type in argument 2 (different address spaces) @@     expected void const volatile [noderef] __iomem *addr @@     got void *fifo @@
   drivers/rpmsg/qcom_glink_smem.c:118:47: sparse:     expected void const volatile [noderef] __iomem *addr
   drivers/rpmsg/qcom_glink_smem.c:118:47: sparse:     got void *fifo
   drivers/rpmsg/qcom_glink_smem.c:240:16: sparse: sparse: Initializer entry defined twice
   drivers/rpmsg/qcom_glink_smem.c:240:16: sparse:   also defined here

vim +115 drivers/rpmsg/qcom_glink_smem.c

caf989c350e8e0 Bjorn Andersson        2017-08-24   93  
a8f500c68673d3 Bjorn Andersson        2023-02-14   94  static void glink_smem_rx_peek(struct qcom_glink_pipe *np,
b88eee975a26b1 Bjorn Andersson        2017-08-24   95  			       void *data, unsigned int offset, size_t count)
caf989c350e8e0 Bjorn Andersson        2017-08-24   96  {
caf989c350e8e0 Bjorn Andersson        2017-08-24   97  	struct glink_smem_pipe *pipe = to_smem_pipe(np);
caf989c350e8e0 Bjorn Andersson        2017-08-24   98  	size_t len;
caf989c350e8e0 Bjorn Andersson        2017-08-24   99  	u32 tail;
caf989c350e8e0 Bjorn Andersson        2017-08-24  100  
caf989c350e8e0 Bjorn Andersson        2017-08-24  101  	tail = le32_to_cpu(*pipe->tail);
b88eee975a26b1 Bjorn Andersson        2017-08-24  102  	tail += offset;
b88eee975a26b1 Bjorn Andersson        2017-08-24  103  	if (tail >= pipe->native.length)
b88eee975a26b1 Bjorn Andersson        2017-08-24  104  		tail -= pipe->native.length;
caf989c350e8e0 Bjorn Andersson        2017-08-24  105  
786439ad58763e Chunkai Deng           2026-06-18  106  	/*
786439ad58763e Chunkai Deng           2026-06-18  107  	 * Order the availability (head) read in glink_smem_rx_avail()
786439ad58763e Chunkai Deng           2026-06-18  108  	 * against the FIFO payload read below, so APPS never consumes
786439ad58763e Chunkai Deng           2026-06-18  109  	 * stale data the remote has not yet published.
786439ad58763e Chunkai Deng           2026-06-18  110  	 */
786439ad58763e Chunkai Deng           2026-06-18  111  	rmb();
786439ad58763e Chunkai Deng           2026-06-18  112  
caf989c350e8e0 Bjorn Andersson        2017-08-24  113  	len = min_t(size_t, count, pipe->native.length - tail);
928002a5e9dab2 Arun Kumar Neelakantam 2018-10-03  114  	if (len)
928002a5e9dab2 Arun Kumar Neelakantam 2018-10-03 @115  		memcpy_fromio(data, pipe->fifo + tail, len);
caf989c350e8e0 Bjorn Andersson        2017-08-24  116  
928002a5e9dab2 Arun Kumar Neelakantam 2018-10-03  117  	if (len != count)
928002a5e9dab2 Arun Kumar Neelakantam 2018-10-03 @118  		memcpy_fromio(data + len, pipe->fifo, (count - len));
caf989c350e8e0 Bjorn Andersson        2017-08-24  119  }
caf989c350e8e0 Bjorn Andersson        2017-08-24  120  

:::::: The code at line 115 was first introduced by commit
:::::: 928002a5e9dab2ddc1a0fe3e00739e89be30dc6b rpmsg: glink: smem: Support rx peak for size less than 4 bytes

:::::: TO: Arun Kumar Neelakantam <aneela@codeaurora.org>
:::::: CC: Bjorn Andersson <bjorn.andersson@linaro.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
