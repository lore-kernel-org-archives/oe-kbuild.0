Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796342854;
	b=vfTj3uzaSo0F09ztCnlZKbb2EQEYZvdIZIwPAdD+DH1nu2iVQ8K5BBCUCfipKqPi34gv
	 nAshgjB+SoxIsfSR6aiecZqWG2IqsDO2qQZP6QvsBmPigk94f9/0bhtVI2GNqjjRMvACy
	 7axA6OZQ5g2Hnn4J5N7CYI7gBFZ+968FKwGM1wKGaeudPhPqHVB3b9HHkZc5Sjo1Ohd+0
	 yP1yuo3PJtTv/tHW+s9v5Eu3ETcOOUEfo7cIar+YzLxB0+8B7AGMSXRdTNzYYA9ibYsmF
	 JLCb2DTIa3jmgfv4hW3iNffxfmJ68OIYEpGWqAc2mebQZepbbgNjxoIbIAWzQAiczTg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796342854;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=lCmxtTnTgl4GtIYaNCeMnnrp1BUaxiLXX590cfv1+y8=;
	b=aMVDnSDmDT3LD/YMN4c7Tq7OIDqBen2rQ9uM0l2pf+E1u3v1+7E4yC7f8lodKwEOlj+/
	 KnjDkQI63/POt2yQBWxcuqh0cD0V6QMJO6FgXLYHJLrMtFYXuzwZ1Lgn9o0B7x/JHeVOx
	 W5GiwSI42VdgpmozM8XK3rgON/vZcFBmpZlL15dvxrt61mfYXbNJOzAWpy0XclIZdrp31
	 v41BCZeFBond+hPuwun51Ih1phJkuXEnRUHTc2RokA66vgQWvZlTBVdEDSZ8FaZhR+bSw
	 iR+/HZQkehg2zR1jMrLWg26XFpjx/3fCwI1KszfILhMOS6I3k2grLKZ5UEZwSwvBcTw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ADSKU8C3;
	arc=none smtp.remote-ip=192.198.163.18
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88BE1606A32C
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 00:07:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88BE1606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ADSKU8C3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796342853; x=1827878853;
  h=date:from:to:cc:subject:message-id;
  bh=lCmxtTnTgl4GtIYaNCeMnnrp1BUaxiLXX590cfv1+y8=;
  b=ADSKU8C3gjNRcrkFrTApt1g2QBFpEj7EeZ2u+N286zHLmPCUPiHp0iIN
   uRzCDbELgcFi70AVcjcVuDl2TSg1RZ1OWN25uAfv+QE7gl2eCcIcggaSV
   wyswy4CasaWipuD739zfMHQEdQYdafbxG9P40MMNcyyybCZtlzpAX7dse
   hPgcqrgsi3nLfw2GhiSW2CIs1hSiUqq7qP+gs3z/pj+KiV26msS/AtRiy
   0dZFeA2V6SEK1pXfEB9MbgITFxt/NdNrVI5l5A0BnUNe4A8D6HK8xBDsB
   GJaXoTlSz/LkcH8JU9ISxSSkh5fhVexU8HZFDv12LeeE6h3IwhXC3Rm66
   Q==;
X-CSE-ConnectionGUID: pLi/6LuFTw+eIIJ7mam/rw==
X-CSE-MsgGUID: g+jYg82WR9iur4holqGRag==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5329266"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5329266"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa112.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 16:07:33 -0800
X-CSE-ConnectionGUID: ucavTgClREqIjeD7okTUmQ==
X-CSE-MsgGUID: i9b8volnSna7uKGF2sdSww==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13808031"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 03 Dec 2026 16:07:32 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZGpm-00000000444-055c;
	Fri, 04 Dec 2026 00:07:30 +0000
Date: Fri, 04 Dec 2026 01:07:07 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/pinctrl/airoha/pinctrl-en7528.c:1188:9: sparse:
 sparse: Initializer entry defined twice
Message-ID: <20261204010247.0FEsMf36-lkp@intel.com>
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
TO: Benjamin Larsson <benjamin.larsson@genexis.eu>
CC: Linus Walleij <linusw@kernel.org>
CC: Ahmed Naseef <naseefkm@gmail.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   007722b8211f7b34fdf21b1e6a9c32497633ea29
commit: 0619b18afa8849cfc4f39de0da079982e707bdd4 pinctrl: airoha: add support of en7528 SoC
date:   3 months ago
:::::: branch date: 7 hours ago
:::::: commit date: 3 months ago
config: sparc64-randconfig-r2309-20261203 (https://download.01.org/0day-ci/archive/20261204/20261204010247.0FEsMf36-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 13.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204010247.0FEsMf36-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 0619b18afa88 ("pinctrl: airoha: add support of en7528 SoC")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204010247.0FEsMf36-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/pinctrl/airoha/pinctrl-en7528.c:1188:9: sparse: sparse: Initializer entry defined twice
   drivers/pinctrl/airoha/pinctrl-en7528.c:1189:9: sparse:   also defined here

vim +1188 drivers/pinctrl/airoha/pinctrl-en7528.c

0619b18afa8849 Benjamin Larsson 2026-08-28  1186  
0619b18afa8849 Benjamin Larsson 2026-08-28  1187  static const struct of_device_id airoha_pinctrl_of_match[] = {
0619b18afa8849 Benjamin Larsson 2026-08-28 @1188  	{ .compatible = "econet,en7528-pinctrl", .data = &pinctrl_match_data },
0619b18afa8849 Benjamin Larsson 2026-08-28  1189  	{ /* sentinel */ }
0619b18afa8849 Benjamin Larsson 2026-08-28  1190  };
0619b18afa8849 Benjamin Larsson 2026-08-28  1191  MODULE_DEVICE_TABLE(of, airoha_pinctrl_of_match);
0619b18afa8849 Benjamin Larsson 2026-08-28  1192  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
