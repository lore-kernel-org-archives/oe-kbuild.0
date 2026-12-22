Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797924700;
	b=wQplqwo+Zm+U5DIX55tPM1XQDSuAWAkHSh3g4Zdvz/WBcyNkMTRdDjaZxlAZVAl1WZVJ
	 DdPN/jwUpX5BRyMkxwvq7vmoPqNB4wMH11U2q0v/YtPWYXIOt021zbSYaMccAY6xSF640
	 PGAiCVt7R4wRQdniFwA906f1UKAk6TXS7D1OvDnHG91TfMIbfmsoHLa7fjNOl9+/sce5O
	 jTFzUYzyIi0R8+icnUTZYCZF08iOwYBiEM9lycfrvDaJxEqsFwq830YVf2PzLGhB+Qk49
	 bKCkpN2P2oxUGub5tICZlgSg3465dJJ+zXT5aavwH3JTciw/QGPQuuiQYCEPdpEJEpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797924700;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=OpisrW7BUrzzgMl4kGqh7KkP5Bc5QZim+b0Sp4JPo1o=;
	b=cr7EVYIC3v+Wkn9cqT79IWAW5mQxO+InBYBL4V2fNmi8yOdZeKqhczHSTV/jc3cbEPfX
	 ZRc5b3osA+yIhuF+ugwB2f8QH+1aSd7F60Qxj67J/zdeE1Ce63/MUyH/4rWX+z9vCZJMC
	 4QUu9LPiAJRuWoBUQeqxyg4s8zUdFtHNzjff1POmXplPgYOwMV0JBEAotIHnM7REaUX6Q
	 Q7RMC4QtP85aewX+VzDSKKyTfT0mrDHHa4b7k57cqd5H4+BpR2llubkw+B6sTnAIasJl4
	 WOP1NVMUZvYfVFG1TUEFjtHMyh6dajsYcOON4LhESWabfD3w33WsxnNqUyf0KmZsRLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mvipRR8Q;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C012B606A31A
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 07:31:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C012B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mvipRR8Q
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797924700; x=1829460700;
  h=date:from:to:cc:subject:message-id;
  bh=OpisrW7BUrzzgMl4kGqh7KkP5Bc5QZim+b0Sp4JPo1o=;
  b=mvipRR8Qy/DML3mR++i3PTBOUhzagwTRAe0bZYnLyYj585rS5SE0AbeD
   aIhfL4WGNCAQ0Ii4xdS/TbUoJEhZp+stW3P4e1MFuOAy3thN1CiYO1beq
   oAsGfqtyEDujpOzH1vF6fSYkTD2px7tsWcwRxC0YIxZ65yXDA2ShzzCIZ
   kxzEhzuD5uhds2mPzlnoLfnwSOhM4fvZ06jitltAEyAzaCsKUoh5Cfae/
   A9eKVRMJIFqnTxrVXRbUaqRcYMVdUiQtiZAsGFBNg9EIEWuddFUMqtpbG
   LYeCqUwKDh8dkIyAqXn98ZVt+qPExhuAZtNjzLh95+re5QRAtg/u2flZC
   Q==;
X-CSE-ConnectionGUID: pWmo+6LmSkutamXZ7zfolQ==
X-CSE-MsgGUID: rzMeJ2nLT4a09k/kutIpWg==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="6910482"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="6910482"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 23:31:39 -0800
X-CSE-ConnectionGUID: P4QcXJNUSsOwFU4WqmqRnQ==
X-CSE-MsgGUID: Wm53CdavQLeGvfr8Phfd/Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="18908461"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 21 Dec 2026 23:31:38 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfuLQ-000000000hr-0Bwc;
	Tue, 22 Dec 2026 07:31:36 +0000
Date: Tue, 22 Dec 2026 08:30:41 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 7995/23625] arc-linux-ld:
 zstd_decompress_block.c:undefined reference to `__st_r13_to_r19'
Message-ID: <20261222082513.yIiZznNH-lkp@intel.com>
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
:::::: Manual check reason: "only suspicious fbc files changed"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Vineet Gupta <vgupta@kernel.org>
CC: linux-snps-arc@lists.infradead.org
CC: Arnd Bergmann <arnd@arndb.de>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   742bc5bf1c12d4ca86de3d45fc3347781332dd54
commit: 2af7e26affe0d25e8461fefd340284a002c36e07 [7995/23625] ARC: stop linking libgcc
:::::: branch date: 14 hours ago
:::::: commit date: 4 weeks ago
config: arc-randconfig-2007-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222082513.yIiZznNH-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 12.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222082513.yIiZznNH-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261222082513.yIiZznNH-lkp@intel.com/

All errors (new ones prefixed by >>):

   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_safecopyDstBeforeSrc':
   zstd_decompress_block.c:(.text+0xe4): undefined reference to `__st_r13_to_r18'
   arc-linux-ld: zstd_decompress_block.c:(.text+0xe4): undefined reference to `__st_r13_to_r18'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x10a): undefined reference to `__ld_r13_to_r18_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x10a): undefined reference to `__ld_r13_to_r18_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_safecopy':
   zstd_decompress_block.c:(.text+0x1c8): undefined reference to `__st_r13_to_r19'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x1c8): undefined reference to `__st_r13_to_r19'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x1e4): undefined reference to `__ld_r13_to_r19_ret'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x1e4): undefined reference to `__ld_r13_to_r19_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_execSequenceEndSplitLitBuffer':
   zstd_decompress_block.c:(.text+0x32c): undefined reference to `__st_r13_to_r22'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x32c): undefined reference to `__st_r13_to_r22'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x36c): undefined reference to `__ld_r13_to_r22_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x36c): undefined reference to `__ld_r13_to_r22_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_execSequenceEnd':
   zstd_decompress_block.c:(.text+0x3e0): undefined reference to `__st_r13_to_r23'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3e0): undefined reference to `__st_r13_to_r23'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x424): undefined reference to `__ld_r13_to_r23_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x424): undefined reference to `__ld_r13_to_r23_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decodeLiteralsBlock':
   zstd_decompress_block.c:(.text+0x4a0): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x4a0): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x4be): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x4be): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `BIT_initDStream':
   zstd_decompress_block.c:(.text+0x8c8): undefined reference to `__st_r13_to_r15'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x8c8): undefined reference to `__st_r13_to_r15'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x8e8): undefined reference to `__ld_r13_to_r15_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x8e8): undefined reference to `__ld_r13_to_r15_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_initFseState':
   zstd_decompress_block.c:(.text+0x9ac): undefined reference to `__st_r13_to_r15'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x9ac): undefined reference to `__st_r13_to_r15'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x9f0): undefined reference to `__ld_r13_to_r15_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x9f0): undefined reference to `__ld_r13_to_r15_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressSequencesLong_default.constprop.0':
   zstd_decompress_block.c:(.text+0xa34): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: zstd_decompress_block.c:(.text+0xa34): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x229c): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x229c): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressSequencesSplitLitBuffer_default.constprop.0':
   zstd_decompress_block.c:(.text+0x22ac): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x22ac): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x31e6): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x31e6): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressSequences_default.constprop.0':
   zstd_decompress_block.c:(.text+0x3244): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3244): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3902): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3902): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_buildFSETable_body_default.constprop.0':
   zstd_decompress_block.c:(.text+0x3914): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3914): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x39a6): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x39a6): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_buildSeqTable.constprop.0':
   zstd_decompress_block.c:(.text+0x3adc): undefined reference to `__st_r13_to_r20'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x3adc): undefined reference to `__st_r13_to_r20'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x3b5e): undefined reference to `__ld_r13_to_r20_ret'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x3b5e): undefined reference to `__ld_r13_to_r20_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decodeSeqHeaders':
   zstd_decompress_block.c:(.text+0x3c40): undefined reference to `__st_r13_to_r21'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3c40): undefined reference to `__st_r13_to_r21'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3c5c): undefined reference to `__ld_r13_to_r21_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3c5c): undefined reference to `__ld_r13_to_r21_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressBlock_internal.part.0':
   zstd_decompress_block.c:(.text+0x3dd4): undefined reference to `__st_r13_to_r22'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3dd4): undefined reference to `__st_r13_to_r22'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x3e8a): undefined reference to `__ld_r13_to_r22'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x3e8a): undefined reference to `__ld_r13_to_r22'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3f28): undefined reference to `__ld_r13_to_r22'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3f28): undefined reference to `__ld_r13_to_r22'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3f58): undefined reference to `__ld_r13_to_r22'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o:zstd_decompress_block.c:(.text+0x3f58): more undefined references to `__ld_r13_to_r22' follow
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressBlock_internal.part.0':
   zstd_decompress_block.c:(.text+0x3f6e): undefined reference to `__ld_r13_to_r22_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3f6e): undefined reference to `__ld_r13_to_r22_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressBlock_deprecated':
   zstd_decompress_block.c:(.text+0x3fdc): undefined reference to `__st_r13_to_r18'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3fdc): undefined reference to `__st_r13_to_r18'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x4020): undefined reference to `__ld_r13_to_r18_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x4020): undefined reference to `__ld_r13_to_r18_ret'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
