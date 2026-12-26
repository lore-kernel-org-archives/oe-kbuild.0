Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798279973;
	b=X6AwDnYcyMFjV62AOVSIha5T5543cI2V6/x738Bo5mkqweiyYCJb290a7am3umIuytij
	 /PUHlaAQS8WjyCGCZlRK4QvJQ42zmb3HJ7SGUwYOEBH/gx5fmJhmS5mAZcwh34IzuXTFe
	 h4h2ctUBlHWd0CQ7sV5cp993ZCP5Jhlc+JfntznLj8hu1jS3Z6UygpBlFWbw0e09WY9hK
	 cUcFDQa4RqLsF0NrqUCxYGlGZyYh9eriaM8O0h5Ypbz6TRS33hIGyYGdAXtZSMVAxlZv2
	 GPEZ5yhE8nK4l3xfxSt/hF0iAZbjOZOKokqv6lTZ7yI/LmkHR1qPdNC2QsQs3417QEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798279973;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=BIYM/R4XmlOIYMqw74CcLWrGB6FjzSH52atE4ivEoyk=;
	b=B8hbWBAeS6ir90gukZD6Ct//uCXSOs5QvTidOxSwHBYTVKQ0gaB2EbVhj/SUBLRXVqNu
	 QAbdQ3Y4VOXwYp/x3/bAxZKGtBPTZpVvNTNPtKB94cYAx04iBNC9ObeCOcn4L7puxGGM6
	 TopqkXbjT0jbMaB8A95dRpZKAIseD/fmBWSSWHgIlK5upt2r5qAIsYnpXBWoRQilMkPjk
	 5fJDj7qEkW5+bx2PjmJiwbViiZAs+2c3x7ibwjpMYZo8aCCPvMx0FUU6CL2fxiQV5qP78
	 CW1Clwcy9thMAR+6Zc+rifvvGQHK5BybphaJ+5PZ+dycMeAUasa9aqquE9rncmxE92g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OoWO3cdv;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C158606A31A
	for <oe-kbuild@lists.linux.dev>; Sat, 26 Dec 2026 10:12:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C158606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OoWO3cdv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798279973; x=1829815973;
  h=date:from:to:cc:subject:message-id;
  bh=BIYM/R4XmlOIYMqw74CcLWrGB6FjzSH52atE4ivEoyk=;
  b=OoWO3cdvMu12xAlAjxBEC36cXHQv8T4Rf0Wr5gQhvcxpDy0lScbvHn3G
   N59TJW1lEfhSNLyw6Dql7Fau2IvVeznDPdAFNdi3PvifIJYq3pLCoe6Am
   370Gj8MzdcTOzJha34hUj07xDEsPNbMLc6buzajVJKlOCIRCbe50isTTQ
   znGd51H19Ve3mejlqOytXC/Z7rhnNeXNEIBxfj6kso9y15OT18kG2sH9Q
   PWHmTsqcvp+0qqj6UlSnyKF9kVaYQJJ1bQsclVv5G7fFM9cabQcM+JoQZ
   bGLxlSliTfvBtjkiLkeSIdmuLYs///PUsNjhE0RUgDLyKpNVMUq+nGqSf
   g==;
X-CSE-ConnectionGUID: 0XowwAdNTD6OTIttjhybMQ==
X-CSE-MsgGUID: 23/fiM9ATfafSdClZVjwvQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="6912002"
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="6912002"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 26 Dec 2026 02:12:52 -0800
X-CSE-ConnectionGUID: SVWMp3RWTruqpt2WXAQExA==
X-CSE-MsgGUID: IH5wgNRQTtuSLLSlV0eyLg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,128,1794902400"; 
   d="scan'208";a="16500877"
Received: from lkp-server01.sh.intel.com (HELO b8d787386343) ([10.239.97.150])
  by fmviesa002.fm.intel.com with ESMTP; 26 Dec 2026 02:12:50 -0800
Received: from kbuild by b8d787386343 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xhOlc-00000000Bxr-2HO3;
	Sat, 26 Dec 2026 10:12:48 +0000
Date: Sat, 26 Dec 2026 18:12:19 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [android-common:android15-6.6-2025-09]
 include/linux/fortify-string.h:57:33: warning: '__builtin_memcpy' specified
 bound between 2147483648 and 4294967295 exceeds maximum object size
 2147483647
Message-ID: <20261226180319.RFOTog4S-lkp@intel.com>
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
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android15-6.6-2025-09
head:   cd4aa6756e42fedf2115f970bcf2541974830df9
commit: 6d4ab2e97dcfbcd748ae71761a9d8e5e41cc732c extrawarn: enable format and stringop overflow warnings in W=1
date:   3 years, 4 months ago
:::::: branch date: 3 days ago
:::::: commit date: 3 years, 4 months ago
config: arm-allyesconfig (https://download.01.org/0day-ci/archive/20261226/20261226180319.RFOTog4S-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261226/20261226180319.RFOTog4S-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 6d4ab2e97dcf ("extrawarn: enable format and stringop overflow warnings in W=1")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261226180319.RFOTog4S-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from include/linux/string.h:254,
                    from include/linux/bitmap.h:11,
                    from include/linux/cpumask.h:12,
                    from include/linux/smp.h:13,
                    from include/linux/percpu.h:7,
                    from include/linux/context_tracking_state.h:5,
                    from include/linux/hardirq.h:5,
                    from arch/arm/include/asm/simd.h:3,
                    from arch/arm/crypto/aes-neonbs-glue.c:9:
   arch/arm/crypto/aes-neonbs-glue.c: In function 'ctr_encrypt':
>> include/linux/fortify-string.h:57:33: warning: '__builtin_memcpy' specified bound between 2147483648 and 4294967295 exceeds maximum object size 2147483647 [-Wstringop-overflow=]
      57 | #define __underlying_memcpy     __builtin_memcpy
         |                                 ^
   include/linux/fortify-string.h:648:9: note: in expansion of macro '__underlying_memcpy'
     648 |         __underlying_##op(p, q, __fortify_size);                        \
         |         ^~~~~~~~~~~~~
   include/linux/fortify-string.h:693:26: note: in expansion of macro '__fortify_memcpy_chk'
     693 | #define memcpy(p, q, s)  __fortify_memcpy_chk(p, q, s,                  \
         |                          ^~~~~~~~~~~~~~~~~~~~
   arch/arm/crypto/aes-neonbs-glue.c:251:37: note: in expansion of macro 'memcpy'
     251 |                         src = dst = memcpy(buf + sizeof(buf) - bytes,
         |                                     ^~~~~~
   arch/arm/crypto/aes-neonbs-glue.c:257:17: warning: 'aesbs_ctr_encrypt' accessing 1 byte in a region of size 0 [-Wstringop-overflow=]
     257 |                 aesbs_ctr_encrypt(dst, src, ctx->rk, ctx->rounds, bytes, walk.iv);
         |                 ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   arch/arm/crypto/aes-neonbs-glue.c:257:17: note: referencing argument 1 of type 'u8[0]' {aka 'unsigned char[]'}
   arch/arm/crypto/aes-neonbs-glue.c:257:17: warning: 'aesbs_ctr_encrypt' reading 1 byte from a region of size 0 [-Wstringop-overread]
   arch/arm/crypto/aes-neonbs-glue.c:257:17: note: referencing argument 2 of type 'const u8[0]' {aka 'const unsigned char[]'}
   arch/arm/crypto/aes-neonbs-glue.c:257:17: note: referencing argument 3 of type 'const u8[0]' {aka 'const unsigned char[]'}
   arch/arm/crypto/aes-neonbs-glue.c:257:17: note: referencing argument 6 of type 'u8[0]' {aka 'unsigned char[]'}
   arch/arm/crypto/aes-neonbs-glue.c:39:17: note: in a call to function 'aesbs_ctr_encrypt'
      39 | asmlinkage void aesbs_ctr_encrypt(u8 out[], u8 const in[], u8 const rk[],
         |                 ^~~~~~~~~~~~~~~~~
--
   In file included from include/linux/string.h:254,
                    from include/linux/bitmap.h:11,
                    from include/linux/cpumask.h:12,
                    from include/linux/smp.h:13,
                    from include/linux/lockdep.h:14,
                    from include/linux/spinlock.h:63,
                    from include/linux/wait.h:9,
                    from include/linux/wait_bit.h:8,
                    from include/linux/fs.h:6,
                    from include/linux/highmem.h:5,
                    from include/linux/bvec.h:10,
                    from include/linux/skbuff.h:17,
                    from include/linux/if_ether.h:19,
                    from include/net/mac80211.h:18,
                    from drivers/net/wireless/ath/ath10k/mac.h:10,
                    from drivers/net/wireless/ath/ath10k/wow.c:7:
   drivers/net/wireless/ath/ath10k/wow.c: In function 'ath10k_wow_convert_8023_to_80211':
>> include/linux/fortify-string.h:57:33: warning: '__builtin_memcpy' writing 15 or more bytes into a region of size 14 overflows the destination [-Wstringop-overflow=]
      57 | #define __underlying_memcpy     __builtin_memcpy
         |                                 ^
   include/linux/fortify-string.h:648:9: note: in expansion of macro '__underlying_memcpy'
     648 |         __underlying_##op(p, q, __fortify_size);                        \
         |         ^~~~~~~~~~~~~
   include/linux/fortify-string.h:693:26: note: in expansion of macro '__fortify_memcpy_chk'
     693 | #define memcpy(p, q, s)  __fortify_memcpy_chk(p, q, s,                  \
         |                          ^~~~~~~~~~~~~~~~~~~~
   drivers/net/wireless/ath/ath10k/wow.c:105:9: note: in expansion of macro 'memcpy'
     105 |         memcpy(hdr_8023_pattern + old->pkt_offset,
         |         ^~~~~~
   drivers/net/wireless/ath/ath10k/wow.c:83:12: note: destination object 'hdr_8023_pattern' of size 14
      83 |         u8 hdr_8023_pattern[ETH_HLEN] = {};
         |            ^~~~~~~~~~~~~~~~


vim +/__builtin_memcpy +57 include/linux/fortify-string.h

78a498c3a227f2a Alexander Potapenko 2022-10-24  46  
78a498c3a227f2a Alexander Potapenko 2022-10-24  47  #if defined(__SANITIZE_MEMORY__)
78a498c3a227f2a Alexander Potapenko 2022-10-24  48  /*
78a498c3a227f2a Alexander Potapenko 2022-10-24  49   * For KMSAN builds all memcpy/memset/memmove calls should be replaced by the
78a498c3a227f2a Alexander Potapenko 2022-10-24  50   * corresponding __msan_XXX functions.
78a498c3a227f2a Alexander Potapenko 2022-10-24  51   */
78a498c3a227f2a Alexander Potapenko 2022-10-24  52  #include <linux/kmsan_string.h>
78a498c3a227f2a Alexander Potapenko 2022-10-24  53  #define __underlying_memcpy	__msan_memcpy
78a498c3a227f2a Alexander Potapenko 2022-10-24  54  #define __underlying_memmove	__msan_memmove
78a498c3a227f2a Alexander Potapenko 2022-10-24  55  #define __underlying_memset	__msan_memset
78a498c3a227f2a Alexander Potapenko 2022-10-24  56  #else
a28a6e860c6cf23 Francis Laniel      2021-02-25 @57  #define __underlying_memcpy	__builtin_memcpy
a28a6e860c6cf23 Francis Laniel      2021-02-25  58  #define __underlying_memmove	__builtin_memmove
a28a6e860c6cf23 Francis Laniel      2021-02-25  59  #define __underlying_memset	__builtin_memset
78a498c3a227f2a Alexander Potapenko 2022-10-24  60  #endif
78a498c3a227f2a Alexander Potapenko 2022-10-24  61  

:::::: The code at line 57 was first introduced by commit
:::::: a28a6e860c6cf231cf3c5171c75c342adcd00406 string.h: move fortified functions definitions in a dedicated header.

:::::: TO: Francis Laniel <laniel_francis@privacyrequired.com>
:::::: CC: Linus Torvalds <torvalds@linux-foundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
