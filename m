Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798042715;
	b=xbT/purzlBv9aS86E4x1PcvE86cR4bon2JtwrjWbZdY6vO46chxlFIAHkPe8rq28y/RY
	 If05GBmBFqjusA9FQatodHXuoTNKV8oWFHsYem9pe+swBk9owZZWWlJkwsK8gf8XLRn/S
	 6/uoQnFWSbM4bGjWiZ0EMd1tqRYh2NyIPYdtyFjC7SWc6otbbRF/n3fl3XBINj0XxPWdy
	 xRru+PUesrWmhebKSXJ+RMJVsUevl+PxthSClpmRwlnq83oQ7ayivWOaSCKIuzCIW02Pq
	 s4ahs0479QPP6O4tCJPFeJdU0S19I2XyWFXxZ3Uz1oTxZL0dsKQ9AsJ6h5VNQrwDiBQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798042715;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=zZmFsxkl9B2XIkLp4zl8sgZMCoN9DhBlps3UGq1wdaE=;
	b=3jaIWeNc+Pp3odsPWYAlATS6hPzkwJZejA0M7/NdRiWszvTLGelZ0G+wndkcna1wC+2O
	 4SDf4fbrRkb98gIZNdki7k8lprJJQQSIRa1Th9hMah9GHejxWPVw+lsauhY5znwo9rZi/
	 fBv/+OqcsPD5wTO/MOrNO0/knzCU9aDamLJid/c84uru5qIVLyk1RBZsfQEPdwP+Ow1C8
	 3Hc2jH/iiJWhCJyBvRpZ4hT466cZset0wWbBWS1DznoA6czhjIm30JuJBev8OofWGkD0G
	 yubR0rervTmrO5J+h7w6VXpFx2aQ4WTtNTqpaOEnGDYOPlnThyvz6a4pa/S86uCANcg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n06LsTzP;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6AB8C606A31A
	for <oe-kbuild@lists.linux.dev>; Wed, 23 Dec 2026 16:18:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6AB8C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=n06LsTzP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798042716; x=1829578716;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=zZmFsxkl9B2XIkLp4zl8sgZMCoN9DhBlps3UGq1wdaE=;
  b=n06LsTzPv4I79c2vlh6ehj+oi/xE8g0SYgX/uJVJo9Y5PLivYMn9Sv+U
   94Ub9OXN3keE405IyUr2YOO4P+QVelFNpvdlN38yj0QAkyb97/64rLF0J
   L9RzH9yA7/cUTVhRrea9YIWeEbOgoCi0KXzY7rz983gz++vyEI437TGBX
   KcA6WX3SjArb15uTkkkW0uNqihDZF88ykdXrhFxeF5y/gnftCFxPV8v/Y
   a9X1zpYiVGtjF0+usqnQ8dSG+fmhHluEMVkyf+ICeYbsSA5LWwZ2DS92u
   DhDc5jg9TfYQRl510PZtq8XJ+mNftJMXvHw3ErfCrKBgJaCEi9oEE77Y0
   g==;
X-CSE-ConnectionGUID: Ee7MSA9AQseyRM9wDtRB0Q==
X-CSE-MsgGUID: d2Yhm8FtRA6Y8Y7Wau45/Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7049735"
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="7049735"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 08:18:35 -0800
X-CSE-ConnectionGUID: Kv2f2kf/RYOv53i2zvRVdA==
X-CSE-MsgGUID: lZAp8QWSSv2F44npkSsv9A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,122,1794902400"; 
   d="scan'208";a="20989897"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 23 Dec 2026 08:18:33 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgP2t-000000001O7-0Rnb;
	Wed, 23 Dec 2026 16:18:31 +0000
Date: Wed, 23 Dec 2026 17:17:41 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH RESEND v4] ARM: npcm: Add CPU hotplug callbacks for kexec
 support
Message-ID: <20261223171135.Y8kbZoE2-lkp@intel.com>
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

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261222015316.1546428-1-william@wkennington.com>
References: <20261222015316.1546428-1-william@wkennington.com>
TO: "William A. Kennington III" <william@wkennington.com>
TO: Andrew Jeffery <andrew@codeconstruct.com.au>
TO: Avi Fishman <avifishman70@gmail.com>
TO: Tomer Maimon <tmaimon77@gmail.com>
TO: Tali Perry <tali.perry1@gmail.com>
TO: Russell King <linux@armlinux.org.uk>
CC: Patrick Venture <venture@google.com>
CC: Nancy Yuen <yuenn@google.com>
CC: Benjamin Fair <benjaminfair@google.com>
CC: openbmc@lists.ozlabs.org
CC: linux-arm-kernel@lists.infradead.org
CC: linux-kernel@vger.kernel.org

Hi William,

kernel test robot noticed the following build warnings:

[auto build test WARNING on soc/for-next]
[also build test WARNING on linus/master v7.4 next-20261221]
[cannot apply to arm/for-next arm/fixes]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/William-A-Kennington-III/ARM-npcm-Add-CPU-hotplug-callbacks-for-kexec-support/20261222-015316
base:   https://git.kernel.org/pub/scm/linux/kernel/git/soc/soc.git for-next
patch link:    https://lore.kernel.org/r/20261222015316.1546428-1-william%40wkennington.com
patch subject: [PATCH RESEND v4] ARM: npcm: Add CPU hotplug callbacks for kexec support
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: arm-randconfig-r2108-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223171135.Y8kbZoE2-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 12.5.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261223171135.Y8kbZoE2-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> arch/arm/mach-npcm/platsmp.c:108:14-35: WARNING: opportunity for ARRAY_END

vim +108 arch/arm/mach-npcm/platsmp.c

94160556b49645d William A. Kennington III 2026-12-22  105  
94160556b49645d William A. Kennington III 2026-12-22  106  static void npcm7xx_cpu_die(unsigned int cpu)
94160556b49645d William A. Kennington III 2026-12-22  107  {
94160556b49645d William A. Kennington III 2026-12-22 @108  	u64 *stack = npcm7xx_cpu_die_stack +
94160556b49645d William A. Kennington III 2026-12-22  109  		     ARRAY_SIZE(npcm7xx_cpu_die_stack);
94160556b49645d William A. Kennington III 2026-12-22  110  
94160556b49645d William A. Kennington III 2026-12-22  111  	local_fiq_disable();
94160556b49645d William A. Kennington III 2026-12-22  112  
94160556b49645d William A. Kennington III 2026-12-22  113  	asm volatile("mov\tsp, %0\n\t"
94160556b49645d William A. Kennington III 2026-12-22  114  		     "mov\tfp, #0\n\t"
94160556b49645d William A. Kennington III 2026-12-22  115  		     "bx\t%1"
94160556b49645d William A. Kennington III 2026-12-22  116  		     :
94160556b49645d William A. Kennington III 2026-12-22  117  		     : "r" (stack), "r" (npcm7xx_cpu_reset)
94160556b49645d William A. Kennington III 2026-12-22  118  		     : "memory");
94160556b49645d William A. Kennington III 2026-12-22  119  
94160556b49645d William A. Kennington III 2026-12-22  120  	unreachable();
94160556b49645d William A. Kennington III 2026-12-22  121  }
94160556b49645d William A. Kennington III 2026-12-22  122  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
