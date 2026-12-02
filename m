Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796212028;
	b=VuAjCL+p3yYiD3nO+ymdJERAbvEqxGatV2dvA47412OCoQFhzUG4aNn8Ey42CnhgQ1nM
	 5rUPbDzZGElri3UQiwQGbwwKdThj2ipuPfj4mdNgbgG5DBprvgxpWnTqZyTWe2kBXQUNX
	 W3vbRFRu9IgVqDKWQ3pGeYd8CqtRNFCwwMdI5BMiQcn3fb6dlwfdHbyQtSkFHbhRZUKgi
	 cMjR+24qeu1E6ibB1HzOWXrCD/hM6jU5VH4YVrM056IRHgkCaosEUCLhF+BG1XoPiGf5M
	 Suf6dtl/dvNMse1AFrcPMgId3I5zodt8+K5a3095tGEifDk5Agal+RvgHtFh1Ic3/Vg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796212028;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=C9Weig/pNgU2+Mb610NOcW8PpTUQZ7/Fpr8IVucSjQ0=;
	b=YRL/QzPEsv3SLuqKFUFNIoc2vcM9rsYkC345wc1ukQ0+yOLhbUUvLJHMytUDX3R8J6us
	 rcSn9lpeQAlYPTHKAUrnqZMw/WufSy0PhFEY3Kh5jDuhaym/kMZZxTJobot+8sfKQhsxh
	 wN7Bj6RyrneUuC+IM5iOMSigOsz1qJXgo2N8xOg2iyMZkvM20/y1AJ1NA+xpBrl3FlSWY
	 bg0tDK/NIBmTiLXp8Qslt2bFmcI9zGcTWd81s0g0LABmljya0aa2lgnIMEVSzAZPOJ0PP
	 76fm4+ZLzrQYlUIJSjkJnPPfMZThH2BW4oMmDjeOWdyDMlEuGy0g1pKtvafDOVnlbiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WJb1n1M1;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 31B4E606A32F
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 11:47:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 31B4E606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WJb1n1M1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796212029; x=1827748029;
  h=date:from:to:cc:subject:message-id;
  bh=C9Weig/pNgU2+Mb610NOcW8PpTUQZ7/Fpr8IVucSjQ0=;
  b=WJb1n1M1OsgNK6fadxsmsyCAa0qu4kke43eesLX5AOHeMh82jlN7Go6t
   fK4gAG63jNwwuv0dtY/apODlMtS5DtvAb3ZkBJBgWGpgUWDjAG0C/un/O
   NYfiHnzePVQ3Y7Ca2EQhUoUrvnujiyB53sCtOGubIbjMGKGnTRigi0KsL
   lxNncyjGlou5eokD/QWLdFTz2xLPjQsBkSV2becoQkN3x/lIViRqJXi7y
   pKF83W0DmaS6OmI1kzm1P2TM+wdtbbZX6q9Jo4M32Ja9RhI7Mg1vizj3B
   Uk0c5BlroRfchYfamyeqrdG/H7PVKGtoj7EeDe2boI+INhhR+0peIeRru
   Q==;
X-CSE-ConnectionGUID: OjLrgqDFTaa09kuKslH+3A==
X-CSE-MsgGUID: P6OMdi8HQ7+k0IQ//UywwQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5138212"
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="5138212"
Received: from fmviesa001.fm.intel.com ([10.60.135.141])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 03:47:07 -0800
X-CSE-ConnectionGUID: eYyxb5o5QgmStZNJo8VcWA==
X-CSE-MsgGUID: 2uB2JFYzRJCfp1OUzWF0zA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,246,1787036400"; 
   d="scan'208";a="14028255"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa001.fm.intel.com with ESMTP; 02 Dec 2026 03:47:06 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYing-000000002wy-08pZ;
	Wed, 02 Dec 2026 11:47:04 +0000
Date: Wed, 02 Dec 2026 12:47:01 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/hwmon/macsmc-hwmon.c:835:9: sparse: warning:
 Initializer entry defined twice
Message-ID: <20261202124256.kP2Gimd1-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/hwmon/macsmc-hwmon.c:835:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: James Calligeros <jcalligeros99@gmail.com>
CC: Guenter Roeck <linux@roeck-us.net>
CC: Neal Gompa <neal@gompa.dev>
CC: Janne Grunau <j@jannau.net>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   693c2e04e3f1d4c59af236e1211b7b8cb165a790
commit: 785205fd81399bd8e49065aee3362a99d5702321 hwmon: Add Apple Silicon SMC hwmon driver
date:   1 year ago
:::::: branch date: 19 hours ago
:::::: commit date: 1 year ago
config: arm64-randconfig-r2309-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202124256.kP2Gimd1-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202124256.kP2Gimd1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 785205fd8139 ("hwmon: Add Apple Silicon SMC hwmon driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202124256.kP2Gimd1-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/hwmon/macsmc-hwmon.c:835:9: sparse: warning: Initializer entry defined twice
   drivers/hwmon/macsmc-hwmon.c:836:9: sparse:   also defined here

vim +835 drivers/hwmon/macsmc-hwmon.c

785205fd81399b James Calligeros 2025-11-12  833  
785205fd81399b James Calligeros 2025-11-12  834  static const struct of_device_id macsmc_hwmon_of_table[] = {
785205fd81399b James Calligeros 2025-11-12 @835  	{ .compatible = "apple,smc-hwmon" },
785205fd81399b James Calligeros 2025-11-12  836  	{}
785205fd81399b James Calligeros 2025-11-12  837  };
785205fd81399b James Calligeros 2025-11-12  838  MODULE_DEVICE_TABLE(of, macsmc_hwmon_of_table);
785205fd81399b James Calligeros 2025-11-12  839  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
