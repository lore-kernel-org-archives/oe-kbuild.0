Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796675158;
	b=YvFSGfXCJuk+ZxmzRfgXmDEqD1COmfBcQa5MQeyNoVi/wKsRtMqsyf0tKNIn+ZNysGGS
	 x14TVRdkFTVF8fNGsaeGHf63IJkNSIN5nxq3yGqMQo86rgD1kM3vLscysOZwq9w4Mso/k
	 Wju98CIzqMLffZ1+VKNX4xeNhsSrHPVT934Iyv7Y/xsHuNL6yq1Xg++lOKWBDYUd6lYdD
	 5nEIoXB3D4Cr7Ks+RYRZdxSALciH7iKgna7hwiknzbAqxEQ88rFSO0M20pcM6P7CljQBI
	 QUKik1k+3U5sH2KCNWGgkiSFTVZ0/sUwBrEhqEklB6RyDdVJBxQHmMeKnrvnRtfad5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796675158;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=yJXEW08ThQeUIX3896OKyifCpZZby4Ed89b3CXSRDDE=;
	b=a29t7CpvfAMdcLGv1DOVJZo+S7hQy6ZRw4lHNEtrVgByUbjIY4vK8Y4nMFWZmcy9RALp
	 xmAs+ROXfhorBTThtVXnOsUaqPad8IeGR4Tw3y/y2CtH0LBEUJ4YGuvSzHnhIlLRqEij8
	 iQ6yIsG5WHCe3ix9klL3aUUX3LQfGSQK4+O/8WCdN7737lCy4kcQ3PTRLR2+mU8cayniQ
	 XIe8dluvRj1fd34eBq4kiw2XwDG3fk7wFwfvDrh3YDyrCVlYdkrA7p4Mvttqay4hlgCva
	 5xKTX+Wd23QQchMcQrwWEe7EOPgAuOuxtBheO2glNKyN3of76GBCwRQYGP42mkfM/WA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kGn3mZRF;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A57C606A31C
	for <oe-kbuild@lists.linux.dev>; Mon,  7 Dec 2026 20:25:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A57C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kGn3mZRF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796675157; x=1828211157;
  h=date:from:to:cc:subject:message-id;
  bh=yJXEW08ThQeUIX3896OKyifCpZZby4Ed89b3CXSRDDE=;
  b=kGn3mZRF3M381EGY78BW8GpNx1Wyo9xdEzPuB1eyP7qAtWD+ANYEZOZL
   WaoUQSFBCTYEKwTlhDubYUPyQYaRjyhQeZkDRX+2Dy7nbKG/vdu55j8f+
   TBN+U2voIsreUUSP/b78B14oVWltYsrFgk+OIb36x3b1jG5PTVNXPt8Td
   pPxAvo8tHcJfnQUN9mRNwF6D1lMGDkJPidDu9VY/7T2qO6P/xRaQmjKTY
   cCF56FYHBCnKe41HWLMIroC2oBYPNt4G9ulFTXtVz5FQqBT0N5RzoNlNY
   MKoOteNq7qajJdcfs2C6YOtudxHFKukWpE7tGtjHWngb2vKK7ZNyqA4Gs
   g==;
X-CSE-ConnectionGUID: 3L9UkP4tQTO7Wv7mH9u2xA==
X-CSE-MsgGUID: RUgWqsWoSwijR1yXkK745A==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5649772"
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="5649772"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 12:25:56 -0800
X-CSE-ConnectionGUID: xEVBVRdCRCSEGuV33O1DLQ==
X-CSE-MsgGUID: sQTsnr/ITAqmcJ9dIxT88Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,84,1794902400"; 
   d="scan'208";a="14581477"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 07 Dec 2026 12:25:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xafHU-000000005dS-0FIK;
	Mon, 07 Dec 2026 20:25:52 +0000
Date: Mon, 07 Dec 2026 21:25:16 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: arch/powerpc/include/asm/book3s/64/pgtable.h:567:9: sparse:
 sparse: Trying to use reserved word 'void' as identifier
Message-ID: <20261207211744.TIWZQWUX-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check first_new_problem: arch/powerpc/include/asm/book3s/64/pgtable.h:567:9: sparse: sparse: Trying to use reserved word 'void' as identifier"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Christoph Hellwig <hch@lst.de>
CC: Andrew Morton <akpm@linux-foundation.org>
CC: Linux Memory Management List <linux-mm@kvack.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   13781efe819fdb9a5f5b786f7711214566dde6f0
commit: 769d603fc44f896e7f61de7f0cdb8b78d46bc8c8 raid6: hide internals
date:   6 months ago
:::::: branch date: 4 hours ago
:::::: commit date: 6 months ago
config: powerpc64-randconfig-r2302-20261207 (https://download.01.org/0day-ci/archive/20261207/20261207211744.TIWZQWUX-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 15.3.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207211744.TIWZQWUX-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 769d603fc44f ("raid6: hide internals")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261207211744.TIWZQWUX-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
   arch/powerpc/include/asm/cpu_has_feature.h:28:9: sparse: sparse: got {
   arch/powerpc/include/asm/cpu_has_feature.h:28:9: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/cpu_has_feature.h:28:9: sparse: sparse: got !
   arch/powerpc/include/asm/cpu_has_feature.h:28:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:28:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/cpu_has_feature.h:28:9: sparse: sparse: got }
   arch/powerpc/include/asm/cpu_has_feature.h:38:13: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/cpu_has_feature.h:38:13: sparse: sparse: got (
   arch/powerpc/include/asm/cpu_has_feature.h:38:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:41:13: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/cpu_has_feature.h:41:13: sparse: sparse: got !
   arch/powerpc/include/asm/cpu_has_feature.h:41:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: got {
   arch/powerpc/include/asm/cpu_has_feature.h:45:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: got (
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Trying to use reserved word 'else' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: got if
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Trying to use reserved word 'else' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: got branch
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: got !
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: got }
   arch/powerpc/include/asm/cpu_has_feature.h:46:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/cpu_has_feature.h:46:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec8.c: note: in included file (through arch/powerpc/include/asm/book3s/64/mmu-hash.h, arch/powerpc/include/asm/book3s/64/mmu.h, arch/powerpc/include/asm/mmu.h, ...):
   arch/powerpc/include/asm/book3s/64/pgtable.h:352:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:352:20: sparse: sparse: got __ptep_test_and_clear_young
   arch/powerpc/include/asm/book3s/64/pgtable.h:357:13: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:357:13: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:357:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:360:21: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:360:21: sparse: sparse: got &
   arch/powerpc/include/asm/book3s/64/pgtable.h:360:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:361:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:361:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:394:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:394:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:399:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:399:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:407:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:407:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:415:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:415:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:425:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:425:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:425:16: sparse: sparse: got old_pte
   arch/powerpc/include/asm/book3s/64/pgtable.h:426:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:426:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:443:17: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:443:24: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:443:24: sparse: sparse: got old_pte
   arch/powerpc/include/asm/book3s/64/pgtable.h:444:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:444:9: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:446:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:446:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:453:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:453:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:458:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:458:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:463:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:463:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:468:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:468:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:473:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:473:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:480:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:480:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:485:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:485:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:490:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:490:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:505:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:505:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:518:24: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:518:24: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:518:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:520:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:520:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:531:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:531:20: sparse: sparse: got pte_user
   arch/powerpc/include/asm/book3s/64/pgtable.h:534:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:534:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:546:19: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:546:19: sparse: sparse: got &&
   arch/powerpc/include/asm/book3s/64/pgtable.h:546:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:549:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:549:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:549:16: sparse: sparse: got arch_pte_access_permitted
   arch/powerpc/include/asm/book3s/64/pgtable.h:550:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:550:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:555:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:555:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:567:9: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:567:9: sparse: sparse: got (
>> arch/powerpc/include/asm/book3s/64/pgtable.h:567:9: sparse: sparse: Trying to use reserved word 'void' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:569:16: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:569:16: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:569:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:570:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:570:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:576:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:576:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:581:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:581:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:586:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:586:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:591:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:591:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:596:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:596:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:604:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:604:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:609:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:609:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:614:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:614:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:619:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:619:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:624:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:624:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:631:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:631:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:674:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:674:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:679:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:679:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:684:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:684:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:690:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:690:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:695:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:695:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:700:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:700:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:712:13: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:712:13: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:712:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:715:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:715:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:715:16: sparse: sparse: got true
   arch/powerpc/include/asm/book3s/64/pgtable.h:716:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:716:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:729:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:729:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:729:16: sparse: sparse: got hash__ptep_set_access_flags
   arch/powerpc/include/asm/book3s/64/pgtable.h:730:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:730:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:737:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:737:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:737:16: sparse: sparse: got hash__pte_same
   arch/powerpc/include/asm/book3s/64/pgtable.h:738:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:738:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:744:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:744:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:744:16: sparse: sparse: got hash__pte_none
   arch/powerpc/include/asm/book3s/64/pgtable.h:745:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:745:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:758:26: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:758:26: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:758:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:760:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:760:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:760:16: sparse: sparse: got hash__set_pte_at
   arch/powerpc/include/asm/book3s/64/pgtable.h:761:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:761:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:770:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:770:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:777:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:777:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:783:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:783:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:789:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:789:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:797:13: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:797:13: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:797:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:800:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:800:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:800:16: sparse: sparse: got false
   arch/powerpc/include/asm/book3s/64/pgtable.h:801:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:801:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:811:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:811:9: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:813:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:813:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:818:1: sparse: sparse: Expected ; at the end of type declaration
--
   arch/powerpc/include/asm/cpu_has_feature.h:28:9: sparse: sparse: got {
   arch/powerpc/include/asm/cpu_has_feature.h:28:9: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/cpu_has_feature.h:28:9: sparse: sparse: got !
   arch/powerpc/include/asm/cpu_has_feature.h:28:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:28:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/cpu_has_feature.h:28:9: sparse: sparse: got }
   arch/powerpc/include/asm/cpu_has_feature.h:38:13: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/cpu_has_feature.h:38:13: sparse: sparse: got (
   arch/powerpc/include/asm/cpu_has_feature.h:38:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:41:13: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/cpu_has_feature.h:41:13: sparse: sparse: got !
   arch/powerpc/include/asm/cpu_has_feature.h:41:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: got {
   arch/powerpc/include/asm/cpu_has_feature.h:45:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: got (
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Trying to use reserved word 'else' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: got if
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Trying to use reserved word 'else' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: got branch
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: got !
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: got }
   arch/powerpc/include/asm/cpu_has_feature.h:46:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/cpu_has_feature.h:46:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec4.c: note: in included file (through arch/powerpc/include/asm/book3s/64/mmu-hash.h, arch/powerpc/include/asm/book3s/64/mmu.h, arch/powerpc/include/asm/mmu.h, ...):
   arch/powerpc/include/asm/book3s/64/pgtable.h:352:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:352:20: sparse: sparse: got __ptep_test_and_clear_young
   arch/powerpc/include/asm/book3s/64/pgtable.h:357:13: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:357:13: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:357:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:360:21: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:360:21: sparse: sparse: got &
   arch/powerpc/include/asm/book3s/64/pgtable.h:360:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:361:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:361:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:394:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:394:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:399:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:399:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:407:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:407:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:415:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:415:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:425:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:425:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:425:16: sparse: sparse: got old_pte
   arch/powerpc/include/asm/book3s/64/pgtable.h:426:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:426:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:443:17: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:443:24: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:443:24: sparse: sparse: got old_pte
   arch/powerpc/include/asm/book3s/64/pgtable.h:444:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:444:9: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:446:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:446:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:453:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:453:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:458:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:458:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:463:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:463:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:468:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:468:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:473:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:473:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:480:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:480:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:485:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:485:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:490:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:490:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:505:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:505:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:518:24: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:518:24: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:518:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:520:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:520:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:531:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:531:20: sparse: sparse: got pte_user
   arch/powerpc/include/asm/book3s/64/pgtable.h:534:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:534:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:546:19: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:546:19: sparse: sparse: got &&
   arch/powerpc/include/asm/book3s/64/pgtable.h:546:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:549:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:549:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:549:16: sparse: sparse: got arch_pte_access_permitted
   arch/powerpc/include/asm/book3s/64/pgtable.h:550:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:550:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:555:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:555:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:567:9: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:567:9: sparse: sparse: got (
>> arch/powerpc/include/asm/book3s/64/pgtable.h:567:9: sparse: sparse: Trying to use reserved word 'void' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:569:16: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:569:16: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:569:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:570:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:570:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:576:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:576:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:581:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:581:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:586:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:586:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:591:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:591:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:596:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:596:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:604:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:604:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:609:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:609:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:614:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:614:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:619:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:619:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:624:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:624:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:631:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:631:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:674:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:674:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:679:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:679:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:684:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:684:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:690:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:690:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:695:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:695:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:700:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:700:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:712:13: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:712:13: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:712:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:715:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:715:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:715:16: sparse: sparse: got true
   arch/powerpc/include/asm/book3s/64/pgtable.h:716:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:716:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:729:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:729:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:729:16: sparse: sparse: got hash__ptep_set_access_flags
   arch/powerpc/include/asm/book3s/64/pgtable.h:730:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:730:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:737:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:737:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:737:16: sparse: sparse: got hash__pte_same
   arch/powerpc/include/asm/book3s/64/pgtable.h:738:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:738:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:744:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:744:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:744:16: sparse: sparse: got hash__pte_none
   arch/powerpc/include/asm/book3s/64/pgtable.h:745:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:745:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:758:26: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:758:26: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:758:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:760:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:760:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:760:16: sparse: sparse: got hash__set_pte_at
   arch/powerpc/include/asm/book3s/64/pgtable.h:761:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:761:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:770:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:770:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:777:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:777:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:783:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:783:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:789:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:789:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:797:13: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:797:13: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:797:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:800:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:800:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:800:16: sparse: sparse: got false
   arch/powerpc/include/asm/book3s/64/pgtable.h:801:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:801:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:811:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:811:9: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:813:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:813:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:818:1: sparse: sparse: Expected ; at the end of type declaration
--
   arch/powerpc/include/asm/cpu_has_feature.h:28:9: sparse: sparse: got {
   arch/powerpc/include/asm/cpu_has_feature.h:28:9: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/cpu_has_feature.h:28:9: sparse: sparse: got !
   arch/powerpc/include/asm/cpu_has_feature.h:28:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:28:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/cpu_has_feature.h:28:9: sparse: sparse: got }
   arch/powerpc/include/asm/cpu_has_feature.h:38:13: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/cpu_has_feature.h:38:13: sparse: sparse: got (
   arch/powerpc/include/asm/cpu_has_feature.h:38:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:41:13: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/cpu_has_feature.h:41:13: sparse: sparse: got !
   arch/powerpc/include/asm/cpu_has_feature.h:41:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: got {
   arch/powerpc/include/asm/cpu_has_feature.h:45:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: got (
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Trying to use reserved word 'else' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: got if
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Trying to use reserved word 'else' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: got branch
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: got !
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: got }
   arch/powerpc/include/asm/cpu_has_feature.h:46:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/cpu_has_feature.h:46:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec2.c: note: in included file (through arch/powerpc/include/asm/book3s/64/mmu-hash.h, arch/powerpc/include/asm/book3s/64/mmu.h, arch/powerpc/include/asm/mmu.h, ...):
   arch/powerpc/include/asm/book3s/64/pgtable.h:352:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:352:20: sparse: sparse: got __ptep_test_and_clear_young
   arch/powerpc/include/asm/book3s/64/pgtable.h:357:13: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:357:13: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:357:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:360:21: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:360:21: sparse: sparse: got &
   arch/powerpc/include/asm/book3s/64/pgtable.h:360:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:361:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:361:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:394:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:394:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:399:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:399:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:407:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:407:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:415:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:415:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:425:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:425:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:425:16: sparse: sparse: got old_pte
   arch/powerpc/include/asm/book3s/64/pgtable.h:426:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:426:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:443:17: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:443:24: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:443:24: sparse: sparse: got old_pte
   arch/powerpc/include/asm/book3s/64/pgtable.h:444:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:444:9: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:446:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:446:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:453:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:453:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:458:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:458:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:463:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:463:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:468:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:468:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:473:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:473:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:480:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:480:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:485:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:485:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:490:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:490:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:505:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:505:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:518:24: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:518:24: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:518:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:520:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:520:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:531:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:531:20: sparse: sparse: got pte_user
   arch/powerpc/include/asm/book3s/64/pgtable.h:534:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:534:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:546:19: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:546:19: sparse: sparse: got &&
   arch/powerpc/include/asm/book3s/64/pgtable.h:546:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:549:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:549:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:549:16: sparse: sparse: got arch_pte_access_permitted
   arch/powerpc/include/asm/book3s/64/pgtable.h:550:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:550:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:555:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:555:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:567:9: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:567:9: sparse: sparse: got (
>> arch/powerpc/include/asm/book3s/64/pgtable.h:567:9: sparse: sparse: Trying to use reserved word 'void' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:569:16: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:569:16: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:569:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:570:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:570:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:576:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:576:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:581:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:581:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:586:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:586:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:591:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:591:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:596:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:596:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:604:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:604:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:609:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:609:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:614:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:614:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:619:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:619:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:624:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:624:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:631:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:631:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:674:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:674:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:679:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:679:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:684:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:684:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:690:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:690:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:695:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:695:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:700:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:700:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:712:13: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:712:13: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:712:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:715:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:715:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:715:16: sparse: sparse: got true
   arch/powerpc/include/asm/book3s/64/pgtable.h:716:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:716:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:729:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:729:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:729:16: sparse: sparse: got hash__ptep_set_access_flags
   arch/powerpc/include/asm/book3s/64/pgtable.h:730:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:730:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:737:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:737:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:737:16: sparse: sparse: got hash__pte_same
   arch/powerpc/include/asm/book3s/64/pgtable.h:738:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:738:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:744:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:744:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:744:16: sparse: sparse: got hash__pte_none
   arch/powerpc/include/asm/book3s/64/pgtable.h:745:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:745:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:758:26: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:758:26: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:758:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:760:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:760:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:760:16: sparse: sparse: got hash__set_pte_at
   arch/powerpc/include/asm/book3s/64/pgtable.h:761:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:761:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:770:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:770:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:777:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:777:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:783:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:783:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:789:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:789:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:797:13: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:797:13: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:797:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:800:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:800:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:800:16: sparse: sparse: got false
   arch/powerpc/include/asm/book3s/64/pgtable.h:801:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:801:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:811:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:811:9: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:813:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:813:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:818:1: sparse: sparse: Expected ; at the end of type declaration
--
   arch/powerpc/include/asm/cpu_has_feature.h:28:9: sparse: sparse: got {
   arch/powerpc/include/asm/cpu_has_feature.h:28:9: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/cpu_has_feature.h:28:9: sparse: sparse: got !
   arch/powerpc/include/asm/cpu_has_feature.h:28:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:28:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/cpu_has_feature.h:28:9: sparse: sparse: got }
   arch/powerpc/include/asm/cpu_has_feature.h:38:13: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/cpu_has_feature.h:38:13: sparse: sparse: got (
   arch/powerpc/include/asm/cpu_has_feature.h:38:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:41:13: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/cpu_has_feature.h:41:13: sparse: sparse: got !
   arch/powerpc/include/asm/cpu_has_feature.h:41:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: got {
   arch/powerpc/include/asm/cpu_has_feature.h:45:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: got (
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Trying to use reserved word 'else' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: got if
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Trying to use reserved word 'else' as identifier
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: got branch
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: got !
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/cpu_has_feature.h:45:16: sparse: sparse: got }
   arch/powerpc/include/asm/cpu_has_feature.h:46:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/cpu_has_feature.h:46:1: sparse: sparse: got }
   lib/raid/raid6/powerpc/altivec1.c: note: in included file (through arch/powerpc/include/asm/book3s/64/mmu-hash.h, arch/powerpc/include/asm/book3s/64/mmu.h, arch/powerpc/include/asm/mmu.h, ...):
   arch/powerpc/include/asm/book3s/64/pgtable.h:352:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:352:20: sparse: sparse: got __ptep_test_and_clear_young
   arch/powerpc/include/asm/book3s/64/pgtable.h:357:13: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:357:13: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:357:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:360:21: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:360:21: sparse: sparse: got &
   arch/powerpc/include/asm/book3s/64/pgtable.h:360:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:361:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:361:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:394:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:394:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:399:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:399:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:407:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:407:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:415:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:415:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:425:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:425:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:425:16: sparse: sparse: got old_pte
   arch/powerpc/include/asm/book3s/64/pgtable.h:426:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:426:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:443:17: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:443:24: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:443:24: sparse: sparse: got old_pte
   arch/powerpc/include/asm/book3s/64/pgtable.h:444:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:444:9: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:446:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:446:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:453:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:453:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:458:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:458:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:463:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:463:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:468:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:468:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:473:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:473:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:480:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:480:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:485:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:485:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:490:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:490:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:505:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:505:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:518:24: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:518:24: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:518:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:520:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:520:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:531:20: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:531:20: sparse: sparse: got pte_user
   arch/powerpc/include/asm/book3s/64/pgtable.h:534:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:534:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:546:19: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:546:19: sparse: sparse: got &&
   arch/powerpc/include/asm/book3s/64/pgtable.h:546:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:549:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:549:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:549:16: sparse: sparse: got arch_pte_access_permitted
   arch/powerpc/include/asm/book3s/64/pgtable.h:550:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:550:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:555:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:555:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:567:9: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:567:9: sparse: sparse: got (
>> arch/powerpc/include/asm/book3s/64/pgtable.h:567:9: sparse: sparse: Trying to use reserved word 'void' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:569:16: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:569:16: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:569:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:570:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:570:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:576:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:576:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:581:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:581:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:586:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:586:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:591:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:591:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:596:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:596:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:604:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:604:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:609:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:609:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:614:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:614:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:619:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:619:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:624:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:624:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:631:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:631:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:674:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:674:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:679:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:679:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:684:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:684:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:690:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:690:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:695:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:695:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:700:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:700:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:712:13: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:712:13: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:712:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:715:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:715:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:715:16: sparse: sparse: got true
   arch/powerpc/include/asm/book3s/64/pgtable.h:716:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:716:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:729:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:729:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:729:16: sparse: sparse: got hash__ptep_set_access_flags
   arch/powerpc/include/asm/book3s/64/pgtable.h:730:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:730:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:737:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:737:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:737:16: sparse: sparse: got hash__pte_same
   arch/powerpc/include/asm/book3s/64/pgtable.h:738:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:738:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:744:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:744:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:744:16: sparse: sparse: got hash__pte_none
   arch/powerpc/include/asm/book3s/64/pgtable.h:745:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:745:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:758:26: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:758:26: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:758:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:760:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:760:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:760:16: sparse: sparse: got hash__set_pte_at
   arch/powerpc/include/asm/book3s/64/pgtable.h:761:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:761:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:770:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:770:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:777:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:777:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:783:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:783:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:789:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:789:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:797:13: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:797:13: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:797:9: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:800:9: sparse: sparse: Trying to use reserved word 'return' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:800:16: sparse: sparse: Expected ; at end of declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:800:16: sparse: sparse: got false
   arch/powerpc/include/asm/book3s/64/pgtable.h:801:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:801:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: Expected ) in function declarator
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: got (
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: Trying to use reserved word 'if' as identifier
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:810:17: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:811:9: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:811:9: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:813:1: sparse: sparse: Expected ; at the end of type declaration
   arch/powerpc/include/asm/book3s/64/pgtable.h:813:1: sparse: sparse: got }
   arch/powerpc/include/asm/book3s/64/pgtable.h:818:1: sparse: sparse: Expected ; at the end of type declaration

vim +/void +567 arch/powerpc/include/asm/book3s/64/pgtable.h

2f5e576598c915 Rohan McLure     2025-12-19  556  
13f829a5a1032f Aneesh Kumar K.V 2016-04-29  557  /*
13f829a5a1032f Aneesh Kumar K.V 2016-04-29  558   * Conversion functions: convert a page and protection to a page entry,
13f829a5a1032f Aneesh Kumar K.V 2016-04-29  559   * and a page entry and page directory to the page they refer to.
13f829a5a1032f Aneesh Kumar K.V 2016-04-29  560   *
13f829a5a1032f Aneesh Kumar K.V 2016-04-29  561   * Even if PTEs can be unsigned long long, a PFN is always an unsigned
13f829a5a1032f Aneesh Kumar K.V 2016-04-29  562   * long for now.
13f829a5a1032f Aneesh Kumar K.V 2016-04-29  563   */
13f829a5a1032f Aneesh Kumar K.V 2016-04-29  564  static inline pte_t pfn_pte(unsigned long pfn, pgprot_t pgprot)
13f829a5a1032f Aneesh Kumar K.V 2016-04-29  565  {
6bb25170d7a44e Nicholas Piggin  2019-07-24  566  	VM_BUG_ON(pfn >> (64 - PAGE_SHIFT));
6bb25170d7a44e Nicholas Piggin  2019-07-24 @567  	VM_BUG_ON((pfn << PAGE_SHIFT) & ~PTE_RPN_MASK);
6bb25170d7a44e Nicholas Piggin  2019-07-24  568  
379c926d633442 Aneesh Kumar K.V 2020-10-15  569  	return __pte(((pte_basic_t)pfn << PAGE_SHIFT) | pgprot_val(pgprot) | _PAGE_PTE);
13f829a5a1032f Aneesh Kumar K.V 2016-04-29  570  }
13f829a5a1032f Aneesh Kumar K.V 2016-04-29  571  

:::::: The code at line 567 was first introduced by commit
:::::: 6bb25170d7a44ef0ed9677814600f0785e7421d1 powerpc/64s/radix: Remove redundant pfn_pte bitop, add VM_BUG_ON

:::::: TO: Nicholas Piggin <npiggin@gmail.com>
:::::: CC: Michael Ellerman <mpe@ellerman.id.au>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
