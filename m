Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796361550;
	b=uyrLmdoqXqdc98/aLdkrIOtrQpSAeEfRJmnHrgxBOOYwhATBlvUIGZqoweYQ6l6czPA/
	 mUHe72GKLxLXTAc8DsTCSAuLMNXkrTRQs8ZiK6tRO3Dd3qbueqBiC6GWnYaKJvnT794Ln
	 acc3VZ7cItGUx/n0kABfFltUOZeOuBqIWrnqBVd3wxZppeY/ryCdyUhwOquvnXEzESiVF
	 ubmj4qPLf5MXIBLKG58OSKPsOlDw8uHZYg4bF3YCg9w800g3Nbp0Sloy2OtTH7tYFr9Gn
	 ndpE3JnYSVMpYVPgLa7jvITk7+EBAhjwGL3Oy3LNuDDy2bMKaxiyNrGg7WzDeIHj5ow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796361550;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=lc8o7h8YqbaBSaGa/3ZEFM4hqwqviolNg8TCsFLhwLI=;
	b=BFFzFx8I74cM/+HWAptpHT6FqWfRaTzKkkCmpzIb09CZ4cXh6bbiK0ugynvwoeMRD3WV
	 mbPEby6SQ6K1mTuzgvA5ipe+7912ajHxYhRB+oh1NTxZMMbYavFwnNwQ8gwm/noNblIDq
	 Q1xAcLCeTGZyZEJ2mRpaGy9eaEo78tr0RMzO0AgpYcCCZq3WK5a+ueFrISVOR2eyd8Qwc
	 U4JSAMn4GR0Yb3vOfZdZkRVvM+idUpBu/SCb5OgZ3tQyolrhDyjFqqEjbmUrfHMNI9RHN
	 kQHBdWuq+qbxTtJMXTPOSGE4sOvVaelFkg+seMsZ+0RDTsG7eIpBNnD3LlBha1JfzNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JAfoxNyr;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DE906606A322
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 05:19:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DE906606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JAfoxNyr
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796361550; x=1827897550;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=lc8o7h8YqbaBSaGa/3ZEFM4hqwqviolNg8TCsFLhwLI=;
  b=JAfoxNyrch9yMstxQriI0P9qVarcvCfAut79vonwyMqkkQECKB1Y3x05
   PVgcEwTzYtGFxuecpCoCsCL5keLZVn9t8B8WEB6fN5GwFPwHLEsLgx4vm
   Txk99IepJBA2VnM9c5URq7f/SxolHHyDOUskAVmUZPRg/+6SacMsqLHkX
   BDkNpWA7Pv1I93FuKm8SJfnzpjIToG6w/hNEG2NtHjRj6Rqd5J13kFfK2
   5hSGm6F+cJCJR/X9uEQY7fjSiH8OLa/8cvXUFq14+UmQXpGhYbgybqaOQ
   BbuGLmgTiZ+foseYyDdts43osTDu0t+6a0XdYR9sxt3PeaRF8NGIVjdpl
   g==;
X-CSE-ConnectionGUID: 5MfzwVUCSHa0Up0nDoqJog==
X-CSE-MsgGUID: mTN/30XKSfeXoEMpJvA0qA==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5347109"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5347109"
Received: from fmviesa002.fm.intel.com ([10.60.135.142])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:18:46 -0800
X-CSE-ConnectionGUID: 3rHcts46T4q6uDQRj1BB3A==
X-CSE-MsgGUID: 8v+GKzDjSHKLOa4pBRWBFw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14243667"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa002.fm.intel.com with ESMTP; 03 Dec 2026 21:18:45 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZLgw-00000001jE9-3R2q;
	Fri, 04 Dec 2026 05:18:42 +0000
Date: Fri, 4 Dec 2026 13:18:21 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 2/3] ALSA: hda: hdmi_chmap: Update HDMI channel map codec
 read callers
Message-ID: <20261204131430.v3u0zmzU-lkp@intel.com>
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
:::::: Manual check reason: "same reports for this branch"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261203170741.3873-3-sreekuttan2156239@gmail.com>
References: <20261203170741.3873-3-sreekuttan2156239@gmail.com>
TO: Sreeraj S Kurup <sreekuttan2156239@gmail.com>
TO: perex@perex.cz
TO: tiwai@suse.de
TO: lgirdwood@gmail.com
TO: broonie@kernel.org
CC: linux-sound@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: Sreeraj S Kurup <sreekuttan2156239@gmail.com>

Hi Sreeraj,

kernel test robot noticed the following build warnings:

[auto build test WARNING on tiwai-sound/for-next]
[also build test WARNING on tiwai-sound/for-linus broonie-sound/for-next linus/master v7.4-rc5 next-20261203]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Sreeraj-S-Kurup/ALSA-hda-core-Fix-command-creation-error-handling/20261203-170500
base:   https://git.kernel.org/pub/scm/linux/kernel/git/tiwai/sound.git for-next
patch link:    https://lore.kernel.org/r/20261203170741.3873-3-sreekuttan2156239%40gmail.com
patch subject: [PATCH 2/3] ALSA: hda: hdmi_chmap: Update HDMI channel map codec read callers
:::::: branch date: 12 hours ago
:::::: commit date: 12 hours ago
config: nios2-allmodconfig (https://download.01.org/0day-ci/archive/20261204/20261204131430.v3u0zmzU-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204131430.v3u0zmzU-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204131430.v3u0zmzU-lkp@intel.com/

All warnings (new ones prefixed by >>):

   In file included from ./arch/nios2/include/generated/asm/current.h:1,
                    from include/linux/sched.h:12,
                    from include/linux/ptrace.h:6,
                    from arch/nios2/include/uapi/asm/elf.h:24,
                    from arch/nios2/include/asm/elf.h:9,
                    from include/linux/elf.h:6,
                    from include/linux/module.h:20,
                    from sound/hda/core/hdmi_chmap.c:6:
   sound/hda/core/hdmi_chmap.c: In function 'hdmi_set_channel_count':
   include/asm-generic/current.h:8:45: error: expected ')' before '->' token
       8 | #define get_current() (current_thread_info()->task)
         |                                             ^~
   include/asm-generic/current.h:9:17: note: in expansion of macro 'get_current'
       9 | #define current get_current()
         |                 ^~~~~~~~~~~
   sound/hda/core/hdmi_chmap.c:221:13: note: in expansion of macro 'current'
     221 |         int current;
         |             ^~~~~~~
>> sound/hda/core/hdmi_chmap.c:223:17: warning: assignment to 'struct task_struct *' from 'int' makes pointer from integer without a cast [-Wint-conversion]
     223 |         current = hdmi_get_channel_count(codec, cvt_nid);
         |                 ^
   sound/hda/core/hdmi_chmap.c:224:21: warning: ordered comparison of pointer with integer zero [-Wextra]
     224 |         if (current < 0)
         |                     ^
   sound/hda/core/hdmi_chmap.c:227:17: warning: comparison between pointer and integer
     227 |         if (chs != current)
         |                 ^~


vim +223 sound/hda/core/hdmi_chmap.c

739ffee97ed550a sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  217  
739ffee97ed550a sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  218  static void hdmi_set_channel_count(struct hdac_device *codec,
739ffee97ed550a sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  219  				   hda_nid_t cvt_nid, int chs)
739ffee97ed550a sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  220  {
ff0a879067c2df2 sound/hda/core/hdmi_chmap.c Sreeraj S Kurup     2026-12-03  221  	int current;
ff0a879067c2df2 sound/hda/core/hdmi_chmap.c Sreeraj S Kurup     2026-12-03  222  
ff0a879067c2df2 sound/hda/core/hdmi_chmap.c Sreeraj S Kurup     2026-12-03 @223  	current = hdmi_get_channel_count(codec, cvt_nid);
ff0a879067c2df2 sound/hda/core/hdmi_chmap.c Sreeraj S Kurup     2026-12-03  224  	if (current < 0)
ff0a879067c2df2 sound/hda/core/hdmi_chmap.c Sreeraj S Kurup     2026-12-03  225  		return;
ff0a879067c2df2 sound/hda/core/hdmi_chmap.c Sreeraj S Kurup     2026-12-03  226  
ff0a879067c2df2 sound/hda/core/hdmi_chmap.c Sreeraj S Kurup     2026-12-03  227  	if (chs != current)
739ffee97ed550a sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  228  		snd_hdac_codec_write(codec, cvt_nid, 0,
739ffee97ed550a sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  229  				    AC_VERB_SET_CVT_CHAN_COUNT, chs - 1);
739ffee97ed550a sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  230  }
739ffee97ed550a sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  231  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
