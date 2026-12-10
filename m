Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796865014;
	b=N060OGCWqvh6iPZxO+F3wB5X3vjkMFd7HaxLoqPnxci1M5sUwI/pbLfigdvzGsMry3uy
	 cHOePnpws2zdvOLMuBI78PsZ7fSNiGNSfXm2NsRQrqFm805odN2EjPT3u9IYP+qGf/95G
	 bVx96WWw1QL9bXGTdTOIgri+mYDkP0WtmAq4qwuuRqvn4GqbnJOza5uGIAvPHit+lEvW3
	 aRFmAUDO5rpUpCRNELivTl0LMdOi75VtYYAulaDqc5KEQBd5uuhqYf1o742n9O9r5iML9
	 yH8UJsQM19FILUhgsfTo6uaqxpjThKr3m9hRwTsm7cfzmlhDWdqz/sPCAJEir9VWlkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796865014;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=QAuUAhTA8xde86n0+U59VUxThzzgIwEa1OJcQMA6LGk=;
	b=Yn2LHSEDAbHYQsHI2m96P2WgeRlKxfJhvISSDAIk2Liukhelr3zO83RNoNxT1jvuAS/w
	 AIza9GbsV2d5lUMan/Oif/o0e87iA17eQKQBxmcEHYbFBy/k14Mur4wvNayw5bUq+jUrI
	 ukrIcPfiOIEElJpJVh8W2c7o84MU7nZJiYjNPmDqOPJP/3d7EUYc1YGkqTaB5BWJZakzf
	 DaLFiJNwrdMo/44tfi3t4ytmF4XGRpPtKNem6vuuMCBLHUcpxUPQuiHEViYytsFxrBkCh
	 n1RALO95fx7qLcbyzCYovewezkGjYaoMpcNBHY78aLt617seKR+naD783f7TtoAHNiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BSF07cLT;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6E6CC606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 10 Dec 2026 01:10:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6E6CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BSF07cLT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796865014; x=1828401014;
  h=date:from:to:cc:subject:message-id;
  bh=QAuUAhTA8xde86n0+U59VUxThzzgIwEa1OJcQMA6LGk=;
  b=BSF07cLTLnfhIzOGx3EQzudSbpiKvTD4xksoIj/CO2JUQ96NpEqwFU/E
   jhmr2PfmiYXkKdxJgQHfW9UoLfyQipo5Hzbyrwrd2FaHYV2QK3FYahpvt
   8X1qGFwD5wQfsc68TQb4qFF/ID5ukQOiR7M53Dx/cTCxKfDR6RGwoRKsm
   9VbYC4a8+zQb1M+6gDlGFRQILp3y3jtnK82ts4n/3beBNx2JUhPPJFyaY
   /olTwEP7BDMU73TCVCTzmDs35l7qxr41Tf3QfIBF+9kqKAK441l/w7tX6
   WjrxErxppXKO/+hjn2RDzhnXWUhifjVTJywexKMuQuavEzR2fFRY+HDbG
   w==;
X-CSE-ConnectionGUID: Ib/szd0VTkayxyXH+iUtkg==
X-CSE-MsgGUID: drduy285S4mixoaWUSekcg==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5704166"
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="5704166"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 09 Dec 2026 17:10:13 -0800
X-CSE-ConnectionGUID: ZDJ8z9z+Q0Ozhg17Mxtsig==
X-CSE-MsgGUID: yRdloIj7TnOhTDW2Sdk3tw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,87,1794902400"; 
   d="scan'208";a="17401685"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa013.fm.intel.com with ESMTP; 09 Dec 2026 17:10:12 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbSfh-000000001P5-3wM2;
	Thu, 10 Dec 2026 01:10:09 +0000
Date: Thu, 10 Dec 2026 02:09:27 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [broonie-ci:i2c-agi 4/5] include/linux/printk.h:444:48:
 warning: pointer/integer type mismatch in conditional expression
Message-ID: <20261210020508.CRJQBs9s-lkp@intel.com>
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
TO: Mark Brown <broonie@kernel.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/broonie/ci.git i2c-agi
head:   5e999178f7b09d07e75499bef82be65c7c4a74c9
commit: b600d117e9c288b5b0e4bac318179bcf7165d586 [4/5] i2c: dwc-adv: Allow clock rate to be specified in match data
:::::: branch date: 6 hours ago
:::::: commit date: 6 hours ago
config: microblaze-randconfig-2200-20261210 (https://download.01.org/0day-ci/archive/20261210/20261210020508.CRJQBs9s-lkp@intel.com/config)
compiler: microblaze-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261210/20261210020508.CRJQBs9s-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261210020508.CRJQBs9s-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from include/asm-generic/bug.h:31,
                    from ./arch/microblaze/include/generated/asm/bug.h:1,
                    from include/linux/bug.h:5,
                    from include/linux/instrumented.h:10,
                    from include/linux/atomic/atomic-instrumented.h:17,
                    from include/linux/atomic.h:82,
                    from include/asm-generic/bitops/lock.h:5,
                    from include/asm-generic/bitops.h:31,
                    from ./arch/microblaze/include/generated/asm/bitops.h:1,
                    from include/linux/bitops.h:67,
                    from include/linux/kernel.h:23,
                    from include/linux/clk.h:13,
                    from drivers/i2c/busses/i2c-dwc-adv.c:17:
   drivers/i2c/busses/i2c-dwc-adv.c: In function 'dwc_adv_i2c_probe':
>> include/linux/printk.h:444:48: warning: pointer/integer type mismatch in conditional expression
        .fmt = __builtin_constant_p(_fmt) ? (_fmt) : NULL, \
                                                   ^
   include/linux/printk.h:478:2: note: in expansion of macro '__printk_index_emit'
     __printk_index_emit(fmt, level, subsys_fmt_prefix)
     ^~~~~~~~~~~~~~~~~~~
   include/linux/dev_printk.h:105:2: note: in expansion of macro 'printk_index_subsys_emit'
     printk_index_subsys_emit("%s %s: ", level, fmt)
     ^~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/dev_printk.h:109:3: note: in expansion of macro 'dev_printk_index_emit'
      dev_printk_index_emit(level, fmt);   \
      ^~~~~~~~~~~~~~~~~~~~~
   include/linux/dev_printk.h:156:2: note: in expansion of macro 'dev_printk_index_wrap'
     dev_printk_index_wrap(_dev_warn, KERN_WARNING, dev, dev_fmt(fmt), ##__VA_ARGS__)
     ^~~~~~~~~~~~~~~~~~~~~
   drivers/i2c/busses/i2c-dwc-adv.c:1299:4: note: in expansion of macro 'dev_warn'
       dev_warn("Failed to set clock to %ukHz: %d\n",
       ^~~~~~~~
   In file included from include/linux/device.h:15,
                    from include/linux/acpi.h:15,
                    from include/linux/i2c.h:13,
                    from drivers/i2c/busses/i2c-dwc-adv.c:22:
   drivers/i2c/busses/i2c-dwc-adv.c:1299:13: error: passing argument 1 of '_dev_warn' from incompatible pointer type [-Werror=incompatible-pointer-types]
       dev_warn("Failed to set clock to %ukHz: %d\n",
                ^~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   include/linux/dev_printk.h:110:11: note: in definition of macro 'dev_printk_index_wrap'
      _p_func(dev, fmt, ##__VA_ARGS__);   \
              ^~~
   drivers/i2c/busses/i2c-dwc-adv.c:1299:4: note: in expansion of macro 'dev_warn'
       dev_warn("Failed to set clock to %ukHz: %d\n",
       ^~~~~~~~
   include/linux/dev_printk.h:52:37: note: expected 'const struct device *' but argument is of type 'char *'
    void _dev_warn(const struct device *dev, const char *fmt, ...);
                   ~~~~~~~~~~~~~~~~~~~~~^~~
   drivers/i2c/busses/i2c-dwc-adv.c:1300:16: warning: passing argument 2 of '_dev_warn' makes pointer from integer without a cast [-Wint-conversion]
         match_data->clk_khz, ret);
         ~~~~~~~~~~^~~~~~~~~
   include/linux/dev_printk.h:110:16: note: in definition of macro 'dev_printk_index_wrap'
      _p_func(dev, fmt, ##__VA_ARGS__);   \
                   ^~~
   include/linux/dev_printk.h:156:54: note: in expansion of macro 'dev_fmt'
     dev_printk_index_wrap(_dev_warn, KERN_WARNING, dev, dev_fmt(fmt), ##__VA_ARGS__)
                                                         ^~~~~~~
   drivers/i2c/busses/i2c-dwc-adv.c:1299:4: note: in expansion of macro 'dev_warn'
       dev_warn("Failed to set clock to %ukHz: %d\n",
       ^~~~~~~~
   include/linux/dev_printk.h:52:54: note: expected 'const char *' but argument is of type 'u32' {aka 'const unsigned int'}
    void _dev_warn(const struct device *dev, const char *fmt, ...);
                                             ~~~~~~~~~~~~^~~
   cc1: some warnings being treated as errors


vim +444 include/linux/printk.h

337015573718b1 Chris Down 2021-06-15  432  
337015573718b1 Chris Down 2021-06-15  433  #define __printk_index_emit(_fmt, _level, _subsys_fmt_prefix)		\
337015573718b1 Chris Down 2021-06-15  434  	do {								\
337015573718b1 Chris Down 2021-06-15  435  		if (__builtin_constant_p(_fmt) && __builtin_constant_p(_level)) { \
337015573718b1 Chris Down 2021-06-15  436  			/*
337015573718b1 Chris Down 2021-06-15  437  			 * We check __builtin_constant_p multiple times here
337015573718b1 Chris Down 2021-06-15  438  			 * for the same input because GCC will produce an error
337015573718b1 Chris Down 2021-06-15  439  			 * if we try to assign a static variable to fmt if it
337015573718b1 Chris Down 2021-06-15  440  			 * is not a constant, even with the outer if statement.
337015573718b1 Chris Down 2021-06-15  441  			 */						\
337015573718b1 Chris Down 2021-06-15  442  			static const struct pi_entry _entry		\
337015573718b1 Chris Down 2021-06-15  443  			__used = {					\
337015573718b1 Chris Down 2021-06-15 @444  				.fmt = __builtin_constant_p(_fmt) ? (_fmt) : NULL, \
337015573718b1 Chris Down 2021-06-15  445  				.func = __func__,			\
337015573718b1 Chris Down 2021-06-15  446  				.file = __FILE__,			\
337015573718b1 Chris Down 2021-06-15  447  				.line = __LINE__,			\
337015573718b1 Chris Down 2021-06-15  448  				.level = __builtin_constant_p(_level) ? (_level) : NULL, \
337015573718b1 Chris Down 2021-06-15  449  				.subsys_fmt_prefix = _subsys_fmt_prefix,\
337015573718b1 Chris Down 2021-06-15  450  			};						\
337015573718b1 Chris Down 2021-06-15  451  			static const struct pi_entry *_entry_ptr	\
337015573718b1 Chris Down 2021-06-15  452  			__used __section(".printk_index") = &_entry;	\
337015573718b1 Chris Down 2021-06-15  453  		}							\
337015573718b1 Chris Down 2021-06-15  454  	} while (0)
337015573718b1 Chris Down 2021-06-15  455  

:::::: The code at line 444 was first introduced by commit
:::::: 337015573718b161891a3473d25f59273f2e626b printk: Userspace format indexing support

:::::: TO: Chris Down <chris@chrisdown.name>
:::::: CC: Petr Mladek <pmladek@suse.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
