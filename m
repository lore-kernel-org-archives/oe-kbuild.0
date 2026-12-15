Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797310296;
	b=msEsk3yslt+4/fXqiOjznYx2bq/FEZ4fqqlPxpctSfLdg7Mqvf7Jq3a4uHBxXBvoyzV/
	 P0JdWtLZMVvkfdVH3T56QIrdS1DR/p+bJoQ4deHEj1WvSx13Vp3x90euwc0+UmrisLM1y
	 dKp5TE2mVONSO3XbGBC5WZaLJtYp7y74skX8iBTjRgZdGR3aGh2s90QqiPwgjuw6C1o9g
	 efjfFrZHNEOy8YtNmeVYw4sl/41E3xinh7mN7qNU0vPVFrmSEYGooljnoY9/JvijWJwJ7
	 le7iP09/NMKD/JDJI0T811wFFE0bGCbcZi0embW3O7ngUBhaAjxzxG9+Xttk55G4b+A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797310296;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=xNBaKTi+x0augp4894OT71U7qhIcby99/4NAlEHqVvc=;
	b=hWLE3wDKe4Ivee2Zm1IK1Ef3NzN/x5GgHnniCr6dUKMA4hU+PsBunagsZvTPJXn2uEMX
	 p3lQQICxnAqbnuTs4tbLdx5VMD67N6knQ2Y1Iixk3nwJvpXt1APAlXiC4iSfVN6jFD9t+
	 04/DZmDjrd8UpovIQG1qt3pqhaxNWtP/oqrjErt96euDiHaAL5jsEUKrUQ7zLj6PCJDhC
	 XtXQBuPURqVmyWoBd+vkmFTKUEVYC9ozEQlkSb7iajnu7plsKneQY0wTJwGdC2pEq/HbX
	 he+O3uYvR8b6M2qzDfd2VkZL2i3S3eTSPug/MpIRLSS8WNK6QCTV3icaVHB9yakiFWQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="F0KTi/yX";
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20FF0606A321
	for <oe-kbuild@lists.linux.dev>; Tue, 15 Dec 2026 04:51:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20FF0606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=F0KTi/yX
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797310296; x=1828846296;
  h=date:from:to:cc:subject:message-id;
  bh=xNBaKTi+x0augp4894OT71U7qhIcby99/4NAlEHqVvc=;
  b=F0KTi/yXup/ZkI40bB4rMBC9m9QbO+64gJhzU6N6OuvSFL48Su8bD+x1
   wXdPenuJ/GDOYC46/9i+PQ4PF+USWSIgRBYl4Dkx/Op9WLGSpZ8KCXMzx
   2dRLzsK3p4MFFXW+5C3wFtr5Q7Jyx7O2Tu7Y75lXwHw3wwYqcRX6WeTq2
   fZU2DoV+G5bxcZeLS8blaWv+HYt8X/GEFLVKmBWDv+25mlytT5exLuv+8
   97NefXUKYtvptxQFPlo9UevRXpkCdtfkwVB+Ybqp+nb0DdiaQKjHFFHJn
   TWUJPi1UJMXjP440cUbBqsB9ABDRG+6dz0o7Jxj7YP+acGqPoTquXWwpO
   A==;
X-CSE-ConnectionGUID: ReH+dTKNRciCO/M8MPcvUw==
X-CSE-MsgGUID: wAc5va0jQpm06e+zqnG93g==
X-IronPort-AV: E=McAfee;i="6800,10657,11996"; a="6229219"
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="6229219"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 14 Dec 2026 20:51:35 -0800
X-CSE-ConnectionGUID: xfVriDbxTnmRLK71AZkbrw==
X-CSE-MsgGUID: NhAkZI9HRBKYEDhaHqrlDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,102,1794902400"; 
   d="scan'208";a="16787591"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 14 Dec 2026 20:51:35 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdKVg-0000000037N-020T;
	Tue, 15 Dec 2026 04:51:32 +0000
Date: Tue, 15 Dec 2026 05:50:46 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: ERROR: modpost: drivers/ata/pata_octeon_cf.ko: symbol
 '__tracepoint_ata_bmdma_stop' undefined!
Message-ID: <20261215054743.hySin3sa-lkp@intel.com>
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
TO: Jani Nikula <jani.nikula@intel.com>
CC: Nicolas Schier <nsc@kernel.org>
CC: Nathan Chancellor <nathan@kernel.org>

Hi Jani,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   741be8d29b7ed4f9410ff8e70589e93b816f150a
commit: d900723d78adec229996aefbab0dcaa66a177b77 modpost: use mod_warn() and mod_error(), clean up logging
date:   4 months ago
:::::: branch date: 13 hours ago
:::::: commit date: 4 months ago
config: mips-randconfig-r2311-20261214 (https://download.01.org/0day-ci/archive/20261215/20261215054743.hySin3sa-lkp@intel.com/config)
compiler: mips64-linux-gcc (GCC) 10.5.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261215/20261215054743.hySin3sa-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: d900723d78ad ("modpost: use mod_warn() and mod_error(), clean up logging")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261215054743.hySin3sa-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/ata/pata_octeon_cf.ko: symbol '__tracepoint_ata_bmdma_stop' undefined!
>> ERROR: modpost: drivers/ata/pata_octeon_cf.ko: symbol '__traceiter_ata_bmdma_stop' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
