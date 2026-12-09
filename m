Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796812371;
	b=xdvM11XUwsxQBy3rc+b+fKrKjbRL9WbS5PvUZelKOfN7jOQBTT/kd9dvCnl+5KWxZXRn
	 74HMXxFNBJPITX5671NWShwwKHao2Q5HI3hxjU6gT1eXKuHNfCabN89D697slw6zzQeBC
	 IlFN/x5Qk+6aHr9rcNVFg8A83McH9mQgSSAqJvaNmQHXW9QBOfzfgaiUySJYq32mAXuIW
	 k4uDLxbVsHZqZphKmUSkd8ek7aDzlFqS0rpm8b/AnRcER71ss3KsxiTxrzRpYOLrkXVX1
	 QOf7/zy8pz5xouEpofP7ZrBAz93bNOHDgvu2RKh0EsiMDU22BPF7Sksfg/fdiUjvq9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796812371;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=TJD7De6yvdaQDRPnnWwsG0gnId391ionviSeVBXXAE4=;
	b=18+qQQuZqYOT8BLyx93F/MSx39SF6cvPH6GlH9lKrS4/c4ouP2es/wQY3MVXRGjA7esB
	 /XG3VgJ1O8l9rjFU03uhzt7qReK10dvFwDdfiKVyhrd0eBHBxOtj7SuK2+o5BLIHerJiy
	 FywcIoSm8qd9DU3fxeNlOQVy+CZCQVpXZpWDD0uvryRAH9DU1i1JCuXSZthmo8ybgaHOQ
	 6Z5IujzGkxp6LzW/Q1myJwsqwCeuUXa0mC/+vC8mj3572xcwlFeCVfZSgRAi/SYEY/qRw
	 QoZHAEqMdlcUWqF2l+QxlGO2uEMONfjXwP9UzVdIKYR3VEW2yzHalr2kRkV/UKMi6sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kPbJsAi3;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5583606A32F
	for <oe-kbuild@lists.linux.dev>; Wed,  9 Dec 2026 10:32:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5583606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=kPbJsAi3
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796812370; x=1828348370;
  h=date:from:to:cc:subject:message-id;
  bh=TJD7De6yvdaQDRPnnWwsG0gnId391ionviSeVBXXAE4=;
  b=kPbJsAi3dcuyp0rA7dqLDx1IeVx5WD8sQVec06nJOrP/AizckhBBSfM1
   cZBcI2xJ3XoAhb8VAJz40J2QMWYa2DHVFv1pRTXnpFuw4vn8Gmq7pPYy7
   cG4e7KGI9Xa8cC7vhOm4fgvNE63mw7clCqIs21T/YJdgGftYlQFtwDjXx
   R+AiXqfl9LSq1Dqljj84YXBFbwnxNJJaTBtQR2Qm03T9rzbJxTpj6ursY
   7hBsOM7fcEkhiUJ8XO5FbUJzZDdn78PJ6k2UbFF13nKCvlQralGCsQSTA
   6cGiO9nvk77sb6+Cp7+FR/C2fG56tlzHTj7u31W3XExMFQyAJNeVUkIoH
   A==;
X-CSE-ConnectionGUID: 1uYQPS9hT+u2ozH0Afddxw==
X-CSE-MsgGUID: 380JoGezSiaSlRMNCwjMZg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5796549"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5796549"
Received: from orviesa002.jf.intel.com ([10.64.159.142])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 02:32:50 -0800
X-CSE-ConnectionGUID: EHAI/HiHSAuXMO7hs8EnBA==
X-CSE-MsgGUID: MQRJqWhxQi+Wi+cHLQTZ0g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="15262375"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa002.jf.intel.com with ESMTP; 09 Dec 2026 02:32:48 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbEyc-000000001F7-0wvz;
	Wed, 09 Dec 2026 10:32:46 +0000
Date: Wed, 09 Dec 2026 11:32:28 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: sound/soc/intel/common/soc-acpi-intel-sdca-quirks.c:32:
 undefined reference to `sdca_device_quirk_match'
Message-ID: <20261209112804.UK5clmp1-lkp@intel.com>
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
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Srinivas Kandagatla <srinivas.kandagatla@oss.qualcomm.com>
CC: Mark Brown <broonie@kernel.org>

Hi Srinivas,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   b83b037f934ea2bca81cc159e11e6814bb435ac7
commit: 677507a5303a6716d9e0bbf3a8ba8c0f27391ab2 ASoC: SDCA: allow building without ACPI
date:   2 months ago
:::::: branch date: 16 hours ago
:::::: commit date: 2 months ago
config: arm-randconfig-r2102-20261209 (https://download.01.org/0day-ci/archive/20261209/20261209112804.UK5clmp1-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 10.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261209/20261209112804.UK5clmp1-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 677507a5303a ("ASoC: SDCA: allow building without ACPI")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261209112804.UK5clmp1-lkp@intel.com/

All errors (new ones prefixed by >>):

   arm-linux-gnueabi-ld: sound/soc/intel/common/soc-acpi-intel-sdca-quirks.o: in function `snd_soc_acpi_intel_sdca_is_device_rt712_vb':
>> sound/soc/intel/common/soc-acpi-intel-sdca-quirks.c:32: undefined reference to `sdca_device_quirk_match'


vim +32 sound/soc/intel/common/soc-acpi-intel-sdca-quirks.c

5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  14  
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  15  /*
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  16   * Pretend machine quirk. The argument type is not the traditional
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  17   * 'struct snd_soc_acpi_mach' pointer but instead the sdw_intel_ctx
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  18   * which contains the peripheral information required for the
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  19   * SoundWire/SDCA filter on the SMART_MIC setup and interface
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  20   * revision. When the return value is false, the entry in the
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  21   * 'snd_soc_acpi_mach' table needs to be skipped.
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  22   */
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  23  bool snd_soc_acpi_intel_sdca_is_device_rt712_vb(void *arg)
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  24  {
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  25  	struct sdw_intel_ctx *ctx = arg;
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  26  	int i;
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  27  
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  28  	if (!ctx)
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  29  		return false;
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  30  
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  31  	for (i = 0; i < ctx->peripherals->num_peripherals; i++) {
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16 @32  		if (sdca_device_quirk_match(ctx->peripherals->array[i],
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  33  					    SDCA_QUIRKS_RT712_VB))
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  34  			return true;
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  35  	}
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  36  
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  37  	return false;
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  38  }
cdd30ebb1b9f361 Peter Zijlstra       2024-12-02  39  EXPORT_SYMBOL_NS(snd_soc_acpi_intel_sdca_is_device_rt712_vb, "SND_SOC_ACPI_INTEL_SDCA_QUIRKS");
5703ab86ff7bf07 Pierre-Louis Bossart 2024-10-16  40  

:::::: The code at line 32 was first introduced by commit
:::::: 5703ab86ff7bf079aa1ddf7a65b9727d0249383a ASoC: Intel: soc-acpi: add is_device_rt712_vb() helper

:::::: TO: Pierre-Louis Bossart <pierre-louis.bossart@linux.intel.com>
:::::: CC: Mark Brown <broonie@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
