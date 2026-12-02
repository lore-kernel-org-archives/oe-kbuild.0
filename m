Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796191729;
	b=gB9t9pAOX+iTurqTBH6PbOgXnWPazbNY+CEbRNiSBc5GWIZaPTtAAsgcOF1htIxlR8pT
	 1322bZrzmgoswGlMYj2r0rSm/lhu4dqPG4+FV1fZCiEkl25x4HsAe2cLcp/IlK4c/n731
	 rJFojzx4NGgGvbdN2KmahYK98ErQE3Rze3Dtt2+vO0aaAn/1MpTUIWTl0Crdy+yNsqcca
	 NMRdM6cfBE4vozCtAm34PxoiYf/0boWCkUr4+A1+3/0UV+VsDPVsr8meCbdgxSLl39MaH
	 ZXSCGwcrLkdMHgD9EJRmxeSsHeo2LPVTHe5F3hms42XkTV4SXWwQQWSXwznVYer/olg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796191729;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=nPn+uBQKMX/OaxrQovUw2qLz179cNAP+/IBP9IH2FtE=;
	b=BKBEh+6c0YEvob4Yx2BFxO+e9LpILnv7ITfqHf7ky9fT4X6D90v2nQhVjrAg4lkDnBT6
	 1X0893DzTcFpSTbHqr3MNkSZQFxi4yLV9o0ZeSxNWVHJmBn+M2AH9outPDnnQNhl9WHfg
	 q/bgMnDsHK0CjEGx7uPDeaIE1JhhphlMgFs0q4dwgjbLVS1c/55VDPHZ2sV4rYtzxaevr
	 yoDBES2KK7QWn/Ta3iXD9qWlkWNDQCE6+1VzjA1AQp7O9j9Jtz10eHS5ZNXQ3oPIediN9
	 sPF5O1B4jYiR4gCYsYgmhZGb+7Bw1sk6uB3MRuJ0mf0OabWoo9HvNGVIZO1DZfrtVeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e5w1jQhZ;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BD77606A325
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 06:08:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BD77606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=e5w1jQhZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796191729; x=1827727729;
  h=date:from:to:cc:subject:message-id;
  bh=nPn+uBQKMX/OaxrQovUw2qLz179cNAP+/IBP9IH2FtE=;
  b=e5w1jQhZhmoeaVrn0Xidkwv6X2fO3iYbUXyPDHh4EzwLG3E1iqu0xZlv
   pjBv1aFKheGZ6zl5xaR7TX39ySrjjtavI0ZH/UvRoc/Ggh3Q6QaylsTHd
   pm2CCBZvvmFdZ7Qy0sm4ye0aYyxGLpgtqq2a+5WB5lkaw1xhDmGR8W/EP
   LDQDuaRRPEruqX482vyN/2/pWBphyd6qxlEv7pnUJc1ytOF8908iW8m1Y
   2Iawy3F+xHDov+6q4aNBdCqA4CGojT3QJW7tUMg5hGjaushc1uZXqkajF
   LAx1Vl7Q7ESGgYQQOpw9qBN7mvfS/xTEFdpsdXVYEkSTsV4nnNaLrmv96
   g==;
X-CSE-ConnectionGUID: NeQIpJ68SaaXxQmYxY0y7g==
X-CSE-MsgGUID: 5/N9pyEPR9eLx6xppewxgg==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5198949"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5198949"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 22:08:49 -0800
X-CSE-ConnectionGUID: 0f/+EP3EQA+t4GomHEzgvQ==
X-CSE-MsgGUID: pojSLAXbQCO6grKGsZIV+g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="15063162"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 01 Dec 2026 22:08:48 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYdWH-000000002pK-28zJ;
	Wed, 02 Dec 2026 06:08:45 +0000
Date: Wed, 02 Dec 2026 07:08:27 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 11716/13776]
 drivers/crypto/dwc-spacc/spacc_ahash.c:26:9: sparse: warning: Initializer
 entry defined twice
Message-ID: <20261202065836.FWNXvSDA-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check first_new_problem: drivers/crypto/dwc-spacc/spacc_ahash.c:26:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Pavitrakumar Managutte <pavitrakumarm@vayavyalabs.com>
CC: Herbert Xu <herbert@gondor.apana.org.au>

Hi Pavitrakumar,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   d138596e9f822033490b2e577ec2ea64f2aa246c
commit: d8ec34c9e3f3e0b711f8f91e7f21865395835690 [11716/13776] crypto: spacc - Add SPAcc Kconfig and Makefile
:::::: branch date: 14 hours ago
:::::: commit date: 2 days ago
config: arc-randconfig-r2306-20261201 (https://download.01.org/0day-ci/archive/20261202/20261202065836.FWNXvSDA-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202065836.FWNXvSDA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202065836.FWNXvSDA-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/crypto/dwc-spacc/spacc_ahash.c:26:9: sparse: warning: Initializer entry defined twice
   drivers/crypto/dwc-spacc/spacc_ahash.c:29:9: sparse:   also defined here
--
>> drivers/crypto/dwc-spacc/spacc_device.c:321:9: sparse: warning: Initializer entry defined twice
   drivers/crypto/dwc-spacc/spacc_device.c:322:9: sparse:   also defined here

vim +26 drivers/crypto/dwc-spacc/spacc_ahash.c

cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  23  
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  24  static struct mode_tab possible_hashes[] = {
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  25  	{ MODE_TAB_HASH("cmac(sm4)",	MAC_SM4_CMAC, 16, 16) },
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20 @26  	{ .keylen[0] = 32 | MODE_TAB_HASH_XCBC, MODE_TAB_HASH("xcbc(sm4)",
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  27  	MAC_SM4_XCBC, 16, 16) },
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  28  
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  29  	{ MODE_TAB_HASH("hmac(md5)",	HMAC_MD5, MD5_DIGEST_SIZE,
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  30  	MD5_HMAC_BLOCK_SIZE) },
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  31  	{ MODE_TAB_HASH("md5",		HASH_MD5, MD5_DIGEST_SIZE,
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  32  	MD5_HMAC_BLOCK_SIZE) },
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  33  
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  34  	{ MODE_TAB_HASH("hmac(sha1)",	HMAC_SHA1, SHA1_DIGEST_SIZE,
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  35  	SHA1_BLOCK_SIZE) },
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  36  	{ MODE_TAB_HASH("sha1",		HASH_SHA1, SHA1_DIGEST_SIZE,
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  37  	SHA1_BLOCK_SIZE) },
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  38  
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  39  	{ MODE_TAB_HASH("sha224",	HASH_SHA224, SHA224_DIGEST_SIZE,
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  40  	SHA224_BLOCK_SIZE) },
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  41  	{ MODE_TAB_HASH("sha256",	HASH_SHA256, SHA256_DIGEST_SIZE,
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  42  	SHA256_BLOCK_SIZE) },
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  43  	{ MODE_TAB_HASH("sha384",	HASH_SHA384, SHA384_DIGEST_SIZE,
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  44  	SHA384_BLOCK_SIZE) },
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  45  	{ MODE_TAB_HASH("sha512",	HASH_SHA512, SHA512_DIGEST_SIZE,
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  46  	SHA512_BLOCK_SIZE) },
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  47  
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  48  	{ MODE_TAB_HASH("hmac(sha512)",	HMAC_SHA512, SHA512_DIGEST_SIZE,
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  49  	SHA512_BLOCK_SIZE) },
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  50  	{ MODE_TAB_HASH("hmac(sha224)",	HMAC_SHA224, SHA224_DIGEST_SIZE,
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  51  	SHA224_BLOCK_SIZE) },
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  52  	{ MODE_TAB_HASH("hmac(sha256)",	HMAC_SHA256, SHA256_DIGEST_SIZE,
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  53  	SHA256_BLOCK_SIZE) },
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  54  	{ MODE_TAB_HASH("hmac(sha384)",	HMAC_SHA384, SHA384_DIGEST_SIZE,
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  55  	SHA384_BLOCK_SIZE) },
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  56  
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  57  	{ MODE_TAB_HASH("sha3-224",	HASH_SHA3_224, SHA3_224_DIGEST_SIZE,
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  58  	SHA3_224_BLOCK_SIZE) },
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  59  	{ MODE_TAB_HASH("sha3-256",	HASH_SHA3_256, SHA3_256_DIGEST_SIZE,
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  60  	SHA3_256_BLOCK_SIZE) },
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  61  	{ MODE_TAB_HASH("sha3-384",	HASH_SHA3_384, SHA3_384_DIGEST_SIZE,
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  62  	SHA3_384_BLOCK_SIZE) },
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  63  	{ MODE_TAB_HASH("sha3-512",	HASH_SHA3_512, SHA3_512_DIGEST_SIZE,
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  64  	SHA3_512_BLOCK_SIZE) },
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  65  };
cdf4b51dd892a6 Pavitrakumar Managutte 2026-11-20  66  

:::::: The code at line 26 was first introduced by commit
:::::: cdf4b51dd892a6cf98b64a0f00266a65d481a96f crypto: spacc - Add SPAcc ahash support

:::::: TO: Pavitrakumar Managutte <pavitrakumarm@vayavyalabs.com>
:::::: CC: Herbert Xu <herbert@gondor.apana.org.au>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
