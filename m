Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.14
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797745076;
	b=al8jyH4c0G2pH2rRGulqXA0HQPy81BtfacvjdxyRgjRWimO3K+e9sT4D1949Wn78c9Cg
	 iCloZQs4LnBJhcypmWDEnnwLzwGkF+T/Cc7WHb5uHJ/ypxgZbdXGi7IrRaFL71rj/Hf8+
	 S4VwetMEzrsFk9Sr4euIbPMxeD6/X5U9uJ3KIKNpTBxQxXM4hwnL3GwtcTMnWJ8Uc6ztD
	 wIYhDvLS99WMGQQc6lHWBPVvOBBkBGrKpHQMRv/EjVUxsk/hsJgJSVl3XdqwDCBtQyekd
	 dPHf/42vEUQk9oEfaPklZ+MoWockJM7srULwjlfiXGXujxMzyz9Vfb00yArKH77Z+4A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797745076;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=AlHDcxqhgZm06CHRW+mYz7OedCRO8hgQXF9QSWrRWa4=;
	b=28qp4SDoTeSIVWxYIz4GBnTbNoIwGhoNHkfptI7oRHitfZJnty/Rsy3zUS0/A4juqAAU
	 zpoPiNyMx675BAP+PZMUbc1BLV1Hqr8DGPZhKJrtDdJ2zTZl06c74V6atZ5UZuY9GQmzD
	 0kCmrIi1iruF93Om9E2R0lJHW2glLMOHf20mezSANaE9glgtp7UMffnpSo91av3oGu67i
	 +s1YM5rsJ/CcnOX63l8b0SZKCbU7rvqDxlKmrU0ZdfuuS3mG1BZTKehCZF1JZnNXfhTfW
	 DKJLC5voEGcWDozNv1kZutIM67DAKh6Ei9ke3Q3BxtIbCemUbXd7tZpPDpafjkixjCQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R0gfInkM;
	arc=none smtp.remote-ip=198.175.65.14
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.14])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AD65E606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 05:37:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AD65E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=R0gfInkM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797745076; x=1829281076;
  h=date:from:to:cc:subject:message-id;
  bh=AlHDcxqhgZm06CHRW+mYz7OedCRO8hgQXF9QSWrRWa4=;
  b=R0gfInkM13rRkEOTdzmYUukWjGnV1TZh7MHWmfQ6qkUoktKI+hY88ub1
   oohOnuiuvM8iz2WWU9CHEiRRdKacPI9DfpzQ4cYQJgPhyLjtwM7wD3eaH
   nGyC6upqBPOq97MD0uy+QM2BH1od+wDnsrH62IFtyUxqmmwhSe8YI7/KU
   914CJSgzmMx+Pr0HXZle7nVtAzokFrYYmlom5SikcbZDQOh7IT5dnDxVI
   YRZnk1TMb6cuE0l55uFb3pe9n9/GX//qCb2moSG/7IepX532mwh2iTcx0
   6FuRaBBJRh6wvotUNEs2dN/fQnKOvPJC/8Kqsz/8GmSwLVS3eQd5LZ3e4
   g==;
X-CSE-ConnectionGUID: LwaPEAM0TL6SCEB1ZVHhug==
X-CSE-MsgGUID: 8y60lhUtQqKuGai93oPPuQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6797042"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6797042"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa106.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 21:37:55 -0800
X-CSE-ConnectionGUID: IG0N1uuVQOmzYRECiqztAg==
X-CSE-MsgGUID: uH5Hr9DPSrm1Z0lX0PMA0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18170315"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 19 Dec 2026 21:37:55 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xf9cG-000000005ET-2aPX;
	Sun, 20 Dec 2026 05:37:52 +0000
Date: Sun, 20 Dec 2026 06:37:24 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: fs/btrfs/raid56.o: warning: objtool: cache_rbio_pages+0x150:
 unreachable instruction
Message-ID: <20261220063048.bgsGzbqv-lkp@intel.com>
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
:::::: Manual check reason: "loongarch: unreachable instruction"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Qu Wenruo <wqu@suse.com>
CC: David Sterba <dsterba@suse.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   1e61db4fe7c354e8414e0ea90424301678ab0d41
commit: 5387bd958180bfd7ffe454c8d2e7ae2782ebd4cc btrfs: raid56: remove sector_ptr structure
date:   1 year, 1 month ago
:::::: branch date: 4 hours ago
:::::: commit date: 1 year, 1 month ago
config: loongarch-randconfig-2000-20261218 (https://download.01.org/0day-ci/archive/20261220/20261220063048.bgsGzbqv-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220063048.bgsGzbqv-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5387bd958180 ("btrfs: raid56: remove sector_ptr structure")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261220063048.bgsGzbqv-lkp@intel.com/

All warnings (new ones prefixed by >>):

   fs/btrfs/raid56.o: warning: objtool: set_rbio_range_error+0x120: unreachable instruction
   fs/btrfs/raid56.o: warning: objtool: assert_rbio+0xb0: unreachable instruction
   fs/btrfs/raid56.o: warning: objtool: rbio_stripe_sector_index+0x194: unreachable instruction
   fs/btrfs/raid56.o: warning: objtool: sector_paddr_in_rbio+0x128: unreachable instruction
   fs/btrfs/raid56.o: warning: objtool: rbio_add_io_paddr+0x1c4: unreachable instruction
   fs/btrfs/raid56.o: warning: objtool: alloc_rbio.isra.0+0xa4: unreachable instruction
   fs/btrfs/raid56.o: warning: objtool: rmw_assemble_write_bios.constprop.0+0xa8: unreachable instruction
>> fs/btrfs/raid56.o: warning: objtool: cache_rbio_pages+0x150: unreachable instruction
   fs/btrfs/raid56.o: warning: objtool: finish_parity_scrub+0x2e8: unreachable instruction
   fs/btrfs/raid56.o: warning: objtool: raid_wait_read_end_io+0x10c: unreachable instruction
   fs/btrfs/raid56.o: warning: objtool: raid56_parity_recover+0x17c: unreachable instruction
   fs/btrfs/raid56.o: warning: objtool: raid56_parity_alloc_scrub_rbio+0x160: unreachable instruction
   fs/btrfs/raid56.o: warning: objtool: raid56_parity_cache_data_folios+0xb8: unreachable instruction

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
