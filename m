Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797125717;
	b=ouHJxu3LdZ7hZx/+2GpY7bawZkth/Ru3S1wACHl4UAC3fBIu2Uo5Bakr45mvBMu5tw++
	 jI2wHmMBIQHIpr6nxCKABEHH2LjdDTLEsba9zb+ldf4pPMkIKuhji+SxbIeb1AaC0nTbN
	 kpqpSvta2sd02o+lPDUkLXR83TQtCiHLBSfKHcFzX365OykXMxFbXk39l1ZjgVstStsFL
	 s84caDx9eSLMdNhKQ8adnVPBPG67K0jHx4kgt+o9I8OENzRGvNqVKUnuLL2P1fjnLBxYY
	 hiud5j1zUKBR6DMmG9RtY9F1huDneOpLKgXMICIj4TMzzcy1GC7NMjfn80XM++OAPhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797125717;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=23EppS3+nS5VJ5CW7L6wLlqut9VheBtGLViBkZlp0eM=;
	b=qEQ5SwVfaD1YGKFJAtjd6ncguyGAZGorh8b5wdfkpCXz+bFHjyezX48SnJuidP11+2YO
	 AJtqmcnjb3hvQzE/gYYDE5gFhfFBfXtaKkUq3Okzz56hC4rhiKRHL8uzsq7nlboF66G78
	 Sv09lON4uFGNWE4rL7N0ym6k0GrIkqvfx7nvPasJzoxarOC/lIqt562mK4NaXTCyeuecG
	 4lCCy6ASjipEQveZ8wzRU7a9XY3yOj2z1izrUx+4WiMragYuPdiyoKt5YHVvFJ+lCgVZC
	 aXa0U0ER6QUObdEN5ov7Y5F+MyuCx2DHffJ0XgL5Jf9tEZU60ko4p0LaayctZRNVlbQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fFxwJIMK;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F2CA606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 13 Dec 2026 01:35:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F2CA606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fFxwJIMK
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797125716; x=1828661716;
  h=date:from:to:cc:subject:message-id;
  bh=23EppS3+nS5VJ5CW7L6wLlqut9VheBtGLViBkZlp0eM=;
  b=fFxwJIMKISOiuVlVMmpXssqA5FSIuwpQCSTCgGpt91mBmJF/5rEbVddS
   kbPOkaX6okK5AT1T333JdZgySd1VzakdFpnc6VIq9aWrIibrND0LH49jD
   GQvggmQHgOmAYxZoMRSVizoynPKBMpiZly7096F15MvGKyIRykwM+jy47
   R5IMK69nZhgWy7vU5aH5lhr57L2d1w53ig/o7THAHT/ea60w4lmwrrfeZ
   M/NqFwCFIrqWGn4CB4zgFI72flBuaRFFYBxUZE9EuHAicEbYHrR0bKsRB
   eTWv2JC3zaVbx2iao3kXGH9Ilo/dSBPme8rt47T14x/W8Yq8gDDXPhiUh
   A==;
X-CSE-ConnectionGUID: N6E0wsNmRZm7DFXzOd+Wrg==
X-CSE-MsgGUID: BebszeO+R0mncavB2BNeKw==
X-IronPort-AV: E=McAfee;i="6800,10657,11994"; a="6105050"
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="6105050"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 12 Dec 2026 17:35:15 -0800
X-CSE-ConnectionGUID: aLXglLNHT/WJvMcLvShr8g==
X-CSE-MsgGUID: G3LDHbpySaudRoyMYtCuhQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,96,1794902400"; 
   d="scan'208";a="16450097"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 12 Dec 2026 17:35:15 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xcYUa-000000002IT-0GCs;
	Sun, 13 Dec 2026 01:35:12 +0000
Date: Sun, 13 Dec 2026 02:34:53 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 16538/20321]
 lib/crypto/sparc/aes.h:193:37: sparse: sparse: invalid initializer
Message-ID: <20261213022912.qMKWZi48-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: lib/crypto/sparc/aes.h:193:37: sparse: sparse: invalid initializer"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Eric Biggers <ebiggers@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   b9e6e52465c9671bf006314041a9f8fd5277f9b1
commit: 35099f6dcb56012bcb6b1a2c1b84af7a4b083962 [16538/20321] lib/crypto: sparc/aes: Add and use round key load helper
:::::: branch date: 34 hours ago
:::::: commit date: 5 days ago
config: sparc64-randconfig-r2303-20261212 (https://download.01.org/0day-ci/archive/20261213/20261213022912.qMKWZi48-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261213/20261213022912.qMKWZi48-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261213022912.qMKWZi48-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   lib/crypto/aes.c: note: in included file:
>> lib/crypto/sparc/aes.h:193:37: sparse: sparse: invalid initializer
>> lib/crypto/sparc/aes.h:193:37: sparse: sparse: invalid initializer

vim +193 lib/crypto/sparc/aes.h

35099f6dcb5601 Eric Biggers  2026-11-17  158  
290fa0470d6d6c Stian Halseth 2026-10-04  159  #if IS_ENABLED(CONFIG_CRYPTO_LIB_AES_XTS)
290fa0470d6d6c Stian Halseth 2026-10-04  160  void aes_sparc64_xts_encrypt_128(const u64 *key, const u64 *input, u64 *output,
290fa0470d6d6c Stian Halseth 2026-10-04  161  				 size_t len, u64 tweak[2]);
290fa0470d6d6c Stian Halseth 2026-10-04  162  void aes_sparc64_xts_encrypt_256(const u64 *key, const u64 *input, u64 *output,
290fa0470d6d6c Stian Halseth 2026-10-04  163  				 size_t len, u64 tweak[2]);
290fa0470d6d6c Stian Halseth 2026-10-04  164  void aes_sparc64_xts_decrypt_128(const u64 *key_end, const u64 *input,
290fa0470d6d6c Stian Halseth 2026-10-04  165  				 u64 *output, size_t len, u64 tweak[2]);
290fa0470d6d6c Stian Halseth 2026-10-04  166  void aes_sparc64_xts_decrypt_256(const u64 *key_end, const u64 *input,
290fa0470d6d6c Stian Halseth 2026-10-04  167  				 u64 *output, size_t len, u64 tweak[2]);
290fa0470d6d6c Stian Halseth 2026-10-04  168  
290fa0470d6d6c Stian Halseth 2026-10-04  169  /* len is always a positive multiple of AES_BLOCK_SIZE here. */
290fa0470d6d6c Stian Halseth 2026-10-04  170  static __always_inline bool
290fa0470d6d6c Stian Halseth 2026-10-04  171  aes_xts_crypt_sparc64(u8 *dst, const u8 *src, size_t len,
290fa0470d6d6c Stian Halseth 2026-10-04  172  		      u8 tweak[AES_BLOCK_SIZE],
290fa0470d6d6c Stian Halseth 2026-10-04  173  		      const struct aes_xts_key *key, bool cont, bool enc)
290fa0470d6d6c Stian Halseth 2026-10-04  174  {
290fa0470d6d6c Stian Halseth 2026-10-04  175  	const struct aes_key *k = &key->main_key;
290fa0470d6d6c Stian Halseth 2026-10-04  176  	const u64 *rk = k->k.sparc_rndkeys;
290fa0470d6d6c Stian Halseth 2026-10-04  177  	const u64 *rk_end = rk + 2 * (k->nrounds + 1);
290fa0470d6d6c Stian Halseth 2026-10-04  178  	const u64 *in = (const u64 *)src;
290fa0470d6d6c Stian Halseth 2026-10-04  179  	u64 *out = (u64 *)dst;
290fa0470d6d6c Stian Halseth 2026-10-04  180  	u64 t[2];
290fa0470d6d6c Stian Halseth 2026-10-04  181  
290fa0470d6d6c Stian Halseth 2026-10-04  182  	/* The assembly code has no AES-192 and needs 8-byte aligned data. */
290fa0470d6d6c Stian Halseth 2026-10-04  183  	if (!static_branch_likely(&have_aes_opcodes) ||
290fa0470d6d6c Stian Halseth 2026-10-04  184  	    k->len == AES_KEYSIZE_192 ||
290fa0470d6d6c Stian Halseth 2026-10-04  185  	    !IS_ALIGNED((uintptr_t)dst | (uintptr_t)src, 8))
290fa0470d6d6c Stian Halseth 2026-10-04  186  		return false;
290fa0470d6d6c Stian Halseth 2026-10-04  187  
290fa0470d6d6c Stian Halseth 2026-10-04  188  	if (cont)
290fa0470d6d6c Stian Halseth 2026-10-04  189  		memcpy(t, tweak, sizeof(t));
290fa0470d6d6c Stian Halseth 2026-10-04  190  	else
290fa0470d6d6c Stian Halseth 2026-10-04  191  		aes_encrypt_arch(&key->tweak_key, (u8 *)t, tweak);
290fa0470d6d6c Stian Halseth 2026-10-04  192  
35099f6dcb5601 Eric Biggers  2026-11-17 @193  	aes_sparc64_load_round_keys(k, enc);
290fa0470d6d6c Stian Halseth 2026-10-04  194  	if (enc) {
35099f6dcb5601 Eric Biggers  2026-11-17  195  		if (k->len == AES_KEYSIZE_128)
290fa0470d6d6c Stian Halseth 2026-10-04  196  			aes_sparc64_xts_encrypt_128(rk, in, out, len, t);
35099f6dcb5601 Eric Biggers  2026-11-17  197  		else
290fa0470d6d6c Stian Halseth 2026-10-04  198  			aes_sparc64_xts_encrypt_256(rk, in, out, len, t);
290fa0470d6d6c Stian Halseth 2026-10-04  199  	} else {
35099f6dcb5601 Eric Biggers  2026-11-17  200  		if (k->len == AES_KEYSIZE_128)
35099f6dcb5601 Eric Biggers  2026-11-17  201  			aes_sparc64_xts_decrypt_128(rk_end, in, out, len, t);
35099f6dcb5601 Eric Biggers  2026-11-17  202  		else
290fa0470d6d6c Stian Halseth 2026-10-04  203  			aes_sparc64_xts_decrypt_256(rk_end, in, out, len, t);
290fa0470d6d6c Stian Halseth 2026-10-04  204  	}
290fa0470d6d6c Stian Halseth 2026-10-04  205  	fprs_write(0);
290fa0470d6d6c Stian Halseth 2026-10-04  206  
290fa0470d6d6c Stian Halseth 2026-10-04  207  	memcpy(tweak, t, sizeof(t));
290fa0470d6d6c Stian Halseth 2026-10-04  208  	memzero_explicit(t, sizeof(t));
290fa0470d6d6c Stian Halseth 2026-10-04  209  	return true;
290fa0470d6d6c Stian Halseth 2026-10-04  210  }
290fa0470d6d6c Stian Halseth 2026-10-04  211  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
