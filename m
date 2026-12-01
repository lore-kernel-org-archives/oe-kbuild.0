Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796138775;
	b=CQbVRZg+6Y+/BrSDgMgH02+9c+0lsgVXeoBSnf9K8CWAyFlHWl1HCv97CafleNyBtDJJ
	 bl8MBTNapPDJJs2Mkq9SMmgukls/YdVvpXpgw3bPPX4Z0aFBiyfdznLIM+8BpFYaWxejs
	 gjLrtpPG4QidIxrLrtu738AMJEt3M0M/m/sfOQdzFXADe5BuFySOkAADmsTlMCCeDhxmK
	 a7XWCwT5nAeGkxu0D2Zd1E1t23TnRk3yMl3BO3QEVZ2EZaX7X9qA73Wfo1wzRP9A1GoFG
	 Mn7us4sr7d9tX2qfwCryz5x6Y2/JMK7d7SEa8QxpDpelpb3cYBy9RB9/pLFOMC1fweQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796138775;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=XdDxZ/RliWLGDlqUHb+G/rW4iuvXOzwrUfqoRL0JN9M=;
	b=OHHpm9+CC96UPFckqjR0/aC9FCe/kj5noMcC6hG3PM/CqTibbrety7WAbiWQz2R2Hl0X
	 4zQVF3ehMt7+qj1inLmbshbuZT7UGpwPIsCIqpjNLXqstEA1sFVfKxxp1HmHbbDQIfSeN
	 AvpJDhL2IkUSxk1GB40MZ/GX2Ywa6EdGNfi1BpaQfzCFPOHxputDCW67ojjc/EXDZMtgX
	 vBapvueQQz9yOEwhn+3qoNDFNMJcuoGGZV+PuhF9vNR0O18zvmWf+yypqoJchvobNhCrn
	 BS3d3Y1wIl1QtvZ/NPvYP1ePJxFTFp+xRyiorQkO+UOuzT2YpOemxfUIJZM8fZHBbMw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ku9PeOZ7;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2A8DE606A32E
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 15:26:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2A8DE606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ku9PeOZ7
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796138775; x=1827674775;
  h=date:from:to:cc:subject:message-id;
  bh=XdDxZ/RliWLGDlqUHb+G/rW4iuvXOzwrUfqoRL0JN9M=;
  b=ku9PeOZ7UW0KJXQP8awz4TIJXcM0kYYZo22QXlEqzKrgdBzI7td8Q43Z
   qTb/tfW1GBMO8kQOpeY+kPLpMrLvhe+s0t4S9Tk6KGWOoXruhk0yBnwzv
   PzO2OGcWHCpVdvlOBDlAIfe9ben0dmaEl/gcfPt2XI7XPk+nK5OUAvDeF
   XHx/ncxi0df5JLyxNVyE/2Xwl90OmHSshoAT+GJZ1Y/SiNUXEQmWn0IuY
   zzQLhW6f1vqt4aERq3CmU6gT8MktNnycdkx4q3I5a0ELgxk44MAzQMXLC
   Y2cbN+lQy1KTPlaMT0OorC/oFHR/Rx8qJR+0GMyFKUXgyS2HQgoLRM4TI
   w==;
X-CSE-ConnectionGUID: qrY5bFZFSVGrshDG9P0wdA==
X-CSE-MsgGUID: XUDKQLaFTi+yqDgRTsjeAA==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5014030"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="5014030"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 07:26:14 -0800
X-CSE-ConnectionGUID: WCyzknYcRfeqmOGxs5ShjA==
X-CSE-MsgGUID: saSiofOZQmOsuWjJA3k+dQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="14998666"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 01 Dec 2026 07:26:14 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYPkB-000000001uM-2UWb;
	Tue, 01 Dec 2026 15:26:11 +0000
Date: Tue, 01 Dec 2026 16:26:08 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/iio/adc/ad4134.c:482:9: sparse: warning: Initializer
 entry defined twice
Message-ID: <20261201161926.qBSvImHd-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/iio/adc/ad4134.c:482:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Marcelo Schmitt <marcelo.schmitt@analog.com>
CC: Jonathan Cameron <Jonathan.Cameron@huawei.com>
CC: Andy Shevchenko <andriy.shevchenko@intel.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   19cc08c1a6a650f8e54c0461ff198be6448f425d
commit: e0bc6d7e258486c10bb11e31fd4421c134063b1d iio: adc: Initial support for AD4134
date:   11 months ago
:::::: branch date: 18 hours ago
:::::: commit date: 11 months ago
config: i386-randconfig-2300-20261130 (https://download.01.org/0day-ci/archive/20261201/20261201161926.qBSvImHd-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201161926.qBSvImHd-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: e0bc6d7e2584 ("iio: adc: Initial support for AD4134")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201161926.qBSvImHd-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/iio/adc/ad4134.c:482:9: sparse: warning: Initializer entry defined twice
   drivers/iio/adc/ad4134.c:483:9: sparse:   also defined here

vim +482 drivers/iio/adc/ad4134.c

e0bc6d7e258486c Marcelo Schmitt 2026-01-07  480  
e0bc6d7e258486c Marcelo Schmitt 2026-01-07  481  static const struct of_device_id ad4134_of_match[] = {
e0bc6d7e258486c Marcelo Schmitt 2026-01-07 @482  	{ .compatible = "adi,ad4134" },
e0bc6d7e258486c Marcelo Schmitt 2026-01-07  483  	{ }
e0bc6d7e258486c Marcelo Schmitt 2026-01-07  484  };
e0bc6d7e258486c Marcelo Schmitt 2026-01-07  485  MODULE_DEVICE_TABLE(of, ad4134_of_match);
e0bc6d7e258486c Marcelo Schmitt 2026-01-07  486  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
