Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796023676;
	b=oJHSsgEy28r1KXEqu63LFAMwhURsK3Xtn3o77Gy1oyREQR7ZguQmNIIlPP3lqG1aBUl1
	 1hkJGj1pP3g9e5nM4knUEDNnqx29SRKU5Zo21vMLSKN1a2F2YvoYtVKwfHsU/A6GTwrYX
	 kQtnvzUIWXLNynJFvXx+cZW3HcmTGhCz2LAhaIBgXuiLsBf0D4Zl1jnfzWIEMLntr2zY9
	 yjzeP+cGO94nQVBf+5KyG88zZcwns4mLCR2/wihjJGeq5MclUbxkAxHAsNeuI7yqbHVYj
	 Hz1zy0SOQn4i+xwK5sNL4zVZ/5mMuy9gje5pALRzO3GvAaGyt7Q6GhhMF78Ci+YdGJg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796023676;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=GDSwubowl7mWFRcsscvNCnOQWla5Mf0zJs8Nv5ukpIU=;
	b=e5/4yzcmbLnRS4VoxxTmY2YHWHUBDt9vUmApKz0LCVSBHyZkbdPPkoxXXgejwlIk15Ct
	 IWPPbaVf8KyajP5nKnt8CyqLxELWG8TiE1ATJ1JP3wknEfshCRlDmlQ1mETrUvOnfdAQQ
	 xjAmKYhYfzCVlYyTfAAwUgD2PwXTc31oKaE/iZ9C9ec+ZPjsrSNThypOvGfbUT/KOocPa
	 J0p93T02BjbVRqfFjILFoUJw0Pv3Ss4LDi04PO/vRJSPY9cj7yZhdHApZXLNPD+EMGBOV
	 KAEguV9suUmWw+DA0OjQuuXoQo+UOJVciENZ95kVaJASRuWTbLJPcKhcsX5kqQyutiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sl3eWK0j;
	arc=none smtp.remote-ip=192.198.163.19
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 94C3A606A31C
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 07:27:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 94C3A606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Sl3eWK0j
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796023675; x=1827559675;
  h=date:from:to:cc:subject:message-id;
  bh=GDSwubowl7mWFRcsscvNCnOQWla5Mf0zJs8Nv5ukpIU=;
  b=Sl3eWK0jd3a40suQKJFPhN+F8XhzC1AFUxpgGTTQ8U5e+XBShAbYzPdg
   pJtlJxB5xE3niJngRlbt4OllFYrGy6pcaqrvuuPH8rRg0o4pLP60sHT/9
   XfIvfm3pjtccyqgV/3pHixxsdCBF9gjuPLIV8KvcuYJRHWdWeK/u6AQRS
   J2mwrruGlzSh4tWJZ4l9N8snDMl7qz3GoS/M92oJd/on5p4ps/qckAnCs
   aW9OrL++YCyCoTkgqLlMcQnusrAR9/MotDlS58O2w7LoqD3iftyJ1wbpz
   ljlKKToofgXhv3z4WSVrFy17cmacM4WQ5MQqA7aAX8lDt7ERvl5qKRl+0
   g==;
X-CSE-ConnectionGUID: llOOFRwETCqNI62+sbPK0w==
X-CSE-MsgGUID: +SCVzLfbR2OkA7ET3Xm41A==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4860922"
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="4860922"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa113.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 23:27:55 -0800
X-CSE-ConnectionGUID: urG5U9GsQCCfxzXGjUn8eA==
X-CSE-MsgGUID: DoWWVNAfSTag2+sCuj8sPQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,242,1787036400"; 
   d="scan'208";a="13098020"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa003.fm.intel.com with ESMTP; 29 Nov 2026 23:27:54 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXvnk-000000001JK-0JGi;
	Mon, 30 Nov 2026 07:27:52 +0000
Date: Mon, 30 Nov 2026 08:27:43 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [krzk:next/dt64 12/14]
 arch/arm64/boot/dts/exynos/exynos850-a217f.dtb: /soc@0/adc@11c40000: failed
 to match any schema with compatible: ['samsung,exynos850-adc']
Message-ID: <20261130082249.KglyGheD-lkp@intel.com>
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
:::::: Manual check reason: "dtcheck: binding changes may go via different trees"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Alexey Klimov <alexey.klimov@linaro.org>
CC: Krzysztof Kozlowski <krzk@kernel.org>
CC: Peter Griffin <peter.griffin@linaro.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/krzk/linux.git next/dt64
head:   9fc107eb98607171cc06f6a0cc429c73ed285e33
commit: 1102ea95e82f4ad17cf914d46f3f7e2bdaee1a68 [12/14] arm64: dts: exynos850: add ADC node
:::::: branch date: 21 hours ago
:::::: commit date: 21 hours ago
config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261130/20261130082249.KglyGheD-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 16.2.0
dtschema: 2026.10.dev9+g7453fd0b0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261130/20261130082249.KglyGheD-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261130082249.KglyGheD-lkp@intel.com/

dtcheck warnings: (new ones prefixed by >>)
>> arch/arm64/boot/dts/exynos/exynos850-a217f.dtb: /soc@0/adc@11c40000: failed to match any schema with compatible: ['samsung,exynos850-adc']
--
>> arch/arm64/boot/dts/exynos/exynos850-e850-96.dtb: /soc@0/adc@11c40000: failed to match any schema with compatible: ['samsung,exynos850-adc']

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
