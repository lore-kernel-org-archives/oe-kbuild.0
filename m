Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796311631;
	b=ihfmz0AgRsvMpCLAIIhUI8kyGw0/mAk9ttiJTGHgc9rCe/iM+GKDT+32+nBk6K6OAx31
	 LfhQTyl4vIU/LboDWQcSZxithWF2z8PIvwVpHykU3JRebzNwD8HtY8MXGwkXbGqgfX+B7
	 vyJ/eClS28pXLGNzrsRXgq74TdyXf1Wobp/un9vlAQ8X9CsO4qxK0Kw1a2IH5HvHct281
	 i4aUp5b0sBToGfIXKAc2g4aUBE8AY/oYMUNdZLbgh0IdAQ2dCn/o/D7WSc3EOOL8qkfjX
	 qhLPJcMF4HKUdUx6uX7x+1VuSjx3iLdTFqWkg57h3aGVGsUtut/sIEaLt8UqtcCpXlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796311631;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=AafD7YvNECb5Swq611hivG+J3nfV9cdXqocR2MFcEsE=;
	b=IGUMWocERxe2hPDtRDJh13yv40lYY3PDf7qgcsxOF3dElZcXol61x50c14I64bu5LQA+
	 8mhXr7K+oIHEZOcxTzJsXy7H7/HeGfqh9irFf2f+KyNCDcd32VCd7mnOBIC+LFM0LjDTS
	 sFb3ZFMhZQ+lB6u/S6vctG/Ko2dYrIEasyVm4Mm/loRWgkjyYfE8kkJXru9g50A8POoHI
	 7BYxY2d+sSGo8j36spr+f+Omd/o4oJO7rU4kv5nd/ofJjYFgd8TCWZeFGTuFvFlJF+FL2
	 7wKGhuOg9i45/+yZ44tHN8K0OuPw4QVKBxwGpN0qDMh64e0gyBrPuH4tnLJOiDbVgwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c0b4ssww;
	arc=none smtp.remote-ip=192.198.163.14
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 38A28606A332
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 15:27:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 38A28606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=c0b4ssww
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796311630; x=1827847630;
  h=date:from:to:cc:subject:message-id;
  bh=AafD7YvNECb5Swq611hivG+J3nfV9cdXqocR2MFcEsE=;
  b=c0b4sswwrzZvmAMYbxD78ESDga7VRGbjctjHgA24anfmwQDBBCK4zphf
   u7Ffzi5Fo8w9iKaFD91lAWOuoI6DI+OD9v6FhN5m1NdYqB04Domh7emQL
   DRXwAAGjz+X65ydruhSNckUZsIDPOwjhNqlIO0gJeYn2RfFrn2U5+dLgj
   PitnUstpHnx+tUiiQ+si8Y0vg0YLIriYshIEBz/5gIyBJNSDU0pX0YUKx
   oAzTd9zvzn2saY/MR53VMv1wg9OOcbv/mp4GkFnheT2rVNnX7sfUCXUI/
   p/UUHoDRT4rK13RXjV37o3/v6sz2yzu+Uj5J77aXArNrKpYSmHMfvpMz4
   A==;
X-CSE-ConnectionGUID: nYzGFAq4TWGNa2r65anWGg==
X-CSE-MsgGUID: 8XeYDE1mQt+9CaeQkKAh+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5248103"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5248103"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa108.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 07:27:09 -0800
X-CSE-ConnectionGUID: R1zEw1ClR4SznwJyQSfq8g==
X-CSE-MsgGUID: GnmBBDRpTMqWhpzEE+eiiA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13694951"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 03 Dec 2026 07:27:08 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ8iA-000000003o2-22Tj;
	Thu, 03 Dec 2026 15:27:06 +0000
Date: Thu, 03 Dec 2026 16:26:12 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/soc/apple/apple-pmgr-misc.c:157:9: sparse: sparse:
 Initializer entry defined twice
Message-ID: <20261203162347.Ai9rFkYZ-lkp@intel.com>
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
TO: Hector Martin <marcan@marcan.st>
CC: Sven Peter <sven@kernel.org>
CC: Sasha Finkelstein <k@chaosmail.tech>
CC: Joshua Peisach <jpeisach@ubuntu.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: fef9350c314bf089a11a62858261e6576ada867b soc: apple: Add driver for Apple PMGR misc controls
date:   5 months ago
:::::: branch date: 14 hours ago
:::::: commit date: 5 months ago
config: sparc64-randconfig-r2309-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203162347.Ai9rFkYZ-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 13.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203162347.Ai9rFkYZ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: fef9350c314b ("soc: apple: Add driver for Apple PMGR misc controls")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203162347.Ai9rFkYZ-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/soc/apple/apple-pmgr-misc.c:157:9: sparse: sparse: Initializer entry defined twice
   drivers/soc/apple/apple-pmgr-misc.c:158:9: sparse:   also defined here

vim +157 drivers/soc/apple/apple-pmgr-misc.c

fef9350c314bf08 Hector Martin 2026-07-05  154  
fef9350c314bf08 Hector Martin 2026-07-05  155  static const struct of_device_id apple_pmgr_misc_of_match[] = {
fef9350c314bf08 Hector Martin 2026-07-05  156  	{ .compatible = "apple,t6000-pmgr-misc", .data = &apple_pmgr_misc_hw_t600x },
fef9350c314bf08 Hector Martin 2026-07-05 @157  	{ .compatible = "apple,t6020-pmgr-misc", .data = &apple_pmgr_misc_hw_t602x },
fef9350c314bf08 Hector Martin 2026-07-05  158  	{}
fef9350c314bf08 Hector Martin 2026-07-05  159  };
fef9350c314bf08 Hector Martin 2026-07-05  160  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
