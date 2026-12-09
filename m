Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796833139;
	b=Eqe5eQT9b6p7Ckcjb1/FKf9Cr9jZP+JppwYiqtDP9EPMu8okpNqnJx6u1Lb8dWBQhR9Q
	 Dj0V5V70VHg5x6WS1KnCOYe5oK7wWyXQAaPtvVeJd9aq5EXT6fdCKxIIF02LydMnE8oVM
	 xWlpfrw4hDdDtTr5YTmn4v+EvqQEzlYSSdzk517Oey2jijfmEjDP05JNdvhuK4Z8TF3l4
	 112a1KDFW+ZucpCQdOc6YqV6YA8xuVOWWpAdWTP4+K839+soffHUCC5jg2woX5qCyr6GK
	 GBJ06FkUQP1Ly2TGvDkpnrkguRwt1wIwK4dfKWkdTMOa2Zdowj7pw9qB+cv7qiZw9Dw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796833139;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=h9be7QUlZuWXMXAU4R3PXqc+vb6Q+sBTNSA1RruPtc4=;
	b=F26q4J1pjg5TKw1SJlK5fPel9S2/61RDzaDennQqzZVsLFc7UF+TYloJ88dhi2x216qN
	 SNJ/6IuPSGyZfsY4o3nRvhoGSXrfkkUqsYXJtXSqoxa6n+CiRDOOP7IjKFQcoy3k8Ukhc
	 Yb5iy7zLbg0qSbgQmHlxRvCRnukGfNLIAKVaERI0beoM+YSg1sALky3CXxhu0nsTeyj+T
	 7/2I6do2RcC4SnGsAB9XLm78Xfrx6wNcBAAXpE2erbxGPCfDMAwYpeQyiVdAF11Zw0/gm
	 0idb5EYw8sF5dHr6fhcIGmSG1t/tVeR0QU8Yj4nk1vaQmSyAfhtHxWML4OCeg5pPOVA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="Ng0Z/oTe";
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E5077606A31D
	for <oe-kbuild@lists.linux.dev>; Wed,  9 Dec 2026 16:18:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E5077606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Ng0Z/oTe
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796833140; x=1828369140;
  h=date:from:to:cc:subject:message-id;
  bh=h9be7QUlZuWXMXAU4R3PXqc+vb6Q+sBTNSA1RruPtc4=;
  b=Ng0Z/oTeZ8oYdcKe2/kkZ1BbJG9UlJaUBEUYg04OalPKqoVU09vzgVg2
   7N1I7dN3VJ2PeWyu69jKwfqyeVbjSV5tzO3gwhsIyzbTgoLyVz3bhsBeR
   zh+0kv8LMgC2IQ0Wb7w1f4el9DQOBIwyBkeiExHqLA7OVSaHrOlIUqCHq
   pIaw8BUQ3u6qUOxXQ1zejC8WKHQQg+wzSTVaWI4Su++Omt1AZjxs3MVl2
   /hg0LsJw3El3d9QOIBdvUS39DARmAsXJeR5FiB4SxdVRIzA0Fpg+zkq00
   e6MGJneAaVyCHtKUJ6VYQ2i4pML1Tlb+c5GRb01XkJaI2nI1VoYkyYdMn
   g==;
X-CSE-ConnectionGUID: NFduey4VQVGXyqNLdwck4Q==
X-CSE-MsgGUID: boLNzIS+QqKpNcl5GoOtkg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5851206"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5851206"
Received: from orviesa004.jf.intel.com ([10.64.159.144])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 08:18:55 -0800
X-CSE-ConnectionGUID: NapJzM1IRSezVGwksCwkBg==
X-CSE-MsgGUID: u1Js77CDQuG2oQSc0jvjfg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15114288"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa004.jf.intel.com with ESMTP; 09 Dec 2026 08:18:53 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbKNX-000000001HP-05S7;
	Wed, 09 Dec 2026 16:18:51 +0000
Date: Wed, 09 Dec 2026 17:18:03 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: ld.lld: error: section size decrease is too large:
 296356047024
Message-ID: <20261209170814.D2m0OD2S-lkp@intel.com>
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
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Rong Xu <xur@google.com>
CC: Nathan Chancellor <nathan@kernel.org>
CC: Masahiro Yamada <masahiroy@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   b83b037f934ea2bca81cc159e11e6814bb435ac7
commit: 9f2aee8f7d1842be08da860e45265d30dba0d1f7 kbuild: distributed build support for Clang ThinLTO
date:   6 months ago
:::::: branch date: 22 hours ago
:::::: commit date: 6 months ago
config: riscv-randconfig-2007-20261209 (https://download.01.org/0day-ci/archive/20261209/20261209170814.D2m0OD2S-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209170814.D2m0OD2S-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 9f2aee8f7d18 ("kbuild: distributed build support for Clang ThinLTO")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261209170814.D2m0OD2S-lkp@intel.com/

All errors (new ones prefixed by >>):

>> ld.lld: error: section size decrease is too large: 296356047024

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
