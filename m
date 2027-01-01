Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.12
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798810790;
	b=1FCLTm14GJPu2wvqIAeul/boxoAAIxkTIMjciUZEOEkGU4mDZm/ehKw/dFkT25LiDvwT
	 x2BKZ6B0UqNc+kO4RRRGQ0tZfu4f7BqXrasHR7GvG1/XwELt+fgBZ9/9eHSnzmX1yvb5R
	 im9oRUyINUYIdxSittLH30bizAisVnwXD1cIlgrPtxuFQv1VCDWWuiZ4i/HpoFjN2/89h
	 PYVXzjlY+x8v0FJhbRGfRVftlC29wzT3tZ45dH5Y9lgsjQGwstO6WtDEP4G3hMp3+aPvJ
	 J96IgAoDXWe0tdMkEomDJCs+/p8R5SvOOu6EbOLldhZlmxkdDIt4vOWZSG4+JdjYJ9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798810790;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=zmiLQhu3viDgssIyHQyGhN3oXNRHCzMeLOsuHmZdPXc=;
	b=vHS8f2kgNTWm/iWrDYcXdo04UXgcGDBbPwgWfNeQKu4cgdpe9xJdzazltBepoGEWsEiH
	 yu1pudu5xHSDn4Wd1wg345WzA6r0ZZfgw/Gyd3UlOHIxv3TPmfk8NJiUGduL+arcaYWZ8
	 xOBsA+hac1qjmNZjfd2m06MhrG7WgnzYh3KsEuy6Se19xodlNh96LU1RrnY1MJdmjZfU1
	 8jZzUwmV5GaoXEcPnx3wsqyV3Z9ah7emzJQro+ly81ulbAVPfb7PnzBO2miXR+epFo6VZ
	 CRrxSaV90otUysFTMZ/2rj+7y/gZqli37PEkwbYurrHY3tfypDcZ1t8d27k4siroPcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zjx2Rb9F;
	arc=none smtp.remote-ip=198.175.65.12
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.12])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C67E2606A31F
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 13:39:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C67E2606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Zjx2Rb9F
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798810790; x=1830346790;
  h=date:from:to:cc:subject:message-id;
  bh=zmiLQhu3viDgssIyHQyGhN3oXNRHCzMeLOsuHmZdPXc=;
  b=Zjx2Rb9FZK3eM7W03N955QRn8+KOxWPMMhEAE28nL81+oWrmY0GZqAze
   XyhzDkCazvcScbm7TQuncSTLA06KYe2wp8olmdxQGS94l5+LGYo8hJR8O
   PKDn46fNtrmMuuBQ2PYwoXCtI6vgMcFpJKEdTzibQzw4mvCZd+3etJXUg
   MDqdNaffQaFIgI0TcW+dKqIaVF7DdzutN4n8lx+/7D/ItksT8i2FeevHE
   VRSwSXPwNp5+F6K1JfGXGkb9PaqvBow527w8DLqDOzQ25OyCxkAuN77r5
   UaLF1CeuSVN65vWy5VfGXVjcetCghoDhWU7d9v7EFZ9F7UDUnay3wA/jI
   Q==;
X-CSE-ConnectionGUID: ToFLpo5FTbSUP9lj4Ih2tw==
X-CSE-MsgGUID: UZixPTSHS6adE3ZC5z0PiA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7589746"
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="7589746"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa104.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Jan 2027 05:39:50 -0800
X-CSE-ConnectionGUID: 8Jmjbaw3QHmJ3CtphLJScg==
X-CSE-MsgGUID: dZrKbvaqREmaxCWz6f3WoA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,140,1794902400"; 
   d="scan'208";a="12626876"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 01 Jan 2027 05:39:49 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjcrC-000000000wp-2MqM;
	Fri, 01 Jan 2027 13:39:46 +0000
Date: Fri, 01 Jan 2027 14:38:47 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [frank-w-bpi-r2-4.14:7.3-main] ERROR: modpost:
 sound/soc/codecs/snd-soc-tas2783-sdw.ko: symbol 'efi' undefined!
Message-ID: <20270101143637.I8ZlGM8v-lkp@intel.com>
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
TO: Frank Wunderlich <frank-w@public-files.de>

tree:   https://github.com/frank-w/BPI-R2-4.14 7.3-main
head:   8470fb3ad9058601a0a26a3948eae8e3cfc6f158
commit: 28114992dd2f03724eb3d024839b3f9f299656d3 ASoC: amd: acp: enable TAS2783 and add RT712-VB SoundWire machine
date:   4 months ago
:::::: branch date: 17 hours ago
:::::: commit date: 4 months ago
config: i386-randconfig-r2307-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101143637.I8ZlGM8v-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-508-g28d5bf99
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20270101/20270101143637.I8ZlGM8v-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 28114992dd2f ("ASoC: amd: acp: enable TAS2783 and add RT712-VB SoundWire machine")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20270101143637.I8ZlGM8v-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: sound/soc/codecs/snd-soc-tas2783-sdw.ko: symbol 'efi' undefined!

Kconfig warnings: (for reference only)
   WARNING: unmet direct dependencies detected for SND_SOC_TAS2783_SDW
   Depends on [n]: SOUND [=y] && SND [=y] && SND_SOC [=y] && SOUNDWIRE [=m] && SND_SOC_SDCA [=y] && EFI [=n]
   Selected by [m]:
   - SND_SOC_AMD_LEGACY_SDW_MACH [=m] && SOUND [=y] && SND [=y] && SND_SOC [=y] && SND_SOC_AMD_ACP_COMMON [=m] && X86 [=y] && PCI [=y] && ACPI [=y] && SOUNDWIRE [=m]

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
