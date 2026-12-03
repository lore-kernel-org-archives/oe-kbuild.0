Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796316073;
	b=jrdYiZUOIwrc3uT+e40jFx9voIuDdWk3PUFnpIQ/WSXBNmdLV19St47Nir5VuGC6oZJY
	 mLY0RmueR0NyLlzm5pHNjfg+2WYqjDKrQ59iHKoAxa8GaWvBXJ0yTyUkR8qeQSUBIjkFy
	 81NDeN0DQxqyccmXdWEdpze6LLNxolzBjl7qS+cTm9zucaoAH50paZs9XGm8XkS72OJ8n
	 88UK4/NA25xw3Q/+lHR30nl+oLJWLLSeIPQhVytJ8TYcgpovp+WAtvpebEzwV4xPLyYfO
	 jy0xIj47iE+NezTqv0KRpVtZH80bVqx2Uyb95Yr41qMErEddr7/8oUImpoLNcKiBgKw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316073;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=EFbLRWHKXuLP/jII+SWsW2XEj0aOh7WbHa3cv2iKBYs=;
	b=ejTL0B/xEX+WNq8cgDdAEA/VpziXCtAeUZMd3ze4ewC3/4BXKwJixVlyYmY0HvKNRCgA
	 YSsJ/SCx3Z7ToUtdi2k+R4bcA6RqqsgG/vvcg0QncsbeDhkFC5lw/hPQHzE6t/YXj2s2d
	 bSTJY0apOdy8ceQm1ptqd9rLAx/tANi2rz0E2Jfoh9dcorc2bm7roxEEJHL7RVoMoczB/
	 LW9oQlFupJ9flRUQzHUWQl5jUuGB7LfZ+e2gqYuyd5gVJjlmvbA4SmA0sV52ETa/L3qbu
	 CDqMw18ZmQ6KV27/9VjW9sTPyDEMWK+i7CdpkQ7O4G50SxYqoCmsKAHwW8g8KLV7ojQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QWEynRrL;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77C84606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 16:41:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77C84606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QWEynRrL
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796316073; x=1827852073;
  h=date:from:to:cc:subject:message-id;
  bh=EFbLRWHKXuLP/jII+SWsW2XEj0aOh7WbHa3cv2iKBYs=;
  b=QWEynRrL7HdFHILYLSWwq08/77Srm1iRV9yVWMmXNaZy2wVisvA3eXMa
   Dlj60jxyUvCP7valMhmkl1e2gynCvSSt6GJkfaYoClij6ec2Q7bopCihG
   E+1XoVN8irzJ1c4oTuDa8ei4YoQxHdQjHccfb388I6AuvDmqCXQl8o+ru
   sPW9prDzy/kXtESwjW2RHAdTi1HxTDxWck6r06j6028pzPTUkqpEGP6YE
   GNTubNpDWAA1w0219CNFUUP7rt4OCHZFJgtWRvDsNYFZHZacRL66oGe9w
   ch/dvt9LqFgQjtQuIlS5NUmqObNTpsFHSlvkyvLT9RWr3f5kiDR3Fm5oK
   w==;
X-CSE-ConnectionGUID: MNhYLUxyQsimjo6xC4IaUg==
X-CSE-MsgGUID: HHNbq0y1ThCdW8qJO7mLbw==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5204041"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="5204041"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 08:41:12 -0800
X-CSE-ConnectionGUID: dsksot0iTGCRb5VUpVeosw==
X-CSE-MsgGUID: 3aU6zIr7TouFv2/G0duqhA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13714006"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 03 Dec 2026 08:41:11 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ9ro-000000003pe-4BK2;
	Thu, 03 Dec 2026 16:41:08 +0000
Date: Thu, 03 Dec 2026 17:40:09 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 8391/14229]
 lib/zstd/decompress/zstd_decompress_block.c:838:undefined reference to
 `__st_r13_to_r19'
Message-ID: <20261203173821.Wm1h9gBx-lkp@intel.com>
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
head:   799dd936553182df5770dde7f38d94c8337df75a
commit: 2af7e26affe0d25e8461fefd340284a002c36e07 [8391/14229] ARC: stop linking libgcc
:::::: branch date: 26 hours ago
:::::: commit date: 10 days ago
config: arc-randconfig-2000-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203173821.Wm1h9gBx-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 12.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203173821.Wm1h9gBx-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203173821.Wm1h9gBx-lkp@intel.com/

All errors (new ones prefixed by >>):

   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_safecopyDstBeforeSrc':
   lib/zstd/decompress/zstd_decompress_block.c:878:(.text+0xd4): undefined reference to `__st_r13_to_r18'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:878:(.text+0xd4): undefined reference to `__st_r13_to_r18'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:896:(.text+0x152): undefined reference to `__ld_r13_to_r18_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:896:(.text+0x152): undefined reference to `__ld_r13_to_r18_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_safecopy':
>> lib/zstd/decompress/zstd_decompress_block.c:838:(.text+0x1b4): undefined reference to `__st_r13_to_r19'
>> arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:838:(.text+0x1b4): undefined reference to `__st_r13_to_r19'
>> arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:873:(.text+0x2e8): undefined reference to `__ld_r13_to_r19_ret'
>> arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:873:(.text+0x2e8): undefined reference to `__ld_r13_to_r19_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_execSequenceEndSplitLitBuffer':
   lib/zstd/decompress/zstd_decompress_block.c:960:(.text+0x2f0): undefined reference to `__st_r13_to_r22'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:960:(.text+0x2f0): undefined reference to `__st_r13_to_r22'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:998:(.text+0x392): undefined reference to `__ld_r13_to_r22_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:998:(.text+0x392): undefined reference to `__ld_r13_to_r22_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_execSequenceEnd':
   lib/zstd/decompress/zstd_decompress_block.c:912:(.text+0x39c): undefined reference to `__st_r13_to_r23'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:912:(.text+0x39c): undefined reference to `__st_r13_to_r23'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:949:(.text+0x444): undefined reference to `__ld_r13_to_r23_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:949:(.text+0x444): undefined reference to `__ld_r13_to_r23_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decodeLiteralsBlock':
   lib/zstd/decompress/zstd_decompress_block.c:138:(.text+0x44c): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:138:(.text+0x44c): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:341:(.text+0x844): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:341:(.text+0x844): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `BIT_initDStream':
   lib/zstd/decompress/../common/bitstream.h:240:(.text+0x84c): undefined reference to `__st_r13_to_r15'
   arc-linux-ld: lib/zstd/decompress/../common/bitstream.h:240:(.text+0x84c): undefined reference to `__st_r13_to_r15'
   arc-linux-ld: lib/zstd/decompress/../common/bitstream.h:285:(.text+0x8e8): undefined reference to `__ld_r13_to_r15_ret'
   arc-linux-ld: lib/zstd/decompress/../common/bitstream.h:285:(.text+0x8e8): undefined reference to `__ld_r13_to_r15_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_initFseState':
   lib/zstd/decompress/zstd_decompress_block.c:1194:(.text+0x914): undefined reference to `__st_r13_to_r15'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:1194:(.text+0x914): undefined reference to `__st_r13_to_r15'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:1202:(.text+0x986): undefined reference to `__ld_r13_to_r15_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:1202:(.text+0x986): undefined reference to `__ld_r13_to_r15_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressSequencesLong_default.constprop.0':
   lib/zstd/decompress/zstd_decompress_block.c:1892:(.text+0x990): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:1892:(.text+0x990): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:1898:(.text+0x2002): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:1898:(.text+0x2002): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressSequencesSplitLitBuffer_default.constprop.0':
   lib/zstd/decompress/zstd_decompress_block.c:1703:(.text+0x200c): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:1703:(.text+0x200c): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:1709:(.text+0x2db8): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:1709:(.text+0x2db8): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressSequences_default.constprop.0':
   lib/zstd/decompress/zstd_decompress_block.c:1694:(.text+0x2dc0): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:1694:(.text+0x2dc0): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:1700:(.text+0x33a0): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:1700:(.text+0x33a0): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_buildFSETable_body_default.constprop.0':
   lib/zstd/decompress/zstd_decompress_block.c:607:(.text+0x33a8): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:607:(.text+0x33a8): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:614:(.text+0x3538): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:614:(.text+0x3538): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_buildSeqTable.constprop.0':
   lib/zstd/decompress/zstd_decompress_block.c:648:(.text+0x3540): undefined reference to `__st_r13_to_r18'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:648:(.text+0x3540): undefined reference to `__st_r13_to_r18'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:694:(.text+0x3618): undefined reference to `__ld_r13_to_r18_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:694:(.text+0x3618): undefined reference to `__ld_r13_to_r18_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decodeSeqHeaders':
   lib/zstd/decompress/zstd_decompress_block.c:698:(.text+0x3674): undefined reference to `__st_r13_to_r21'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:698:(.text+0x3674): undefined reference to `__st_r13_to_r21'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:776:(.text+0x37ea): undefined reference to `__ld_r13_to_r21_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:776:(.text+0x37ea): undefined reference to `__ld_r13_to_r21_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressBlock_internal':
   lib/zstd/decompress/zstd_decompress_block.c:2070:(.text+0x37f4): undefined reference to `__st_r13_to_r22'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:2070:(.text+0x37f4): undefined reference to `__st_r13_to_r22'
>> arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:2175:(.text+0x3938): undefined reference to `__ld_r13_to_r22'
>> arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:2175:(.text+0x3938): undefined reference to `__ld_r13_to_r22'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:2175:(.text+0x395c): undefined reference to `__ld_r13_to_r22'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:2175:(.text+0x395c): undefined reference to `__ld_r13_to_r22'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:2175:(.text+0x396c): undefined reference to `__ld_r13_to_r22'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o:lib/zstd/decompress/zstd_decompress_block.c:2175: more undefined references to `__ld_r13_to_r22' follow
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressBlock_internal':
>> lib/zstd/decompress/zstd_decompress_block.c:2175:(.text+0x3988): undefined reference to `__ld_r13_to_r22_ret'
>> arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:2175:(.text+0x3988): undefined reference to `__ld_r13_to_r22_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressBlock_deprecated':
   lib/zstd/decompress/zstd_decompress_block.c:2193:(.text+0x39bc): undefined reference to `__st_r13_to_r18'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:2193:(.text+0x39bc): undefined reference to `__st_r13_to_r18'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:2201:(.text+0x39f8): undefined reference to `__ld_r13_to_r18_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:2201:(.text+0x39f8): undefined reference to `__ld_r13_to_r18_ret'


vim +838 lib/zstd/decompress/zstd_decompress_block.c

e0c1b49f5b674c Nick Terrell 2020-09-11  826  
e0c1b49f5b674c Nick Terrell 2020-09-11  827  /*! ZSTD_safecopy() :
e0c1b49f5b674c Nick Terrell 2020-09-11  828   *  Specialized version of memcpy() that is allowed to READ up to WILDCOPY_OVERLENGTH past the input buffer
e0c1b49f5b674c Nick Terrell 2020-09-11  829   *  and write up to 16 bytes past oend_w (op >= oend_w is allowed).
e0c1b49f5b674c Nick Terrell 2020-09-11  830   *  This function is only called in the uncommon case where the sequence is near the end of the block. It
e0c1b49f5b674c Nick Terrell 2020-09-11  831   *  should be fast for a single long sequence, but can be slow for several short sequences.
e0c1b49f5b674c Nick Terrell 2020-09-11  832   *
e0c1b49f5b674c Nick Terrell 2020-09-11  833   *  @param ovtype controls the overlap detection
e0c1b49f5b674c Nick Terrell 2020-09-11  834   *         - ZSTD_no_overlap: The source and destination are guaranteed to be at least WILDCOPY_VECLEN bytes apart.
e0c1b49f5b674c Nick Terrell 2020-09-11  835   *         - ZSTD_overlap_src_before_dst: The src and dst may overlap and may be any distance apart.
e0c1b49f5b674c Nick Terrell 2020-09-11  836   *           The src buffer must be before the dst buffer.
e0c1b49f5b674c Nick Terrell 2020-09-11  837   */
2aa14b1ab2c41a Nick Terrell 2022-10-17 @838  static void ZSTD_safecopy(BYTE* op, const BYTE* const oend_w, BYTE const* ip, ptrdiff_t length, ZSTD_overlap_e ovtype) {
e0c1b49f5b674c Nick Terrell 2020-09-11  839      ptrdiff_t const diff = op - ip;
e0c1b49f5b674c Nick Terrell 2020-09-11  840      BYTE* const oend = op + length;
e0c1b49f5b674c Nick Terrell 2020-09-11  841  
e0c1b49f5b674c Nick Terrell 2020-09-11  842      assert((ovtype == ZSTD_no_overlap && (diff <= -8 || diff >= 8 || op >= oend_w)) ||
e0c1b49f5b674c Nick Terrell 2020-09-11  843             (ovtype == ZSTD_overlap_src_before_dst && diff >= 0));
e0c1b49f5b674c Nick Terrell 2020-09-11  844  
e0c1b49f5b674c Nick Terrell 2020-09-11  845      if (length < 8) {
e0c1b49f5b674c Nick Terrell 2020-09-11  846          /* Handle short lengths. */
e0c1b49f5b674c Nick Terrell 2020-09-11  847          while (op < oend) *op++ = *ip++;
e0c1b49f5b674c Nick Terrell 2020-09-11  848          return;
e0c1b49f5b674c Nick Terrell 2020-09-11  849      }
e0c1b49f5b674c Nick Terrell 2020-09-11  850      if (ovtype == ZSTD_overlap_src_before_dst) {
e0c1b49f5b674c Nick Terrell 2020-09-11  851          /* Copy 8 bytes and ensure the offset >= 8 when there can be overlap. */
e0c1b49f5b674c Nick Terrell 2020-09-11  852          assert(length >= 8);
e0c1b49f5b674c Nick Terrell 2020-09-11  853          ZSTD_overlapCopy8(&op, &ip, diff);
2aa14b1ab2c41a Nick Terrell 2022-10-17  854          length -= 8;
e0c1b49f5b674c Nick Terrell 2020-09-11  855          assert(op - ip >= 8);
e0c1b49f5b674c Nick Terrell 2020-09-11  856          assert(op <= oend);
e0c1b49f5b674c Nick Terrell 2020-09-11  857      }
e0c1b49f5b674c Nick Terrell 2020-09-11  858  
e0c1b49f5b674c Nick Terrell 2020-09-11  859      if (oend <= oend_w) {
e0c1b49f5b674c Nick Terrell 2020-09-11  860          /* No risk of overwrite. */
e0c1b49f5b674c Nick Terrell 2020-09-11  861          ZSTD_wildcopy(op, ip, length, ovtype);
e0c1b49f5b674c Nick Terrell 2020-09-11  862          return;
e0c1b49f5b674c Nick Terrell 2020-09-11  863      }
e0c1b49f5b674c Nick Terrell 2020-09-11  864      if (op <= oend_w) {
e0c1b49f5b674c Nick Terrell 2020-09-11  865          /* Wildcopy until we get close to the end. */
e0c1b49f5b674c Nick Terrell 2020-09-11  866          assert(oend > oend_w);
e0c1b49f5b674c Nick Terrell 2020-09-11  867          ZSTD_wildcopy(op, ip, oend_w - op, ovtype);
e0c1b49f5b674c Nick Terrell 2020-09-11  868          ip += oend_w - op;
2aa14b1ab2c41a Nick Terrell 2022-10-17  869          op += oend_w - op;
e0c1b49f5b674c Nick Terrell 2020-09-11  870      }
e0c1b49f5b674c Nick Terrell 2020-09-11  871      /* Handle the leftovers. */
e0c1b49f5b674c Nick Terrell 2020-09-11  872      while (op < oend) *op++ = *ip++;
e0c1b49f5b674c Nick Terrell 2020-09-11 @873  }
e0c1b49f5b674c Nick Terrell 2020-09-11  874  

:::::: The code at line 838 was first introduced by commit
:::::: 2aa14b1ab2c41a4fe41efae80d58bb77da91f19f zstd: import usptream v1.5.2

:::::: TO: Nick Terrell <terrelln@fb.com>
:::::: CC: Nick Terrell <terrelln@fb.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
