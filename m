Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796080238;
	b=xDA3oa2G5Gz6eSCEnGWx64YgyTvPtegbV/ZJGIWFZisXLAjziZVaDGcaigAsTVP8FFH1
	 vGIo7kTIYgrQDKnaTvX6ztERbMsKfcUhiNO7mn4wNUb2KLF7cL2R9JrQbqJmI11R3arYE
	 Thp8rZSkNdr5Uj9OyXJP+/Xmf6pyYfiRZSE7dh0GXuiqg+yHT4HxRAblVPZg/BwQLp3Cv
	 7LzkUyZp4vxJZvwTy2NbExiNAXTD0CBWS6uHHIs1uT2Ad7Dq/H15G6pNq/MFq1ZggGuSr
	 k3fSd6hiy9CcO+OkbjzbOJboipDPETFVkfYJlKPKqJ3k+83RE88aQT+fkk3D/h8Q2fA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796080238;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=GJE5vggYwKg1BTesHZCk/JiKZGugO38cTuOu4Doeilc=;
	b=i7u00HkWA5OWG21/q5UYUhRuZHYdymj89U0KjYsF+1LmJo12wFvmRFTBe3XC9hmAeqZ2
	 D8Rggd0DgDX5lvFpKrbhe7KO9uhd3Go0M9PBYUJb8RkLqXgz6MbBACTlsjK5Tj9drC1KS
	 UZos9T2c31iPP6yid1LgShdmHPxW/ra2Vkh8DHdYcmXrj6QfFYrXJOJ/68vMDYdHdwYZV
	 4dsALvpL+DWm13fQ0E5KVH/l7vjo8LKIrbhqMqgxa0HEg9HxpdPSwMRTWx1Wvg4WeHFJC
	 J1SOxvJ3eJC2oygmK3IhDvv4aJH+hGjQRz3ZvD327qvlKHkH7PGq1omy3UUFyiCspUg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GkrKHB5Y;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6CFD9606A320
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 23:10:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6CFD9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=GkrKHB5Y
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796080238; x=1827616238;
  h=date:from:to:cc:subject:message-id;
  bh=GJE5vggYwKg1BTesHZCk/JiKZGugO38cTuOu4Doeilc=;
  b=GkrKHB5YPtE9sPfk+ud+4+kJndM1q1ykbLbABTz42dbTMKhgt6tkD+gE
   CdGAQOREWO6bakunfviT5grIyqqflYuJJ8C0nd+/kr78qJyA21gooeuLp
   Z32E5gsGTbnSzWHAxHoMmrIu9rOsz2pSBVHSE4edpbdGQMx3RSv95cHZf
   EQW8+gB7njMjs7JDXyWwLi85LsLN3GURAkpaIhwFE4tPIHqGEDGU+Bof1
   58/ZgJyIVa9GdgksCLF/TbgTQX+0LnZKh4Srt9eKX+1oo0DhrQHcKvu/Q
   MNmTudLxTzqJMv8hKp3qko88CFgJ5f3q/6iV3UnioEw9DZcat4g06Pe7z
   A==;
X-CSE-ConnectionGUID: XQZ0LcIFSDqoRsYDWRRh+A==
X-CSE-MsgGUID: Rf4EG0nWThOid5SFKdTM+g==
X-IronPort-AV: E=McAfee;i="6800,10657,11982"; a="5031237"
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="5031237"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Nov 2026 15:10:37 -0800
X-CSE-ConnectionGUID: eoVoci29T0GdR/xBNjxxiQ==
X-CSE-MsgGUID: LZLpXO6gTwyKQXQ7la+vDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,243,1787036400"; 
   d="scan'208";a="14726929"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 30 Nov 2026 15:10:36 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYAW1-000000001U2-4Afc;
	Mon, 30 Nov 2026 23:10:33 +0000
Date: Tue, 01 Dec 2026 00:10:05 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/iio/adc/axiado_saradc.c:258:9: sparse: warning:
 Initializer entry defined twice
Message-ID: <20261201000800.5x7HpnA5-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/iio/adc/axiado_saradc.c:258:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Petar Stepanovic <pstepanovic@axiado.com>
CC: Jonathan Cameron <jonathan.cameron@oss.qualcomm.com>
CC: Joshua Crofts <joshua.crofts1@gmail.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   19cc08c1a6a650f8e54c0461ff198be6448f425d
commit: 02f4bd272bf7be0edb54dec921d64af866b411b8 iio: adc: add Axiado SARADC driver
date:   3 months ago
:::::: branch date: 2 hours ago
:::::: commit date: 3 months ago
config: sh-randconfig-r2309-20261130 (https://download.01.org/0day-ci/archive/20261201/20261201000800.5x7HpnA5-lkp@intel.com/config)
compiler: sh4-linux-gcc (GCC) 16.2.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201000800.5x7HpnA5-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 02f4bd272bf7 ("iio: adc: add Axiado SARADC driver")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201000800.5x7HpnA5-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/iio/adc/axiado_saradc.c:258:9: sparse: warning: Initializer entry defined twice
   drivers/iio/adc/axiado_saradc.c:262:9: sparse:   also defined here

vim +258 drivers/iio/adc/axiado_saradc.c

02f4bd272bf7be Petar Stepanovic 2026-08-10  252  
02f4bd272bf7be Petar Stepanovic 2026-08-10  253  static const struct of_device_id axiado_saradc_match[] = {
02f4bd272bf7be Petar Stepanovic 2026-08-10  254  	{
02f4bd272bf7be Petar Stepanovic 2026-08-10  255  		.compatible = "axiado,ax3000-saradc",
02f4bd272bf7be Petar Stepanovic 2026-08-10  256  		.data = &ax3000_saradc_data,
02f4bd272bf7be Petar Stepanovic 2026-08-10  257  	},
02f4bd272bf7be Petar Stepanovic 2026-08-10 @258  	{
02f4bd272bf7be Petar Stepanovic 2026-08-10  259  		.compatible = "axiado,ax3005-saradc",
02f4bd272bf7be Petar Stepanovic 2026-08-10  260  		.data = &ax3005_saradc_data,
02f4bd272bf7be Petar Stepanovic 2026-08-10  261  	},
02f4bd272bf7be Petar Stepanovic 2026-08-10  262  	{ }
02f4bd272bf7be Petar Stepanovic 2026-08-10  263  };
02f4bd272bf7be Petar Stepanovic 2026-08-10  264  MODULE_DEVICE_TABLE(of, axiado_saradc_match);
02f4bd272bf7be Petar Stepanovic 2026-08-10  265  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
