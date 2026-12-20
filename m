Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797765368;
	b=ksBrzNZduIgo/d/a4koo+BY0ut+DU0xaetilDBGlM5D5WLnwDq5MX88vGCe+uWniwuri
	 xWvaVNjgJP+sd0uRqdoj5oP3nr1RfKrjtTKMtrCZ29kQA24LC88pt+Snh27QAl56gdKMv
	 TCW27uxyvqHwdc2F+10W2XpssTyOk07sPsOpgIoGUrEVk4grrNQj1qOrsaZZJuyhOWfJA
	 8qlpnWusZMA6Xb7nY3LXwv63ITASLVpRHiKxTVVvPHOUOFvFNYfyDiBOCDNKECpHZN5uR
	 NE/BgyXWTii/mfdNYwFB39eyyiIU8fDFvkgxEU/FZRx+SOdyUzgMtjLTTkg+3skja7w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797765368;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=eGnyUmSyWVCzDfxleaxh80/4qQ7XK5yOfoWA9j4//Ng=;
	b=hrij0FKAWLJZB01WZ/PKcY4JaGwuWta4+FdrXMLWPsxo96Gi2vltUE+O4MWRBnOHw2Un
	 c74cMWhwoDxHURVh6rstqd7xEO7S20Vl6sMrPdhN26D5bHZhH1kNWAleJinUYCXH3exfE
	 UEgoITE6/IJzwYU7ZnFpqHKWrpduooR2QVCI3PAz/q1RF3mh8csNzvypm0B4HantsTEA2
	 q47qAWYg1HFTEPKaxEfn65ofb5voW3eNqjr2TbL+jGRHV2m9jU6XEtz9P+TyKAQiwNJDp
	 2FV7QkELpTSnwxNL8PbPIEbR+6op9BQ4AKtNdJHMjDFuYNj6iFAQHJo3COwlR0muTzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IzfukqIh;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AAB4B606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 11:16:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AAB4B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IzfukqIh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797765367; x=1829301367;
  h=date:from:to:cc:subject:message-id;
  bh=eGnyUmSyWVCzDfxleaxh80/4qQ7XK5yOfoWA9j4//Ng=;
  b=IzfukqIhO05npWFQRP2vkAj1Ysjg/jOqnslnTN/iBNhJyfck1Z5vRIbc
   j+4/wM8NA+0wK+Ljh93DuB79NZW7pburZkTvAQx7Rem3qSNtiYbU6TWOU
   DYJRs1feZEItymQSaEzHmQKyea7HZCJldaKaB+ryz9eA+UnFg93kBEqWE
   PaFxhxxAiug1JXR1gTbzS+Km5U+szHW9EkIO2jodFTrD1+4ZdcdDFYksf
   mFQnknxSalezW5N/kFer3/vrcGv8VJgX8b8ukVy4R9lrCaUgBZOjmUzIs
   2ZITbrbniETSeGFEp45aNW5nW6qtaxXpBBRR3WmQaPFxdwJF9LyCi8nKA
   g==;
X-CSE-ConnectionGUID: AwZ1NdbURz6yySbz5JAWOw==
X-CSE-MsgGUID: wze6dLPETP+8SPUY6O1B1A==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6893157"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6893157"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 03:16:06 -0800
X-CSE-ConnectionGUID: GNLUJwHSRt2wkWeX/YTVHw==
X-CSE-MsgGUID: o/Ii+m5+TvCo04EJVteJvg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18330636"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 20 Dec 2026 03:16:05 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfEtX-00000000059-0K66;
	Sun, 20 Dec 2026 11:16:03 +0000
Date: Sun, 20 Dec 2026 12:15:35 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: error: unknown target CPU 'la32rv1.0'
Message-ID: <20261220120702.OwCBCHxV-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: Huacai Chen <chenhuacai@loongson.cn>

Hi Huacai,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   1e61db4fe7c354e8414e0ea90424301678ab0d41
commit: 5643c6b2c8308b206cb01cbfd0e6ac80f9f1bc9a LoongArch: Specify -m32/-m64 explicitly for 32BIT/64BIT
date:   8 months ago
:::::: branch date: 9 hours ago
:::::: commit date: 8 months ago
config: loongarch-randconfig-r2106-20261220 (https://download.01.org/0day-ci/archive/20261220/20261220120702.OwCBCHxV-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220120702.OwCBCHxV-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 5643c6b2c830 ("LoongArch: Specify -m32/-m64 explicitly for 32BIT/64BIT")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261220120702.OwCBCHxV-lkp@intel.com/

All errors (new ones prefixed by >>):

>> error: unknown target CPU 'la32rv1.0'
   note: valid target CPU values are: loongarch64, la464, la664
>> error: unknown target CPU 'la32rv1.0'
   note: valid target CPU values are: loongarch64, la464, la664
>> error: unknown target CPU 'la32rv1.0'
   note: valid target CPU values are: loongarch64, la464, la664
   make[3]: *** [scripts/Makefile.build:184: scripts/mod/devicetable-offsets.s] Error 1 shuffle=3774361796
   make[3]: *** [scripts/Makefile.build:289: scripts/mod/empty.o] Error 1 shuffle=3774361796
   make[3]: Target 'scripts/mod/' not remade because of errors.
   make[2]: *** [Makefile:1372: prepare0] Error 2 shuffle=3774361796
   make[2]: Target 'prepare' not remade because of errors.
   make[1]: *** [Makefile:248: __sub-make] Error 2 shuffle=3774361796
   make[1]: Target 'prepare' not remade because of errors.
   make: *** [Makefile:248: __sub-make] Error 2 shuffle=3774361796
   make: Target 'prepare' not remade because of errors.

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
