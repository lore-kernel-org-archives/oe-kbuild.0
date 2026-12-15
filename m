Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339174;
	b=B7qnhp12w/nl7fS/SQkD5Hj2UuiCUspflQDkzkjbcei2ROFNyxn81QEKi9aMZ2u7k0rl
	 i1aLSCRwRl+aQuoYhv0pHtfqZgjw6skjgiuXghxOtIJmwH/kGlPp4vd4Xl/ksuNorfvJn
	 Y2Wmjg4iSZhI3QY2BsAqWnUGsEp6ahjS1b7ArlMaoHMsPkOfJ6qN6h9UQOt03ugzXaPV2
	 q6fgFvsOPR/VL+u6t2RrRfEKIQzunDkUYutIsOYxtA2hqW+vju7riR+17wy8Zo9hMIVyy
	 Jm8ADwRXN51Gxt/0n4QCY9AVcpvlCkbx4q9JXcdtbWwCf7pTCXaa045DmLprgUQVYSQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339174;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=HcAXpy+bq/ndgQyV14lmMu6E+CvnRFGIIBCURMMFa+w=;
	b=ufcYSucT3LQXlME4q34LcYBVMC0/L+b6GEC3sZ1F7Zh3Y5TrQbWJp963ToUq+4xrRVwc
	 qkCJPJ+fbEfNt1K6uWE1fZU3aEQsplpcZadIghmCShjvSpJRwjhmJq2MKYIVc3wDDyIBI
	 4bZLD64hpyW3ERFmZlicxWVfXKzCEXxUjlxS24hFuLfeswbgZSGRrtKpWq5q0uO/bFYme
	 9tCNIF0w/d8DSGPeS9/7GOCQGAucFpUBKbT7j9TUw0h5eQrKCawpEjRd+Rh5JRA/+6boA
	 Ewt+eIQfboNtCsEoEq6mft6r8vn2SlpsOisbXZK8a2GU83IU39sSURUfQp6UEojmcSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kFLWmfXz;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85BED606A31D
	for <oe-kbuild@lists.linux.dev>; Tue, 15 Dec 2026 12:52:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 85BED606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kFLWmfXz
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797339174; x=1828875174;
  h=date:from:to:cc:subject:message-id;
  bh=HcAXpy+bq/ndgQyV14lmMu6E+CvnRFGIIBCURMMFa+w=;
  b=kFLWmfXzhMf2zc4FIlZJNGLFuAMFnwPrvV5W81jgPeAANkwqjfJzc+J6
   n15FG0VCuDLEa48TZWBLGQHiusbVAGKLWNZ+deci/O2HvZqWwEuP0VJgY
   AVYpiBkYd72qJWf2Y17lVcqBxKQ/66o6/kQboRWW8R8w6MiNeMTWcE+Ig
   0fbmgtgFaO7CUtJt7S1FqZasEUN1jfiiv05lMJYcbfKVSjwhGYzyborkV
   F8bAS7tXTxL0DKoOPNasuRA+pxrQKp4HPirnbjUzLJnEz9XQPyYOOTgUT
   kaL/fg4oqEgUDThVDA2zQuX7OBttaBgXCnRM9d4ScTxECNcbSItYBRCU4
   Q==;
X-CSE-ConnectionGUID: UNlxVnyoQl6OjWAsHg/4cg==
X-CSE-MsgGUID: NmJkcqP4ScaigY56Jz4VAw==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6342029"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6342029"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 04:52:54 -0800
X-CSE-ConnectionGUID: MnX8HwK/Q2GvyNSl8ypCcQ==
X-CSE-MsgGUID: 9Oxgx+0RQgu1SXlzuB/emA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="16938877"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 15 Dec 2026 04:52:52 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdS1R-000000003JN-2yoh;
	Tue, 15 Dec 2026 12:52:49 +0000
Date: Tue, 15 Dec 2026 13:52:24 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 8099/20828]
 lib/zstd/decompress/zstd_decompress_block.c:878: undefined reference to
 `__st_r13_to_r18'
Message-ID: <20261215135142.2OcBkrLI-lkp@intel.com>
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
head:   18bc3012f24ca15c0650f707cbaf55e49d3d64f8
commit: 2af7e26affe0d25e8461fefd340284a002c36e07 [8099/20828] ARC: stop linking libgcc
:::::: branch date: 18 hours ago
:::::: commit date: 3 weeks ago
config: arc-randconfig-2007-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215135142.2OcBkrLI-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 9.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215135142.2OcBkrLI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261215135142.2OcBkrLI-lkp@intel.com/

All errors (new ones prefixed by >>):

   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_safecopyDstBeforeSrc':
>> lib/zstd/decompress/zstd_decompress_block.c:878: undefined reference to `__st_r13_to_r18'
>> arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:878: undefined reference to `__st_r13_to_r18'
>> arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:896: undefined reference to `__ld_r13_to_r18_ret'
>> arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:896: undefined reference to `__ld_r13_to_r18_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_safecopy':
>> lib/zstd/decompress/zstd_decompress_block.c:838: undefined reference to `__st_r13_to_r19'
>> arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:838: undefined reference to `__st_r13_to_r19'
>> arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:873: undefined reference to `__ld_r13_to_r19_ret'
>> arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:873: undefined reference to `__ld_r13_to_r19_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_execSequenceEndSplitLitBuffer':
>> lib/zstd/decompress/zstd_decompress_block.c:960: undefined reference to `__st_r13_to_r22'
>> arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:960: undefined reference to `__st_r13_to_r22'
>> arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:998: undefined reference to `__ld_r13_to_r22_ret'
>> arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:998: undefined reference to `__ld_r13_to_r22_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_execSequenceEnd':
>> lib/zstd/decompress/zstd_decompress_block.c:912: undefined reference to `__st_r13_to_r23'
>> arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:912: undefined reference to `__st_r13_to_r23'
>> arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:949: undefined reference to `__ld_r13_to_r23_ret'
>> arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:949: undefined reference to `__ld_r13_to_r23_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `BIT_initDStream':
   lib/zstd/decompress/../common/bitstream.h:240: undefined reference to `__st_r13_to_r15'
   arc-linux-ld: lib/zstd/decompress/../common/bitstream.h:240: undefined reference to `__st_r13_to_r15'
   arc-linux-ld: lib/zstd/decompress/../common/bitstream.h:285: undefined reference to `__ld_r13_to_r15_ret'
   arc-linux-ld: lib/zstd/decompress/../common/bitstream.h:285: undefined reference to `__ld_r13_to_r15_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_initFseState':
>> lib/zstd/decompress/zstd_decompress_block.c:1194: undefined reference to `__st_r13_to_r15'
>> arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:1194: undefined reference to `__st_r13_to_r15'
>> arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:1202: undefined reference to `__ld_r13_to_r15_ret'
>> arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:1202: undefined reference to `__ld_r13_to_r15_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressSequencesSplitLitBuffer_default':
   lib/zstd/decompress/zstd_decompress_block.c:1707: undefined reference to `__st_r13_to_r24'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:1707: undefined reference to `__st_r13_to_r24'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:1709: undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:1709: undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_buildFSETable_body_default.isra.0':
   lib/zstd/decompress/zstd_decompress_block.c:607: undefined reference to `__st_r13_to_r24'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:607: undefined reference to `__st_r13_to_r24'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:614: undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:614: undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_buildSeqTable.isra.0':
   lib/zstd/decompress/zstd_decompress_block.c:648: undefined reference to `__st_r13_to_r18'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:648: undefined reference to `__st_r13_to_r18'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:694: undefined reference to `__ld_r13_to_r18_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:694: undefined reference to `__ld_r13_to_r18_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decodeLiteralsBlock':
   lib/zstd/decompress/zstd_decompress_block.c:138: undefined reference to `__st_r13_to_r24'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:138: undefined reference to `__st_r13_to_r24'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:341: undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:341: undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressSequences_default':
   lib/zstd/decompress/zstd_decompress_block.c:1698: undefined reference to `__st_r13_to_r24'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:1698: undefined reference to `__st_r13_to_r24'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:1700: undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:1700: undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressSequencesLong_default':
   lib/zstd/decompress/zstd_decompress_block.c:1896: undefined reference to `__st_r13_to_r24'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:1896: undefined reference to `__st_r13_to_r24'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:1898: undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:1898: undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decodeSeqHeaders':
   lib/zstd/decompress/zstd_decompress_block.c:698: undefined reference to `__st_r13_to_r21'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:698: undefined reference to `__st_r13_to_r21'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:776: undefined reference to `__ld_r13_to_r21_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:776: undefined reference to `__ld_r13_to_r21_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressBlock_internal':
   lib/zstd/decompress/zstd_decompress_block.c:2070: undefined reference to `__st_r13_to_r21'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:2070: undefined reference to `__st_r13_to_r21'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:2175: undefined reference to `__ld_r13_to_r21_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:2175: undefined reference to `__ld_r13_to_r21_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressBlock_deprecated':
   lib/zstd/decompress/zstd_decompress_block.c:2193: undefined reference to `__st_r13_to_r18'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:2193: undefined reference to `__st_r13_to_r18'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:2201: undefined reference to `__ld_r13_to_r18_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.c:2201: undefined reference to `__ld_r13_to_r18_ret'


vim +878 lib/zstd/decompress/zstd_decompress_block.c

e0c1b49f5b674c Nick Terrell 2020-09-11  695  
e0c1b49f5b674c Nick Terrell 2020-09-11  696  size_t ZSTD_decodeSeqHeaders(ZSTD_DCtx* dctx, int* nbSeqPtr,
e0c1b49f5b674c Nick Terrell 2020-09-11  697                               const void* src, size_t srcSize)
e0c1b49f5b674c Nick Terrell 2020-09-11 @698  {
e0c1b49f5b674c Nick Terrell 2020-09-11  699      const BYTE* const istart = (const BYTE*)src;
e0c1b49f5b674c Nick Terrell 2020-09-11  700      const BYTE* const iend = istart + srcSize;
e0c1b49f5b674c Nick Terrell 2020-09-11  701      const BYTE* ip = istart;
e0c1b49f5b674c Nick Terrell 2020-09-11  702      int nbSeq;
e0c1b49f5b674c Nick Terrell 2020-09-11  703      DEBUGLOG(5, "ZSTD_decodeSeqHeaders");
e0c1b49f5b674c Nick Terrell 2020-09-11  704  
e0c1b49f5b674c Nick Terrell 2020-09-11  705      /* check */
e0c1b49f5b674c Nick Terrell 2020-09-11  706      RETURN_ERROR_IF(srcSize < MIN_SEQUENCES_SIZE, srcSize_wrong, "");
e0c1b49f5b674c Nick Terrell 2020-09-11  707  
e0c1b49f5b674c Nick Terrell 2020-09-11  708      /* SeqHead */
e0c1b49f5b674c Nick Terrell 2020-09-11  709      nbSeq = *ip++;
e0c1b49f5b674c Nick Terrell 2020-09-11  710      if (nbSeq > 0x7F) {
e0c1b49f5b674c Nick Terrell 2020-09-11  711          if (nbSeq == 0xFF) {
e0c1b49f5b674c Nick Terrell 2020-09-11  712              RETURN_ERROR_IF(ip+2 > iend, srcSize_wrong, "");
e0c1b49f5b674c Nick Terrell 2020-09-11  713              nbSeq = MEM_readLE16(ip) + LONGNBSEQ;
e0c1b49f5b674c Nick Terrell 2020-09-11  714              ip+=2;
e0c1b49f5b674c Nick Terrell 2020-09-11  715          } else {
e0c1b49f5b674c Nick Terrell 2020-09-11  716              RETURN_ERROR_IF(ip >= iend, srcSize_wrong, "");
e0c1b49f5b674c Nick Terrell 2020-09-11  717              nbSeq = ((nbSeq-0x80)<<8) + *ip++;
e0c1b49f5b674c Nick Terrell 2020-09-11  718          }
e0c1b49f5b674c Nick Terrell 2020-09-11  719      }
e0c1b49f5b674c Nick Terrell 2020-09-11  720      *nbSeqPtr = nbSeq;
e0c1b49f5b674c Nick Terrell 2020-09-11  721  
65d1f5507ed2c7 Nick Terrell 2025-03-08  722      if (nbSeq == 0) {
65d1f5507ed2c7 Nick Terrell 2025-03-08  723          /* No sequence : section ends immediately */
65d1f5507ed2c7 Nick Terrell 2025-03-08  724          RETURN_ERROR_IF(ip != iend, corruption_detected,
65d1f5507ed2c7 Nick Terrell 2025-03-08  725              "extraneous data present in the Sequences section");
65d1f5507ed2c7 Nick Terrell 2025-03-08  726          return (size_t)(ip - istart);
65d1f5507ed2c7 Nick Terrell 2025-03-08  727      }
65d1f5507ed2c7 Nick Terrell 2025-03-08  728  
e0c1b49f5b674c Nick Terrell 2020-09-11  729      /* FSE table descriptors */
e0c1b49f5b674c Nick Terrell 2020-09-11  730      RETURN_ERROR_IF(ip+1 > iend, srcSize_wrong, ""); /* minimum possible size: 1 byte for symbol encoding types */
65d1f5507ed2c7 Nick Terrell 2025-03-08  731      RETURN_ERROR_IF(*ip & 3, corruption_detected, ""); /* The last field, Reserved, must be all-zeroes. */
65d1f5507ed2c7 Nick Terrell 2025-03-08  732      {   SymbolEncodingType_e const LLtype = (SymbolEncodingType_e)(*ip >> 6);
65d1f5507ed2c7 Nick Terrell 2025-03-08  733          SymbolEncodingType_e const OFtype = (SymbolEncodingType_e)((*ip >> 4) & 3);
65d1f5507ed2c7 Nick Terrell 2025-03-08  734          SymbolEncodingType_e const MLtype = (SymbolEncodingType_e)((*ip >> 2) & 3);
e0c1b49f5b674c Nick Terrell 2020-09-11  735          ip++;
e0c1b49f5b674c Nick Terrell 2020-09-11  736  
e0c1b49f5b674c Nick Terrell 2020-09-11  737          /* Build DTables */
e0c1b49f5b674c Nick Terrell 2020-09-11  738          {   size_t const llhSize = ZSTD_buildSeqTable(dctx->entropy.LLTable, &dctx->LLTptr,
e0c1b49f5b674c Nick Terrell 2020-09-11  739                                                        LLtype, MaxLL, LLFSELog,
e0c1b49f5b674c Nick Terrell 2020-09-11  740                                                        ip, iend-ip,
e0c1b49f5b674c Nick Terrell 2020-09-11  741                                                        LL_base, LL_bits,
e0c1b49f5b674c Nick Terrell 2020-09-11  742                                                        LL_defaultDTable, dctx->fseEntropy,
e0c1b49f5b674c Nick Terrell 2020-09-11  743                                                        dctx->ddictIsCold, nbSeq,
e0c1b49f5b674c Nick Terrell 2020-09-11  744                                                        dctx->workspace, sizeof(dctx->workspace),
2aa14b1ab2c41a Nick Terrell 2022-10-17  745                                                        ZSTD_DCtx_get_bmi2(dctx));
e0c1b49f5b674c Nick Terrell 2020-09-11  746              RETURN_ERROR_IF(ZSTD_isError(llhSize), corruption_detected, "ZSTD_buildSeqTable failed");
e0c1b49f5b674c Nick Terrell 2020-09-11  747              ip += llhSize;
e0c1b49f5b674c Nick Terrell 2020-09-11  748          }
e0c1b49f5b674c Nick Terrell 2020-09-11  749  
e0c1b49f5b674c Nick Terrell 2020-09-11  750          {   size_t const ofhSize = ZSTD_buildSeqTable(dctx->entropy.OFTable, &dctx->OFTptr,
e0c1b49f5b674c Nick Terrell 2020-09-11  751                                                        OFtype, MaxOff, OffFSELog,
e0c1b49f5b674c Nick Terrell 2020-09-11  752                                                        ip, iend-ip,
e0c1b49f5b674c Nick Terrell 2020-09-11  753                                                        OF_base, OF_bits,
e0c1b49f5b674c Nick Terrell 2020-09-11  754                                                        OF_defaultDTable, dctx->fseEntropy,
e0c1b49f5b674c Nick Terrell 2020-09-11  755                                                        dctx->ddictIsCold, nbSeq,
e0c1b49f5b674c Nick Terrell 2020-09-11  756                                                        dctx->workspace, sizeof(dctx->workspace),
2aa14b1ab2c41a Nick Terrell 2022-10-17  757                                                        ZSTD_DCtx_get_bmi2(dctx));
e0c1b49f5b674c Nick Terrell 2020-09-11  758              RETURN_ERROR_IF(ZSTD_isError(ofhSize), corruption_detected, "ZSTD_buildSeqTable failed");
e0c1b49f5b674c Nick Terrell 2020-09-11  759              ip += ofhSize;
e0c1b49f5b674c Nick Terrell 2020-09-11  760          }
e0c1b49f5b674c Nick Terrell 2020-09-11  761  
e0c1b49f5b674c Nick Terrell 2020-09-11  762          {   size_t const mlhSize = ZSTD_buildSeqTable(dctx->entropy.MLTable, &dctx->MLTptr,
e0c1b49f5b674c Nick Terrell 2020-09-11  763                                                        MLtype, MaxML, MLFSELog,
e0c1b49f5b674c Nick Terrell 2020-09-11  764                                                        ip, iend-ip,
e0c1b49f5b674c Nick Terrell 2020-09-11  765                                                        ML_base, ML_bits,
e0c1b49f5b674c Nick Terrell 2020-09-11  766                                                        ML_defaultDTable, dctx->fseEntropy,
e0c1b49f5b674c Nick Terrell 2020-09-11  767                                                        dctx->ddictIsCold, nbSeq,
e0c1b49f5b674c Nick Terrell 2020-09-11  768                                                        dctx->workspace, sizeof(dctx->workspace),
2aa14b1ab2c41a Nick Terrell 2022-10-17  769                                                        ZSTD_DCtx_get_bmi2(dctx));
e0c1b49f5b674c Nick Terrell 2020-09-11  770              RETURN_ERROR_IF(ZSTD_isError(mlhSize), corruption_detected, "ZSTD_buildSeqTable failed");
e0c1b49f5b674c Nick Terrell 2020-09-11  771              ip += mlhSize;
e0c1b49f5b674c Nick Terrell 2020-09-11  772          }
e0c1b49f5b674c Nick Terrell 2020-09-11  773      }
e0c1b49f5b674c Nick Terrell 2020-09-11  774  
e0c1b49f5b674c Nick Terrell 2020-09-11  775      return ip-istart;
e0c1b49f5b674c Nick Terrell 2020-09-11 @776  }
e0c1b49f5b674c Nick Terrell 2020-09-11  777  
e0c1b49f5b674c Nick Terrell 2020-09-11  778  
e0c1b49f5b674c Nick Terrell 2020-09-11  779  typedef struct {
e0c1b49f5b674c Nick Terrell 2020-09-11  780      size_t litLength;
e0c1b49f5b674c Nick Terrell 2020-09-11  781      size_t matchLength;
e0c1b49f5b674c Nick Terrell 2020-09-11  782      size_t offset;
e0c1b49f5b674c Nick Terrell 2020-09-11  783  } seq_t;
e0c1b49f5b674c Nick Terrell 2020-09-11  784  
e0c1b49f5b674c Nick Terrell 2020-09-11  785  typedef struct {
e0c1b49f5b674c Nick Terrell 2020-09-11  786      size_t state;
e0c1b49f5b674c Nick Terrell 2020-09-11  787      const ZSTD_seqSymbol* table;
e0c1b49f5b674c Nick Terrell 2020-09-11  788  } ZSTD_fseState;
e0c1b49f5b674c Nick Terrell 2020-09-11  789  
e0c1b49f5b674c Nick Terrell 2020-09-11  790  typedef struct {
e0c1b49f5b674c Nick Terrell 2020-09-11  791      BIT_DStream_t DStream;
e0c1b49f5b674c Nick Terrell 2020-09-11  792      ZSTD_fseState stateLL;
e0c1b49f5b674c Nick Terrell 2020-09-11  793      ZSTD_fseState stateOffb;
e0c1b49f5b674c Nick Terrell 2020-09-11  794      ZSTD_fseState stateML;
e0c1b49f5b674c Nick Terrell 2020-09-11  795      size_t prevOffset[ZSTD_REP_NUM];
e0c1b49f5b674c Nick Terrell 2020-09-11  796  } seqState_t;
e0c1b49f5b674c Nick Terrell 2020-09-11  797  
e0c1b49f5b674c Nick Terrell 2020-09-11  798  /*! ZSTD_overlapCopy8() :
e0c1b49f5b674c Nick Terrell 2020-09-11  799   *  Copies 8 bytes from ip to op and updates op and ip where ip <= op.
e0c1b49f5b674c Nick Terrell 2020-09-11  800   *  If the offset is < 8 then the offset is spread to at least 8 bytes.
e0c1b49f5b674c Nick Terrell 2020-09-11  801   *
e0c1b49f5b674c Nick Terrell 2020-09-11  802   *  Precondition: *ip <= *op
e0c1b49f5b674c Nick Terrell 2020-09-11  803   *  Postcondition: *op - *op >= 8
e0c1b49f5b674c Nick Terrell 2020-09-11  804   */
e0c1b49f5b674c Nick Terrell 2020-09-11  805  HINT_INLINE void ZSTD_overlapCopy8(BYTE** op, BYTE const** ip, size_t offset) {
e0c1b49f5b674c Nick Terrell 2020-09-11  806      assert(*ip <= *op);
e0c1b49f5b674c Nick Terrell 2020-09-11  807      if (offset < 8) {
e0c1b49f5b674c Nick Terrell 2020-09-11  808          /* close range match, overlap */
e0c1b49f5b674c Nick Terrell 2020-09-11  809          static const U32 dec32table[] = { 0, 1, 2, 1, 4, 4, 4, 4 };   /* added */
e0c1b49f5b674c Nick Terrell 2020-09-11  810          static const int dec64table[] = { 8, 8, 8, 7, 8, 9,10,11 };   /* subtracted */
e0c1b49f5b674c Nick Terrell 2020-09-11  811          int const sub2 = dec64table[offset];
e0c1b49f5b674c Nick Terrell 2020-09-11  812          (*op)[0] = (*ip)[0];
e0c1b49f5b674c Nick Terrell 2020-09-11  813          (*op)[1] = (*ip)[1];
e0c1b49f5b674c Nick Terrell 2020-09-11  814          (*op)[2] = (*ip)[2];
e0c1b49f5b674c Nick Terrell 2020-09-11  815          (*op)[3] = (*ip)[3];
e0c1b49f5b674c Nick Terrell 2020-09-11  816          *ip += dec32table[offset];
e0c1b49f5b674c Nick Terrell 2020-09-11  817          ZSTD_copy4(*op+4, *ip);
e0c1b49f5b674c Nick Terrell 2020-09-11  818          *ip -= sub2;
e0c1b49f5b674c Nick Terrell 2020-09-11  819      } else {
e0c1b49f5b674c Nick Terrell 2020-09-11  820          ZSTD_copy8(*op, *ip);
e0c1b49f5b674c Nick Terrell 2020-09-11  821      }
e0c1b49f5b674c Nick Terrell 2020-09-11  822      *ip += 8;
e0c1b49f5b674c Nick Terrell 2020-09-11  823      *op += 8;
e0c1b49f5b674c Nick Terrell 2020-09-11  824      assert(*op - *ip >= 8);
e0c1b49f5b674c Nick Terrell 2020-09-11  825  }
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
2aa14b1ab2c41a Nick Terrell 2022-10-17  875  /* ZSTD_safecopyDstBeforeSrc():
2aa14b1ab2c41a Nick Terrell 2022-10-17  876   * This version allows overlap with dst before src, or handles the non-overlap case with dst after src
2aa14b1ab2c41a Nick Terrell 2022-10-17  877   * Kept separate from more common ZSTD_safecopy case to avoid performance impact to the safecopy common case */
65d1f5507ed2c7 Nick Terrell 2025-03-08 @878  static void ZSTD_safecopyDstBeforeSrc(BYTE* op, const BYTE* ip, ptrdiff_t length) {
2aa14b1ab2c41a Nick Terrell 2022-10-17  879      ptrdiff_t const diff = op - ip;
2aa14b1ab2c41a Nick Terrell 2022-10-17  880      BYTE* const oend = op + length;
2aa14b1ab2c41a Nick Terrell 2022-10-17  881  
2aa14b1ab2c41a Nick Terrell 2022-10-17  882      if (length < 8 || diff > -8) {
2aa14b1ab2c41a Nick Terrell 2022-10-17  883          /* Handle short lengths, close overlaps, and dst not before src. */
2aa14b1ab2c41a Nick Terrell 2022-10-17  884          while (op < oend) *op++ = *ip++;
2aa14b1ab2c41a Nick Terrell 2022-10-17  885          return;
2aa14b1ab2c41a Nick Terrell 2022-10-17  886      }
2aa14b1ab2c41a Nick Terrell 2022-10-17  887  
2aa14b1ab2c41a Nick Terrell 2022-10-17  888      if (op <= oend - WILDCOPY_OVERLENGTH && diff < -WILDCOPY_VECLEN) {
2aa14b1ab2c41a Nick Terrell 2022-10-17  889          ZSTD_wildcopy(op, ip, oend - WILDCOPY_OVERLENGTH - op, ZSTD_no_overlap);
2aa14b1ab2c41a Nick Terrell 2022-10-17  890          ip += oend - WILDCOPY_OVERLENGTH - op;
2aa14b1ab2c41a Nick Terrell 2022-10-17  891          op += oend - WILDCOPY_OVERLENGTH - op;
2aa14b1ab2c41a Nick Terrell 2022-10-17  892      }
2aa14b1ab2c41a Nick Terrell 2022-10-17  893  
2aa14b1ab2c41a Nick Terrell 2022-10-17  894      /* Handle the leftovers. */
2aa14b1ab2c41a Nick Terrell 2022-10-17  895      while (op < oend) *op++ = *ip++;
2aa14b1ab2c41a Nick Terrell 2022-10-17 @896  }
2aa14b1ab2c41a Nick Terrell 2022-10-17  897  
e0c1b49f5b674c Nick Terrell 2020-09-11  898  /* ZSTD_execSequenceEnd():
e0c1b49f5b674c Nick Terrell 2020-09-11  899   * This version handles cases that are near the end of the output buffer. It requires
e0c1b49f5b674c Nick Terrell 2020-09-11  900   * more careful checks to make sure there is no overflow. By separating out these hard
e0c1b49f5b674c Nick Terrell 2020-09-11  901   * and unlikely cases, we can speed up the common cases.
e0c1b49f5b674c Nick Terrell 2020-09-11  902   *
e0c1b49f5b674c Nick Terrell 2020-09-11  903   * NOTE: This function needs to be fast for a single long sequence, but doesn't need
e0c1b49f5b674c Nick Terrell 2020-09-11  904   * to be optimized for many small sequences, since those fall into ZSTD_execSequence().
e0c1b49f5b674c Nick Terrell 2020-09-11  905   */
e0c1b49f5b674c Nick Terrell 2020-09-11  906  FORCE_NOINLINE
65d1f5507ed2c7 Nick Terrell 2025-03-08  907  ZSTD_ALLOW_POINTER_OVERFLOW_ATTR
e0c1b49f5b674c Nick Terrell 2020-09-11  908  size_t ZSTD_execSequenceEnd(BYTE* op,
e0c1b49f5b674c Nick Terrell 2020-09-11  909      BYTE* const oend, seq_t sequence,
e0c1b49f5b674c Nick Terrell 2020-09-11  910      const BYTE** litPtr, const BYTE* const litLimit,
e0c1b49f5b674c Nick Terrell 2020-09-11  911      const BYTE* const prefixStart, const BYTE* const virtualStart, const BYTE* const dictEnd)
e0c1b49f5b674c Nick Terrell 2020-09-11 @912  {
e0c1b49f5b674c Nick Terrell 2020-09-11  913      BYTE* const oLitEnd = op + sequence.litLength;
e0c1b49f5b674c Nick Terrell 2020-09-11  914      size_t const sequenceLength = sequence.litLength + sequence.matchLength;
e0c1b49f5b674c Nick Terrell 2020-09-11  915      const BYTE* const iLitEnd = *litPtr + sequence.litLength;
e0c1b49f5b674c Nick Terrell 2020-09-11  916      const BYTE* match = oLitEnd - sequence.offset;
e0c1b49f5b674c Nick Terrell 2020-09-11  917      BYTE* const oend_w = oend - WILDCOPY_OVERLENGTH;
e0c1b49f5b674c Nick Terrell 2020-09-11  918  
e0c1b49f5b674c Nick Terrell 2020-09-11  919      /* bounds checks : careful of address space overflow in 32-bit mode */
e0c1b49f5b674c Nick Terrell 2020-09-11  920      RETURN_ERROR_IF(sequenceLength > (size_t)(oend - op), dstSize_tooSmall, "last match must fit within dstBuffer");
e0c1b49f5b674c Nick Terrell 2020-09-11  921      RETURN_ERROR_IF(sequence.litLength > (size_t)(litLimit - *litPtr), corruption_detected, "try to read beyond literal buffer");
e0c1b49f5b674c Nick Terrell 2020-09-11  922      assert(op < op + sequenceLength);
e0c1b49f5b674c Nick Terrell 2020-09-11  923      assert(oLitEnd < op + sequenceLength);
e0c1b49f5b674c Nick Terrell 2020-09-11  924  
e0c1b49f5b674c Nick Terrell 2020-09-11  925      /* copy literals */
e0c1b49f5b674c Nick Terrell 2020-09-11  926      ZSTD_safecopy(op, oend_w, *litPtr, sequence.litLength, ZSTD_no_overlap);
e0c1b49f5b674c Nick Terrell 2020-09-11  927      op = oLitEnd;
e0c1b49f5b674c Nick Terrell 2020-09-11  928      *litPtr = iLitEnd;
e0c1b49f5b674c Nick Terrell 2020-09-11  929  
e0c1b49f5b674c Nick Terrell 2020-09-11  930      /* copy Match */
e0c1b49f5b674c Nick Terrell 2020-09-11  931      if (sequence.offset > (size_t)(oLitEnd - prefixStart)) {
e0c1b49f5b674c Nick Terrell 2020-09-11  932          /* offset beyond prefix */
e0c1b49f5b674c Nick Terrell 2020-09-11  933          RETURN_ERROR_IF(sequence.offset > (size_t)(oLitEnd - virtualStart), corruption_detected, "");
e0c1b49f5b674c Nick Terrell 2020-09-11  934          match = dictEnd - (prefixStart - match);
e0c1b49f5b674c Nick Terrell 2020-09-11  935          if (match + sequence.matchLength <= dictEnd) {
e0c1b49f5b674c Nick Terrell 2020-09-11  936              ZSTD_memmove(oLitEnd, match, sequence.matchLength);
e0c1b49f5b674c Nick Terrell 2020-09-11  937              return sequenceLength;
e0c1b49f5b674c Nick Terrell 2020-09-11  938          }
e0c1b49f5b674c Nick Terrell 2020-09-11  939          /* span extDict & currentPrefixSegment */
e0c1b49f5b674c Nick Terrell 2020-09-11  940          {   size_t const length1 = dictEnd - match;
e0c1b49f5b674c Nick Terrell 2020-09-11  941          ZSTD_memmove(oLitEnd, match, length1);
e0c1b49f5b674c Nick Terrell 2020-09-11  942          op = oLitEnd + length1;
e0c1b49f5b674c Nick Terrell 2020-09-11  943          sequence.matchLength -= length1;
e0c1b49f5b674c Nick Terrell 2020-09-11  944          match = prefixStart;
2aa14b1ab2c41a Nick Terrell 2022-10-17  945          }
2aa14b1ab2c41a Nick Terrell 2022-10-17  946      }
2aa14b1ab2c41a Nick Terrell 2022-10-17  947      ZSTD_safecopy(op, oend_w, match, sequence.matchLength, ZSTD_overlap_src_before_dst);
2aa14b1ab2c41a Nick Terrell 2022-10-17  948      return sequenceLength;
2aa14b1ab2c41a Nick Terrell 2022-10-17 @949  }
2aa14b1ab2c41a Nick Terrell 2022-10-17  950  
2aa14b1ab2c41a Nick Terrell 2022-10-17  951  /* ZSTD_execSequenceEndSplitLitBuffer():
2aa14b1ab2c41a Nick Terrell 2022-10-17  952   * This version is intended to be used during instances where the litBuffer is still split.  It is kept separate to avoid performance impact for the good case.
2aa14b1ab2c41a Nick Terrell 2022-10-17  953   */
2aa14b1ab2c41a Nick Terrell 2022-10-17  954  FORCE_NOINLINE
65d1f5507ed2c7 Nick Terrell 2025-03-08  955  ZSTD_ALLOW_POINTER_OVERFLOW_ATTR
2aa14b1ab2c41a Nick Terrell 2022-10-17  956  size_t ZSTD_execSequenceEndSplitLitBuffer(BYTE* op,
2aa14b1ab2c41a Nick Terrell 2022-10-17  957      BYTE* const oend, const BYTE* const oend_w, seq_t sequence,
2aa14b1ab2c41a Nick Terrell 2022-10-17  958      const BYTE** litPtr, const BYTE* const litLimit,
2aa14b1ab2c41a Nick Terrell 2022-10-17  959      const BYTE* const prefixStart, const BYTE* const virtualStart, const BYTE* const dictEnd)
2aa14b1ab2c41a Nick Terrell 2022-10-17 @960  {
2aa14b1ab2c41a Nick Terrell 2022-10-17  961      BYTE* const oLitEnd = op + sequence.litLength;
2aa14b1ab2c41a Nick Terrell 2022-10-17  962      size_t const sequenceLength = sequence.litLength + sequence.matchLength;
2aa14b1ab2c41a Nick Terrell 2022-10-17  963      const BYTE* const iLitEnd = *litPtr + sequence.litLength;
2aa14b1ab2c41a Nick Terrell 2022-10-17  964      const BYTE* match = oLitEnd - sequence.offset;
2aa14b1ab2c41a Nick Terrell 2022-10-17  965  
2aa14b1ab2c41a Nick Terrell 2022-10-17  966  
2aa14b1ab2c41a Nick Terrell 2022-10-17  967      /* bounds checks : careful of address space overflow in 32-bit mode */
2aa14b1ab2c41a Nick Terrell 2022-10-17  968      RETURN_ERROR_IF(sequenceLength > (size_t)(oend - op), dstSize_tooSmall, "last match must fit within dstBuffer");
2aa14b1ab2c41a Nick Terrell 2022-10-17  969      RETURN_ERROR_IF(sequence.litLength > (size_t)(litLimit - *litPtr), corruption_detected, "try to read beyond literal buffer");
2aa14b1ab2c41a Nick Terrell 2022-10-17  970      assert(op < op + sequenceLength);
2aa14b1ab2c41a Nick Terrell 2022-10-17  971      assert(oLitEnd < op + sequenceLength);
2aa14b1ab2c41a Nick Terrell 2022-10-17  972  
2aa14b1ab2c41a Nick Terrell 2022-10-17  973      /* copy literals */
2aa14b1ab2c41a Nick Terrell 2022-10-17  974      RETURN_ERROR_IF(op > *litPtr && op < *litPtr + sequence.litLength, dstSize_tooSmall, "output should not catch up to and overwrite literal buffer");
2aa14b1ab2c41a Nick Terrell 2022-10-17  975      ZSTD_safecopyDstBeforeSrc(op, *litPtr, sequence.litLength);
2aa14b1ab2c41a Nick Terrell 2022-10-17  976      op = oLitEnd;
2aa14b1ab2c41a Nick Terrell 2022-10-17  977      *litPtr = iLitEnd;
2aa14b1ab2c41a Nick Terrell 2022-10-17  978  
2aa14b1ab2c41a Nick Terrell 2022-10-17  979      /* copy Match */
2aa14b1ab2c41a Nick Terrell 2022-10-17  980      if (sequence.offset > (size_t)(oLitEnd - prefixStart)) {
2aa14b1ab2c41a Nick Terrell 2022-10-17  981          /* offset beyond prefix */
2aa14b1ab2c41a Nick Terrell 2022-10-17  982          RETURN_ERROR_IF(sequence.offset > (size_t)(oLitEnd - virtualStart), corruption_detected, "");
2aa14b1ab2c41a Nick Terrell 2022-10-17  983          match = dictEnd - (prefixStart - match);
2aa14b1ab2c41a Nick Terrell 2022-10-17  984          if (match + sequence.matchLength <= dictEnd) {
2aa14b1ab2c41a Nick Terrell 2022-10-17  985              ZSTD_memmove(oLitEnd, match, sequence.matchLength);
2aa14b1ab2c41a Nick Terrell 2022-10-17  986              return sequenceLength;
2aa14b1ab2c41a Nick Terrell 2022-10-17  987          }
2aa14b1ab2c41a Nick Terrell 2022-10-17  988          /* span extDict & currentPrefixSegment */
2aa14b1ab2c41a Nick Terrell 2022-10-17  989          {   size_t const length1 = dictEnd - match;
2aa14b1ab2c41a Nick Terrell 2022-10-17  990          ZSTD_memmove(oLitEnd, match, length1);
2aa14b1ab2c41a Nick Terrell 2022-10-17  991          op = oLitEnd + length1;
2aa14b1ab2c41a Nick Terrell 2022-10-17  992          sequence.matchLength -= length1;
2aa14b1ab2c41a Nick Terrell 2022-10-17  993          match = prefixStart;
2aa14b1ab2c41a Nick Terrell 2022-10-17  994          }
2aa14b1ab2c41a Nick Terrell 2022-10-17  995      }
e0c1b49f5b674c Nick Terrell 2020-09-11  996      ZSTD_safecopy(op, oend_w, match, sequence.matchLength, ZSTD_overlap_src_before_dst);
e0c1b49f5b674c Nick Terrell 2020-09-11  997      return sequenceLength;
e0c1b49f5b674c Nick Terrell 2020-09-11 @998  }
e0c1b49f5b674c Nick Terrell 2020-09-11  999  

:::::: The code at line 878 was first introduced by commit
:::::: 65d1f5507ed2c78c64fce40e44e5574a9419eb09 zstd: Import upstream v1.5.7

:::::: TO: Nick Terrell <terrelln@meta.com>
:::::: CC: Nick Terrell <terrelln@meta.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
