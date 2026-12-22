Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797931437;
	b=D9kvBXMAmgKEcB4Msmvk8ELykMrzX4pLglmC08GBN6H3ZpaqcTqWHebKyVC9dTmRrNWg
	 Dvvv//XKxy2mL2FAkPRd1zAOIWJDk7umT0MpJoYIz7LM5QShDCjYox1atnU7b9kM3caMf
	 YJ773I0XTOst2o70xG0w9itRW45SfiSUqLqwXf1uRsRH77pa9IcKqiBnxp9Do0ZGbE9qK
	 uGVQ7bdlLV2oJP/FQ/Z0dTC42rik79ZbaP8gdhDFZ1Tp41SXkFnN+vV3HJRIs64kGj/xH
	 nP1GATYnCKp31H6VOCasF/7QB/XKFIg2sEo0V4m6shKke38ki4pujE+E3muzMlX8UKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797931437;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=PKzV2srY8kMVxf7zdmPlPkgKOhWnhO8d3u1Nl9SYAZA=;
	b=i2xw56wQEHo7XHj+vCFsYsJOCzIyE7T5OxLFBkZZHhhIzpqf5o5uPskON31ckudCHtof
	 DM7/usXruSFbkqM79isRL/PO3uwZCP6Rw7ZtpBLujsaZWTIvVoQI/V0N8440/+PmNHHTO
	 b5W5e3HMaX68bTQhTFlvqub//pNRo79Yurpan8Pr6q6zf4bUaTv0U2f9I+mf6PZ6SQJM8
	 UAQjDok8iN8gAijkBc3f+MPWzuDeIeii6oL5dtrMSjLp5INpjZfJoS4lCE2MDWQWmt8HA
	 5eVjxzB/yhK8AJfoCWyUpJAO/rNx9wSno1FIILxfenqGvYQFVGeOtCbF5nfN+gzITgg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k8qSYbTh;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90FAC606A336
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 09:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90FAC606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=k8qSYbTh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797931436; x=1829467436;
  h=date:from:to:cc:subject:message-id;
  bh=/HRKbMA0jIZ7KVoogXaIuOeAiDnZA23+vncP2u2VoGk=;
  b=k8qSYbThsmzm5RW0FY/NNefR4KPwMFBxq+XcOIBIasE5FZGge2nEgaCj
   GfCT7SelxqgKXaY0mCJjrtNIOhc86FZt3rR2CDJIHFWzEouCRGUkMRPhK
   GReZpwvRkvitGsX8+jVtDoKHXxLfP+w9kcCuFuNVInRcJaN6QQ02K7rOu
   nRIZe9tqva3awaONdbrNGtJAegOJzC+4VYwoqjEwH5XRqORyi6y0Qj7a+
   Nu4MBrlql7bRghJq5lbkaFZGdRY/VLXmfUOoZf7LjgKV/VIZO9V6/j9RX
   sFktyK37Wgw9KBPAtASPcG6UkELmIhmUqYbHQimcojxteG+9xW4FV+xjv
   w==;
X-CSE-ConnectionGUID: od6ZSew+S9ud97pjhZpcOA==
X-CSE-MsgGUID: hQWI4+fJR9Oxphn4ZI9K4w==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="227902"
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="227902"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 22 Dec 2026 01:23:52 -0800
X-CSE-ConnectionGUID: A9D/k5IXQHWli9hL23Nkvg==
X-CSE-MsgGUID: tgLO0fT5S7C1SSSCIvjH+w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,119,1794902400"; 
   d="scan'208";a="15833130"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 22 Dec 2026 01:14:45 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfvxC-000000000kR-3uv7;
	Tue, 22 Dec 2026 09:14:42 +0000
Date: Tue, 22 Dec 2026 10:14:00 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 7995/23625]
 zstd_decompress_block.c:undefined reference to `__st_r13_to_r19'
Message-ID: <20261222100336.f5XnOffs-lkp@intel.com>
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
:::::: branch date: 16 hours ago
:::::: commit date: 4 weeks ago
config: arc-randconfig-2007-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222100336.f5XnOffs-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 12.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222100336.f5XnOffs-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261222100336.f5XnOffs-lkp@intel.com/

All errors (new ones prefixed by >>):

   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_safecopyDstBeforeSrc':
   zstd_decompress_block.c:(.text+0xe4): undefined reference to `__st_r13_to_r18'
   arc-linux-ld: zstd_decompress_block.c:(.text+0xe4): undefined reference to `__st_r13_to_r18'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x10a): undefined reference to `__ld_r13_to_r18_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x10a): undefined reference to `__ld_r13_to_r18_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_safecopy':
>> zstd_decompress_block.c:(.text+0x1c8): undefined reference to `__st_r13_to_r19'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x1c8): undefined reference to `__st_r13_to_r19'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x1e4): undefined reference to `__ld_r13_to_r19_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x1e4): undefined reference to `__ld_r13_to_r19_ret'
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
>> zstd_decompress_block.c:(.text+0x3adc): undefined reference to `__st_r13_to_r20'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x3adc): undefined reference to `__st_r13_to_r20'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3b5e): undefined reference to `__ld_r13_to_r20_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3b5e): undefined reference to `__ld_r13_to_r20_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decodeSeqHeaders':
   zstd_decompress_block.c:(.text+0x3c40): undefined reference to `__st_r13_to_r21'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3c40): undefined reference to `__st_r13_to_r21'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3c5c): undefined reference to `__ld_r13_to_r21_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3c5c): undefined reference to `__ld_r13_to_r21_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressBlock_internal.part.0':
   zstd_decompress_block.c:(.text+0x3dd4): undefined reference to `__st_r13_to_r22'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3dd4): undefined reference to `__st_r13_to_r22'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3e8a): undefined reference to `__ld_r13_to_r22'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3e8a): undefined reference to `__ld_r13_to_r22'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3f28): undefined reference to `__ld_r13_to_r22'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3f28): undefined reference to `__ld_r13_to_r22'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3f58): undefined reference to `__ld_r13_to_r22'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o:zstd_decompress_block.c:(.text+0x3f58): more undefined references to `__ld_r13_to_r22' follow
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressBlock_internal.part.0':
>> zstd_decompress_block.c:(.text+0x3f6e): undefined reference to `__ld_r13_to_r22_ret'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x3f6e): undefined reference to `__ld_r13_to_r22_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressBlock_deprecated':
   zstd_decompress_block.c:(.text+0x3fdc): undefined reference to `__st_r13_to_r18'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3fdc): undefined reference to `__st_r13_to_r18'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x4020): undefined reference to `__ld_r13_to_r18_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x4020): undefined reference to `__ld_r13_to_r18_ret'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
