Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464502;
	b=rSQylSvCutoEoxGvZzQx20p3poziF+AjgcNzK3TyBake3KzCJg14bAg7I9NPiD3BnMRT
	 63lbTow0ItgNsjCgI8ysex92SPDPzIRYzM4s/GN5P0hadz2fQKDsNjW5QgUoeCrfB+ay9
	 E3v6Rmyg14aI8wUe25R2IvMg4D49+weTj8TSnYg9GLFoF3APezScU1bMEkSPE3l5gbd5k
	 OYetBnmiAdH32fF8iCTUumZXB8hiAU+YFvz25lGj0FwRHZwNgNfncNAqWljYdc/C4oQWY
	 VVZNAmFbwkCoq5AsWxafNnDOJgcvxHo1eVSy9VAD3UpGcRBkSaMu5M6RxZKK8tRpuow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464502;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=nrhHu+kUQLDavvHIMdRoqMp3o7WHjA8GONTeBgS4rN4=;
	b=hO2QxH+bTHRCfV9+IXcFEsvgWBw8MmDIp/ybb5F/TJGnGhOnOMLbHlvYtdDG/4eODIOb
	 ddtEYvD6AHRKwPybtOb9m1FkjwegFP66rYzFWh7Z+qpo3yl2ae4boXJoDrDT5pRvIA3y3
	 /abX9QeVcp2wcE/X85XV7wUHBrbJF9AkIGXn2lj/FiQGRZPCL1vRsUPVC5XBE9MaHq1T2
	 2ySD0I3mJYFB27oe+dEfn1SKJHRsgnlvSjtXpvu3kcTtveVWrDIZLi72RmxRmkoCtdX23
	 heijh9N9OMsgAUWZ0jOG1/HqMDTqiTCgZKOvffcHcIYXsskE4KU8C3K2naEeNFQXhuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="QLlqoE/d";
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F2FE606A336
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:55:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F2FE606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QLlqoE/d
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464502; x=1828000502;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=nrhHu+kUQLDavvHIMdRoqMp3o7WHjA8GONTeBgS4rN4=;
  b=QLlqoE/dioTinWPwFAVYb9haLZXoq7AtLvM5UY2ETLyEQbyDbFtjiCb0
   ERqrpP+T5+ZQ6wGwD6Ix6ecD35+LOw3TDAiArdPbl2ZrQ1CmWcX+71kYo
   zdilYs080pNcmDKAJ5aGqSxDempBrZsUiB73aRSN5hb+bEyywTYNV8MeK
   TRtt8udfkhkZopEvQ1Pby3DJc3UUtGbH9tmp+oRl1li0OXcl4ILCoyPGv
   Jb4tMb/r0C2wGZOYEbo4fX5PdZvWtnHf+xTliqAN6/G+8tc8fu8V1TkZI
   upXt+LaZZQRy8VlySLL3vHP4OsI62MA6PhANJonBeQqDfAqV/khrL1xGn
   A==;
X-CSE-ConnectionGUID: M8FsOtK+Ql2zGBYy41AlRQ==
X-CSE-MsgGUID: +a9rDMRjRYC3RLeb1LbHdA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5357557"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5357557"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:55:00 -0800
X-CSE-ConnectionGUID: euwb9QrRQy2O+87npxMhBQ==
X-CSE-MsgGUID: ZD5wmQ6IQs+f5iJ3bzIsOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14059110"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 05 Dec 2026 01:54:59 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmTo-00000001m0t-2HI5;
	Sat, 05 Dec 2026 09:54:56 +0000
Date: Sat, 5 Dec 2026 17:54:50 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 1/3] ALSA: hda: core: Fix command creation error handling
Message-ID: <20261204170500.Y8gIKebj-lkp@intel.com>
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
In-Reply-To: <20261203170741.3873-2-sreekuttan2156239@gmail.com>
References: <20261203170741.3873-2-sreekuttan2156239@gmail.com>
TO: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
TO: perex@perex.cz
TO: tiwai@suse.de
TO: lgirdwood@gmail.com
TO: broonie@kernel.org
CC: linux-sound@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

Hi Sreeraj,

kernel test robot noticed the following build errors:

[auto build test ERROR on tiwai-sound/for-next]
[also build test ERROR on tiwai-sound/for-linus broonie-sound/for-next linus/master v7.4-rc5 next-20261203]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Sreeraj-S-Kurup/ALSA-hda-core-Fix-command-creation-error-handling/20261203-170500
base:   https://git.kernel.org/pub/scm/linux/kernel/git/tiwai/sound.git for-next
patch link:    https://lore.kernel.org/r/20261203170741.3873-2-sreekuttan2156239%40gmail.com
patch subject: [PATCH 1/3] ALSA: hda: core: Fix command creation error handling
:::::: branch date: 16 hours ago
:::::: commit date: 16 hours ago
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261204/20261204170500.Y8gIKebj-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204170500.Y8gIKebj-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204170500.Y8gIKebj-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from sound/hda/controllers/intel.c:56:
   include/sound/hda_codec.h: In function 'snd_hda_codec_read':
>> include/sound/hda_codec.h:333:16: error: too few arguments to function 'snd_hdac_codec_read'
     333 |         return snd_hdac_codec_read(&codec->core, nid, flags, verb, parm);
         |                ^~~~~~~~~~~~~~~~~~~
   In file included from sound/hda/controllers/intel.c:49:
   include/sound/hdaudio.h:157:5: note: declared here
     157 | int snd_hdac_codec_read(struct hdac_device *hdac, hda_nid_t nid,
         |     ^~~~~~~~~~~~~~~~~~~
   include/sound/hda_codec.h: In function 'snd_hda_codec_write_sync':
   include/sound/hda_codec.h:351:16: error: too few arguments to function 'snd_hdac_codec_read'
     351 |         return snd_hdac_codec_read(&codec->core, nid, flags, verb, parm);
         |                ^~~~~~~~~~~~~~~~~~~
   include/sound/hdaudio.h:157:5: note: declared here
     157 | int snd_hdac_codec_read(struct hdac_device *hdac, hda_nid_t nid,
         |     ^~~~~~~~~~~~~~~~~~~
   In file included from include/asm-generic/div64.h:27,
                    from arch/x86/include/asm/div64.h:100,
                    from include/linux/math.h:6,
                    from include/linux/delay.h:12,
                    from sound/hda/controllers/intel.c:23:
   sound/hda/controllers/intel.c: At top level:
>> include/linux/compiler.h:200:82: error: expression in static assertion is not an integer
     200 | #define __BUILD_BUG_ON_ZERO_MSG(e, msg, ...) ((int)sizeof(struct {_Static_assert(!(e), msg);}))
         |                                                                                  ^
   include/linux/compiler.h:205:33: note: in expansion of macro '__BUILD_BUG_ON_ZERO_MSG'
     205 | #define __must_be_array(a)      __BUILD_BUG_ON_ZERO_MSG(!__is_array(a), \
         |                                 ^~~~~~~~~~~~~~~~~~~~~~~
   include/linux/array_size.h:11:59: note: in expansion of macro '__must_be_array'
      11 | #define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]) + __must_be_array(arr))
         |                                                           ^~~~~~~~~~~~~~~
   include/linux/moduleparam.h:544:20: note: in expansion of macro 'ARRAY_SIZE'
     544 |         = { .max = ARRAY_SIZE(array), .num = nump,                      \
         |                    ^~~~~~~~~~
   include/linux/moduleparam.h:528:9: note: in expansion of macro 'module_param_array_named'
     528 |         module_param_array_named(name, name, type, nump, perm)
         |         ^~~~~~~~~~~~~~~~~~~~~~~~
   sound/hda/controllers/intel.c:127:1: note: in expansion of macro 'module_param_array'
     127 | module_param_array(index, int, NULL, 0444);
         | ^~~~~~~~~~~~~~~~~~
   sound/hda/controllers/intel.c:106:12: warning: 'index' defined but not used [-Wunused-variable]
     106 | static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;
         |            ^~~~~
--
   sound/hda/core/device.c: In function 'snd_hdac_check_power_state':
>> sound/hda/core/device.c:1150:30: error: too few arguments to function 'codec_read'
    1150 |         unsigned int state = codec_read(hdac, nid, 0,
         |                              ^~~~~~~~~~
   sound/hda/core/device.c:1063:12: note: declared here
    1063 | static int codec_read(struct hdac_device *hdac, hda_nid_t nid,
         |            ^~~~~~~~~~
--
   In file included from intel.c:56:
   include/sound/hda_codec.h: In function 'snd_hda_codec_read':
>> include/sound/hda_codec.h:333:16: error: too few arguments to function 'snd_hdac_codec_read'
     333 |         return snd_hdac_codec_read(&codec->core, nid, flags, verb, parm);
         |                ^~~~~~~~~~~~~~~~~~~
   In file included from intel.c:49:
   include/sound/hdaudio.h:157:5: note: declared here
     157 | int snd_hdac_codec_read(struct hdac_device *hdac, hda_nid_t nid,
         |     ^~~~~~~~~~~~~~~~~~~
   include/sound/hda_codec.h: In function 'snd_hda_codec_write_sync':
   include/sound/hda_codec.h:351:16: error: too few arguments to function 'snd_hdac_codec_read'
     351 |         return snd_hdac_codec_read(&codec->core, nid, flags, verb, parm);
         |                ^~~~~~~~~~~~~~~~~~~
   include/sound/hdaudio.h:157:5: note: declared here
     157 | int snd_hdac_codec_read(struct hdac_device *hdac, hda_nid_t nid,
         |     ^~~~~~~~~~~~~~~~~~~
   In file included from include/asm-generic/div64.h:27,
                    from arch/x86/include/asm/div64.h:100,
                    from include/linux/math.h:6,
                    from include/linux/delay.h:12,
                    from intel.c:23:
   intel.c: At top level:
>> include/linux/compiler.h:200:82: error: expression in static assertion is not an integer
     200 | #define __BUILD_BUG_ON_ZERO_MSG(e, msg, ...) ((int)sizeof(struct {_Static_assert(!(e), msg);}))
         |                                                                                  ^
   include/linux/compiler.h:205:33: note: in expansion of macro '__BUILD_BUG_ON_ZERO_MSG'
     205 | #define __must_be_array(a)      __BUILD_BUG_ON_ZERO_MSG(!__is_array(a), \
         |                                 ^~~~~~~~~~~~~~~~~~~~~~~
   include/linux/array_size.h:11:59: note: in expansion of macro '__must_be_array'
      11 | #define ARRAY_SIZE(arr) (sizeof(arr) / sizeof((arr)[0]) + __must_be_array(arr))
         |                                                           ^~~~~~~~~~~~~~~
   include/linux/moduleparam.h:544:20: note: in expansion of macro 'ARRAY_SIZE'
     544 |         = { .max = ARRAY_SIZE(array), .num = nump,                      \
         |                    ^~~~~~~~~~
   include/linux/moduleparam.h:528:9: note: in expansion of macro 'module_param_array_named'
     528 |         module_param_array_named(name, name, type, nump, perm)
         |         ^~~~~~~~~~~~~~~~~~~~~~~~
   intel.c:127:1: note: in expansion of macro 'module_param_array'
     127 | module_param_array(index, int, NULL, 0444);
         | ^~~~~~~~~~~~~~~~~~
   intel.c:106:12: warning: 'index' defined but not used [-Wunused-variable]
     106 | static int index[SNDRV_CARDS] = SNDRV_DEFAULT_IDX;
         |            ^~~~~


vim +/snd_hdac_codec_read +333 include/sound/hda_codec.h

^1da177e4c3f415 sound/pci/hda/hda_codec.h Linus Torvalds 2005-04-16  324  
^1da177e4c3f415 sound/pci/hda/hda_codec.h Linus Torvalds 2005-04-16  325  /*
^1da177e4c3f415 sound/pci/hda/hda_codec.h Linus Torvalds 2005-04-16  326   * low level functions
^1da177e4c3f415 sound/pci/hda/hda_codec.h Linus Torvalds 2005-04-16  327   */
70b4891cc889d35 sound/pci/hda/hda_codec.h Vinod Koul     2015-10-08  328  static inline unsigned int
70b4891cc889d35 sound/pci/hda/hda_codec.h Vinod Koul     2015-10-08  329  snd_hda_codec_read(struct hda_codec *codec, hda_nid_t nid,
e7ecc27e520a9c9 sound/pci/hda/hda_codec.h Takashi Iwai   2013-06-06  330  				int flags,
70b4891cc889d35 sound/pci/hda/hda_codec.h Vinod Koul     2015-10-08  331  				unsigned int verb, unsigned int parm)
70b4891cc889d35 sound/pci/hda/hda_codec.h Vinod Koul     2015-10-08  332  {
70b4891cc889d35 sound/pci/hda/hda_codec.h Vinod Koul     2015-10-08 @333  	return snd_hdac_codec_read(&codec->core, nid, flags, verb, parm);
70b4891cc889d35 sound/pci/hda/hda_codec.h Vinod Koul     2015-10-08  334  }
70b4891cc889d35 sound/pci/hda/hda_codec.h Vinod Koul     2015-10-08  335  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
