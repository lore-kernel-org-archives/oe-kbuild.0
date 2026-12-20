Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797762303;
	b=AZZmSjr2hQ1soZ8deKSXWK1lLOxzI3BPl5JtHc5shrSQB5H+KQe9f7C4yrmPYAbU7XFV
	 UhEpa84SmGxBNXRlXQqRJevDX1RYSxg0855tUlnC6dRKXzVidlnmOmCIMQ3LqWSYJa7F1
	 ASEFIVjoNIrJ+G9PVMUQYgO8Ndyn0FnGP5CPYIRgBgWep3R6kei6dTUcYqzmSQa9ug7Oi
	 TPuCqG96JzanDiTQXzDBqalr7s5gxyTAvD3HQoPqE/XqgPKmxULopdpoR0LPwJ26kfP6F
	 pqvBHjnpZqu0r/Y4OWSwWw5PNhlF8jmQrmk+/9ubpuO/pRnACNZXGlUIF2EML5e9YBw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797762303;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=pJhjRqHKutqhTyHQmGC5nE1+P62rOrZz8EOSe4zGejo=;
	b=hRo8ZEhWTYFS85YNnNIr1M68QSsn/JP0CzhYp+jJ7uYdXhbxU/nN+vD4Ll+5s4R2NAD0
	 9wgDgzjfY8F6ro2XBLD3QvRAr9MbNqRI2PdYA1toG4xqD3Hk5EID+/DTtl9p4DiiQbpa4
	 KELffOJ1qOAieXpfQ8aqRTpCmfDTpYelq03OuLeuzNDNJtacJZZy5oTJioWra94lefhLy
	 E4y5L/bq82s2M6vPUCFa3NNQ9lR/ncDc7vJv/ZEp8V5jPA6llk+XyAfVz24YX4BFAtia0
	 uBNoFGTWwEzec9HUAsEf4AKkSQDRZcnJOfhyDMcTZ/QYNk7gmmQ5QCU4H24YpDl66Hg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aF6X9Tf6;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA468606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 10:25:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA468606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aF6X9Tf6
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797762303; x=1829298303;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=pJhjRqHKutqhTyHQmGC5nE1+P62rOrZz8EOSe4zGejo=;
  b=aF6X9Tf6csRc44EHyoW9+L1L/zgYlgYq+1Xf3PpYQGO8Cx29BIxmba6B
   Xe68g+J7wEwucPKNsUfBhNXFgFzDxzcNlsWq1wYGiGTVWsJ0LzPtErmY3
   1eZVir6FrwCc/A1x9tGPCuXqSXoTj/B1v3sNlXtRNQnrD9BRzFgt79dCw
   MsAPGf2RwzND2r1niHHohaoEQkSkzTuLptysuxSu/6kW+hzbQedFQZlv+
   aFWaeLMBc/t2WrfgwxyKsWSn+9tqJD+O1Ne0Mnp+QWTX/nKWqRfee5Xyh
   00S5e2xre+hZ9IsUQCRNezFZ0utZV+5xjGNq/I7SHPK1onjQIXNolVcLG
   w==;
X-CSE-ConnectionGUID: WDbok8/ySAu2afCcsnFfsA==
X-CSE-MsgGUID: de/73LsZSvyzHiokRDoDpw==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6932445"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6932445"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 02:25:02 -0800
X-CSE-ConnectionGUID: 8g21oJafS4mMQ4do2csrug==
X-CSE-MsgGUID: VCFN+e45RtStdN1jNGehWw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="20096478"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 20 Dec 2026 02:25:02 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfE67-0000000004R-1TsR;
	Sun, 20 Dec 2026 10:24:59 +0000
Date: Sun, 20 Dec 2026 11:24:02 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v4 3/4] drm/intel-display: introduce new kernel module
 for Intel display
Message-ID: <20261220111741.F3EPAtqA-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <7bdadd57b7701922b02f897e3ab57047880cf093.1797528775.git.jani.nikula@intel.com>
References: <7bdadd57b7701922b02f897e3ab57047880cf093.1797528775.git.jani.nikula@intel.com>
TO: Jani Nikula <jani.nikula@intel.com>
TO: intel-gfx@lists.freedesktop.org
TO: intel-xe@lists.freedesktop.org
CC: dri-devel@lists.freedesktop.org
CC: jani.nikula@intel.com
CC: jeevan.b@intel.com

Hi Jani,

kernel test robot noticed the following build errors:

[auto build test ERROR on 8edd09dce60210eccc19c11e1842f281183027a3]

url:    https://github.com/intel-lab-lkp/linux/commits/Jani-Nikula/drm-xe-display-remove-xe-display-kunit-tests/20261217-193613
base:   8edd09dce60210eccc19c11e1842f281183027a3
patch link:    https://lore.kernel.org/r/7bdadd57b7701922b02f897e3ab57047880cf093.1797528775.git.jani.nikula%40intel.com
patch subject: [PATCH v4 3/4] drm/intel-display: introduce new kernel module for Intel display
:::::: branch date: 3 days ago
:::::: commit date: 3 days ago
config: powerpc-randconfig-2200-20261220 (https://download.01.org/0day-ci/archive/20261220/20261220111741.F3EPAtqA-lkp@intel.com/config)
compiler: powerpc-linux-gcc (GCC) 11.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220111741.F3EPAtqA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261220111741.F3EPAtqA-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'cfb_copyarea' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'fb_io_read' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'cfb_imageblit' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'fb_io_write' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'cfb_fillrect' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
