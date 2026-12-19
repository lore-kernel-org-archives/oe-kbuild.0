Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797675445;
	b=NuetAs55EznNwGSD/nGrPcKfRgJ68g15cIDrfqNkRXiFHk04cdq7Yetaz6+firD5YI/2
	 UdWP/lQVs7RV/D1das06JGX+3djT7jDnNR8Lg+lyRCfnxy08ZKDFQ8obUOUrrq01rAYKr
	 WOaNY9fBHIzs94muCIPuMzsKthjZtfW98YyHGN5BG4Vn77VOAeo6B3pT0/tbsbYcyU7Bf
	 2Ek1WzNtnnqc3ypcONDkPo6qwPCIdHUwkQb6ZnIpDsqsjqJA9dZM/3ejuejNRX7j3OtAo
	 ywjjZb92TDECodHyo9TpIw5TOrxMURRMJjz79sQbwdzqqoYhsp6Sa2sDC0TmPH/S0QA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797675445;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=dzAkkScavxKil1F1AVW3bIR21/e7I5lDk02hVXu73SI=;
	b=pjFpF51xE2vbBg1lGaBQsndffk09oKGwtsVwHTGK/w97IM+Yg9BibmqVdouFyHxWgf8x
	 C5WwUTpxpH8ptzmvVx0D0v+De6RKlDGlPRwJv3ZyUXvW8eJ2LWiYVZVAtVbBIqGMt8GKk
	 nzwgr3dY2Zapz4ssGa8OH1LTCGmE8irsvr5WQ/uQ9XRGjA18sPnBIZz/XERE7MfY5KbvA
	 jHlz2aWxGjXbI3WzFhxRaZrW+AbYyczP0dHTzUhDHSnhw2sG9oM77x1F5rg9THuSYT4nW
	 B7rwx7wbdRh2FfNK78bOtaSCQQQ11ye8bGr2PKIbdBkLV+UflKOXZgqtnSyT4IShu5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cIenecJM;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6C0FA606A331
	for <oe-kbuild@lists.linux.dev>; Sat, 19 Dec 2026 10:17:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6C0FA606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cIenecJM
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797675444; x=1829211444;
  h=date:from:to:cc:subject:message-id;
  bh=dzAkkScavxKil1F1AVW3bIR21/e7I5lDk02hVXu73SI=;
  b=cIenecJMfppqj3LvqI/vHawhsPQg74N14qXFVZaQtR6untTpPOvuog1l
   ayAAJsiF9TNhXtVzaxLm1sZlFoDK5Tw/KOIUKeu6tCbRUYpyJD3ZXXdHs
   A0DLcSS+qnmpNY8Ez//gWxBaZe7XYxHZDAMXbA/h+UfbDSBDG20TiVnPx
   ac6bHwv2n3tiL79trikpusoO8R5CRx64cwTu/TTNse6GKKfoz1YBYKYXd
   /2Iqc/UjoNADvAh8ZluC6tjujlISB/y5eYmp6t7i6HUuPB7rvrqw0eEbe
   BzweEhYzixyr+/TUqi4vlL6xpeuxg6FoeU+m1U1YFpTSTmQEbgwtYrvnj
   A==;
X-CSE-ConnectionGUID: dIJ0b6D6TSCiz9k6p01b6Q==
X-CSE-MsgGUID: Az4cek5/TQSwPi8ihphkjw==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6958932"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6958932"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 02:17:23 -0800
X-CSE-ConnectionGUID: wRr4/MZeQ0+j5LYb2zLQnA==
X-CSE-MsgGUID: 63pMzs7GTymdA1KQmg8oNA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="18373232"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 19 Dec 2026 02:17:22 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xerVA-000000004vf-3weu;
	Sat, 19 Dec 2026 10:17:20 +0000
Date: Sat, 19 Dec 2026 11:16:23 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/char/virtio_console.o: warning: objtool:
 pipe_to_sg+0xcc: unreachable instruction
Message-ID: <20261219111247.lt2JDoRt-lkp@intel.com>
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
TO: "Kiryl Shutsemau (Meta)" <kas@kernel.org>
CC: Christian Brauner <brauner@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   01501348095533e86c662735e2b45e32950f77a6
commit: 59349279e260fe09b40a4dab04a320d355b68eaa virtio_console: copy pipe buffers in splice_write()
date:   5 weeks ago
:::::: branch date: 8 hours ago
:::::: commit date: 5 weeks ago
config: loongarch-randconfig-2000-20261218 (https://download.01.org/0day-ci/archive/20261219/20261219111247.lt2JDoRt-lkp@intel.com/config)
compiler: loongarch64-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261219/20261219111247.lt2JDoRt-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 59349279e260 ("virtio_console: copy pipe buffers in splice_write()")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261219111247.lt2JDoRt-lkp@intel.com/

All warnings (new ones prefixed by >>):

>> drivers/char/virtio_console.o: warning: objtool: pipe_to_sg+0xcc: unreachable instruction

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
