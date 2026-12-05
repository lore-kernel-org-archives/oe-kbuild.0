Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464502;
	b=cQiQqu5t5YLkGol2qsOg8sznIfPr5X1j/yv2c6oCu9PfJmvAe/P69DdQoUqNkXMgQL7k
	 6vLY7sYoQyn+C4ug0uC6eMtbARxPDRfyOBlvUeVmRVlfd6c3kE5Z33AO+jBTtNC8uAFGP
	 DY5Tal3gCYOHQst/PlsevHD/j7d4BTKcIXMpj32b/FBgNGd0siBuSIQKT8rF7MMYL8akN
	 nZm8jiqI7+moCWLNhDbWzSsrWEO6M6KXTkzObGtMAInBIbGmLska09RoQGPOONC4yuD+w
	 DSK1Y74KQepO9Wh1RnHqr1oONnxp0s4vFOFPhwRnKS1CQ5TVdqVjTXx3Kl06j2ybzEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464502;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=v1kONeJoa97OCUi2268teS0zZ9W6zU7YLBcNyH9vpBs=;
	b=sRDZBJPN1WQ5zkRKoO4rwnuCiFGZhWtK8yWhkRlrfkCjZFPii8L5LHG4dfPdQrqqWelx
	 42+u7ZaOyiHh6yq5lPyYZJMgI6H2L1f3Dmwc143MSaiIkoRmBfWi5QVWXVfVkCGmVOmDp
	 bObsgFJYQ3nePpNZqI3gAiPHhb1JYpOr06T8B0q7E1ou6vi1uOxILxMfUA0CO3Ff+EGg7
	 nDbAEdwv3I0yLCqoOV8YE1sFo/2botxXPLAqFvprxt4lS7+p+I2Bp0oxXtNH39S/K8eQR
	 JzZ3jVfCqI/sNoGHkYGP+pGQtlr0htUh06FooVd2Gw49vipnSSwZ03twnlJd/ad4nyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aNjv9Ib1;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 306DB606A333
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:55:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 306DB606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=aNjv9Ib1
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464503; x=1828000503;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=v1kONeJoa97OCUi2268teS0zZ9W6zU7YLBcNyH9vpBs=;
  b=aNjv9Ib1ZGRq8PHt59O/6dHckVK9o7kmeiHCu+JpE8PVQzIDkMjwzC2G
   R3g2KOfQb9lQj4ZMSmDHHh9Ce/4DbbKQBYRmC/F1jQLHUjKseDJ+KwWOJ
   zWn6vHtcx05nP9znIaE+DecvqYoYZJpkRh0qyo97BtzCZeiEm2U+EpWA+
   20a3nUnZ6qVaEf3HD0oduZcOWmJcGlAqOFQEL5qpe3AVGk0pxjA+uKT2o
   GMUtqEvVLjdGOeCg7hV2Ima4W5yhHErVSBibA4wkL8nngvzEdZwh2C44r
   hG/DLt9fnVsIEO+PwXLOIPRKWvKyBJSQq7rhYJzIiLCKh1SD8r/rZFen8
   w==;
X-CSE-ConnectionGUID: 5p5JKe0pT/aEC2h3cav13w==
X-CSE-MsgGUID: 9nQh0ooRQJGf6mSQPMbwGQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5378791"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5378791"
Received: from orviesa009.jf.intel.com ([10.64.159.149])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:55:00 -0800
X-CSE-ConnectionGUID: pZmjbnG+TpaghrNBbO96iw==
X-CSE-MsgGUID: S847W3OeS8+MfMF9DRwKKg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14700272"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa009.jf.intel.com with ESMTP; 05 Dec 2026 01:54:59 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmTo-00000001m0v-2MUX;
	Sat, 05 Dec 2026 09:54:56 +0000
Date: Sat, 5 Dec 2026 17:54:52 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 1/3] ALSA: hda: core: Fix command creation error handling
Message-ID: <20261204171717.9nQhhFPr-lkp@intel.com>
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
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261204/20261204171717.9nQhhFPr-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204171717.9nQhhFPr-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204171717.9nQhhFPr-lkp@intel.com/

All error/warnings (new ones prefixed by >>):

   In file included from sound/hda/common/bind.c:14:
   include/sound/hda_codec.h: In function 'snd_hda_codec_read':
>> include/sound/hda_codec.h:333:16: error: too few arguments to function 'snd_hdac_codec_read'
     333 |         return snd_hdac_codec_read(&codec->core, nid, flags, verb, parm);
         |                ^~~~~~~~~~~~~~~~~~~
   In file included from include/sound/hda_codec.h:17:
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
--
   In file included from sound/hda/common/codec.c:17:
   include/sound/hda_codec.h: In function 'snd_hda_codec_read':
>> include/sound/hda_codec.h:333:16: error: too few arguments to function 'snd_hdac_codec_read'
     333 |         return snd_hdac_codec_read(&codec->core, nid, flags, verb, parm);
         |                ^~~~~~~~~~~~~~~~~~~
   In file included from include/sound/hda_codec.h:17:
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
   include/sound/hda_codec.h: In function 'snd_hda_codec_read':
>> include/sound/hda_codec.h:334:1: warning: control reaches end of non-void function [-Wreturn-type]
     334 | }
         | ^
   include/sound/hda_codec.h: In function 'snd_hda_codec_write_sync':
   include/sound/hda_codec.h:352:1: warning: control reaches end of non-void function [-Wreturn-type]
     352 | }
         | ^
--
   In file included from sound/hda/common/jack.c:14:
   include/sound/hda_codec.h: In function 'snd_hda_codec_read':
>> include/sound/hda_codec.h:333:16: error: too few arguments to function 'snd_hdac_codec_read'
     333 |         return snd_hdac_codec_read(&codec->core, nid, flags, verb, parm);
         |                ^~~~~~~~~~~~~~~~~~~
   In file included from include/sound/hda_codec.h:17:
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
   include/sound/hda_codec.h: In function 'snd_hda_codec_read':
>> include/sound/hda_codec.h:334:1: warning: control reaches end of non-void function [-Wreturn-type]
     334 | }
         | ^
--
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
70b4891cc889d35 sound/pci/hda/hda_codec.h Vinod Koul     2015-10-08 @334  }
70b4891cc889d35 sound/pci/hda/hda_codec.h Vinod Koul     2015-10-08  335  
70b4891cc889d35 sound/pci/hda/hda_codec.h Vinod Koul     2015-10-08  336  static inline int
70b4891cc889d35 sound/pci/hda/hda_codec.h Vinod Koul     2015-10-08  337  snd_hda_codec_write(struct hda_codec *codec, hda_nid_t nid, int flags,
70b4891cc889d35 sound/pci/hda/hda_codec.h Vinod Koul     2015-10-08  338  			unsigned int verb, unsigned int parm)
70b4891cc889d35 sound/pci/hda/hda_codec.h Vinod Koul     2015-10-08  339  {
70b4891cc889d35 sound/pci/hda/hda_codec.h Vinod Koul     2015-10-08  340  	return snd_hdac_codec_write(&codec->core, nid, flags, verb, parm);
70b4891cc889d35 sound/pci/hda/hda_codec.h Vinod Koul     2015-10-08  341  }
70b4891cc889d35 sound/pci/hda/hda_codec.h Vinod Koul     2015-10-08  342  
b0762dd2fcab5b8 include/sound/hda_codec.h Takashi Iwai   2026-04-09  343  /* sync after write */
b0762dd2fcab5b8 include/sound/hda_codec.h Takashi Iwai   2026-04-09  344  static inline int
b0762dd2fcab5b8 include/sound/hda_codec.h Takashi Iwai   2026-04-09  345  snd_hda_codec_write_sync(struct hda_codec *codec, hda_nid_t nid, int flags,
b0762dd2fcab5b8 include/sound/hda_codec.h Takashi Iwai   2026-04-09  346  			 unsigned int verb, unsigned int parm)
b0762dd2fcab5b8 include/sound/hda_codec.h Takashi Iwai   2026-04-09  347  {
b0762dd2fcab5b8 include/sound/hda_codec.h Takashi Iwai   2026-04-09  348  	/* use snd_hda_codec_read() for writing;
b0762dd2fcab5b8 include/sound/hda_codec.h Takashi Iwai   2026-04-09  349  	 * the returned value is usually discarded
b0762dd2fcab5b8 include/sound/hda_codec.h Takashi Iwai   2026-04-09  350  	 */
b0762dd2fcab5b8 include/sound/hda_codec.h Takashi Iwai   2026-04-09 @351  	return snd_hdac_codec_read(&codec->core, nid, flags, verb, parm);
b0762dd2fcab5b8 include/sound/hda_codec.h Takashi Iwai   2026-04-09  352  }
b0762dd2fcab5b8 include/sound/hda_codec.h Takashi Iwai   2026-04-09  353  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
