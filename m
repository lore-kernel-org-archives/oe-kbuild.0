Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796309711;
	b=w7W2Kf2DYu5QltBI4LQEe7yKnu1aSPKnt7i5JJTrDwpuHOEh55qVsI25e9xnMy3Z8ye2
	 U8FTTKGiBCW4VcSZTu/dyalEdtWcwwrXE0AFhabkc2Bd9yHVdj4ytSixBU3r2wyogd4c0
	 dPpZVjxogQeA3AI+VZ68P21zcwGhI8LzomkmlH+UsMZl1sPG8miC94IYuGjydnrdlHYDx
	 YkuQq1EUGCtgQueGzWFWg7x+4cDdqUStKcGG0T0oeR+Pwhrj1gL+2JaRHKcDfNhnQWWb9
	 2Fo0z02OjXI1pA6zRG0gkqOg9nJorm+mG9wzi22GzkRlxkuQ0i19GFC7x8GrWFAH0hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796309711;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=9rH1pO775UyzCrsxAetkwIKJS6KI5k1yBJ00vGnkiEA=;
	b=r1URYOoHiQy6EeVaD3nOCNozvL9w49HYa2OZKlxtdUXFhDZIKZjzFyKYBy6yzsWk01Kf
	 loLI8ItWtkMg4KmBROfef+6SKwQA1mudArKcAGNURbfDFXQCpYuG66GbvqjtCrH4fe9IH
	 jmtM8jelrdYQT4vjtGV3hIYEpaG/NDFmdJ1+m2VzuwZ3rdyCdbvHyUFVpvh252AefGHkZ
	 hlfS0f35pC8F6skvnSicYZjElf5OHqeujNrXNgl58cneTHhJnKGamhbyxdDbExiVc83Rb
	 G0LinYAzdntv/ZfgSq/Xu26dc/e6tR5pJDuWNpgl/7KrwgzpF6al7YbXgr0hE51mfAw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=coyrFzFI;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ABAFB606A322
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 14:55:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ABAFB606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=coyrFzFI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796309710; x=1827845710;
  h=date:from:to:cc:subject:message-id;
  bh=wl9aCktf0yvJqwwo2ejxmDeeTPOx1y6deyxE2M3Z4f4=;
  b=coyrFzFIDrW2M761VX1yMZ/M1uEW7MtNHhN14dkSKS7k/CjRmY3eI4gh
   lP0apdUHWbiS0X8Wc4GELVbT7tXtkUy2hM6vxOFHQeU38Ns9yi1E0oWua
   O/AePDTaE9Ttr0fUlWrtG/b0tcU2Ff1xJpA//wXXGhGIyM16NbjTfEDpH
   yb2mzYq5yup5JkSi0vjixDH2mOOxnAIHgN/T9QtBXNORg8RQFkmsH0oWZ
   l9I8FkWYjYCU0e6Frgo90k/sQxnaI/xh7JrxAWTZjvTem5OR06QxXtEgf
   Wctn2n4UbE6vBIWrGmcg8PZeEClHdgwMT5sYTVdD7FoiCziRNWeW2JiSC
   g==;
X-CSE-ConnectionGUID: ffX553Z8RxSRqczuyz4CUQ==
X-CSE-MsgGUID: DPXFBLw5QbO5jjvjzU3PTg==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="15521"
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="15521"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 06:55:09 -0800
X-CSE-ConnectionGUID: R4N14DumQE6zoDfeEmRTAw==
X-CSE-MsgGUID: 9sMYR8WfRXqubGC65VwCJg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,248,1794902400"; 
   d="scan'208";a="13754611"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 03 Dec 2026 06:55:09 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZ8DB-000000003n8-3436;
	Thu, 03 Dec 2026 14:55:05 +0000
Date: Thu, 03 Dec 2026 15:54:17 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/edac/npcm_edac.c:519:9: sparse: sparse: Initializer
 entry defined twice
Message-ID: <20261203155322.qUra87Du-lkp@intel.com>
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
TO: Matt Turner <mattst88@gmail.com>
CC: Magnus Lindholm <linmag7@gmail.com>

Hi Matt,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   d06ce6f1eb5eeffd4ebcfde345dc34a98131d106
commit: 533993a3ac5db0542b5b781cad47115eae182486 alpha: select EDAC_SUPPORT
date:   3 months ago
:::::: branch date: 14 hours ago
:::::: commit date: 3 months ago
config: alpha-randconfig-r2306-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203155322.qUra87Du-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261203/20261203155322.qUra87Du-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 533993a3ac5d ("alpha: select EDAC_SUPPORT")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261203155322.qUra87Du-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/edac/npcm_edac.c:519:9: sparse: sparse: Initializer entry defined twice
   drivers/edac/npcm_edac.c:523:9: sparse:   also defined here

vim +519 drivers/edac/npcm_edac.c

d244c610f1d9a9 Marvin Lin 2023-01-11  513  
d244c610f1d9a9 Marvin Lin 2023-01-11  514  static const struct of_device_id npcm_edac_of_match[] = {
d244c610f1d9a9 Marvin Lin 2023-01-11  515  	{
d244c610f1d9a9 Marvin Lin 2023-01-11  516  		.compatible = "nuvoton,npcm750-memory-controller",
d244c610f1d9a9 Marvin Lin 2023-01-11  517  		.data = &npcm750_edac
d244c610f1d9a9 Marvin Lin 2023-01-11  518  	},
d244c610f1d9a9 Marvin Lin 2023-01-11 @519  	{
d244c610f1d9a9 Marvin Lin 2023-01-11  520  		.compatible = "nuvoton,npcm845-memory-controller",
d244c610f1d9a9 Marvin Lin 2023-01-11  521  		.data = &npcm845_edac
d244c610f1d9a9 Marvin Lin 2023-01-11  522  	},
d244c610f1d9a9 Marvin Lin 2023-01-11  523  	{},
d244c610f1d9a9 Marvin Lin 2023-01-11  524  };
d244c610f1d9a9 Marvin Lin 2023-01-11  525  

:::::: The code at line 519 was first introduced by commit
:::::: d244c610f1d9a9d2976192c1d7e114a59fba02e0 EDAC/npcm: Add NPCM memory controller driver

:::::: TO: Marvin Lin <milkfafa@gmail.com>
:::::: CC: Borislav Petkov (AMD) <bp@alien8.de>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
