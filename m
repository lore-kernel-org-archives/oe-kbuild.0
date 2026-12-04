Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796360859;
	b=Le+T0mrHeYWxwLoughsWJvg0KktAHgxicOpt2kGFhfUaRLRrYKO/KRiuwHThW1uTSRd+
	 yNot9j8Hq9B1yVQjKic5O02H0KKK4MeqqCSBX/HP1fwVV2UPelyn8tEXT3nnSRdNaTHoE
	 M/A/rXqmx1y+Al40WQkp7wF7QDpHVxy1sfWpp9ChbFPq5K32FxsI1UkMGGj3PwuN2qquY
	 rNFnkrzd8GlDNbER950gtLomJeBaesn57hcyvOwnGyLNK5PZSO4BcU//GXklHoikDEHav
	 JJmgUxkNZSPVCNRKwUyElOrP3/NsJRONh1DJ//nfaLQ70VKzTgIV4yuDcUaw1ivbFWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796360859;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=z0MdmRdowwHIhsd+v8dtB0G94a2KqMhqfHicv/3jZ8Y=;
	b=zpDCeo7h1M78N1Hw9vHKitaAq19VwdMKoaFDZCEqoA2L2gJs/PjNM/yk5x9f2MV9+wlI
	 0EjfX6l36nynYn4qMm36igsK8uYMqUE2FT4zG/D8eXoVnWwx5UtTPWQqpcan5DOmeZjgE
	 sYNNJRk5fobkB/PaiT9ooEv2Uelc/oUde/btY37N463ONxyNTVBo2lfE2MXTKY9LinpuH
	 D5XKWWxGnKkUiUhMnp5Wm/IxqRgtZWyRdAyJHFzhFl0MbQ/tus5weYZR2E6gRRWG6R1pU
	 EAXouxleTwvNJw+bOa2HyjmVB3Ja0fkasM8bst1cHd6DREjJu/KojZk6GFu9q73+AuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IG2YKmEV;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1666A606A322
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 05:07:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1666A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=IG2YKmEV
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796360859; x=1827896859;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=z0MdmRdowwHIhsd+v8dtB0G94a2KqMhqfHicv/3jZ8Y=;
  b=IG2YKmEV/Ge3FbqCTImwIs0T7iFe2aTLM2304QkOnTTKWHaYXSUGKtbs
   EflLRjaxiaRCOhyMwAVVMpdT6tXAQFhe/aO6UGxjBdkzpdwfSNgwAq5VI
   +tzmDE7w9LzKzO3ynAxpiluelP5kp7G7pnPXLbkAyWVDCRJxBBCqNxrbv
   TWkpxQ5sQNmX2LEw7JlWSO/OoGtTt+pmFsNOzxlIXQJojimMEWrgauyVD
   Ci8Wg6ZGXb5x6WoPVA+S7zMIOo4L73yWcuq5wdpTRuySG8NmYjOktTEl6
   4BYbjxmi5nDmk77Bui0ei2bfz0DYMywYckifGlUqKOAGxcaQHxLdzq+Sv
   w==;
X-CSE-ConnectionGUID: FAxooVyLSAabMg3yFdN+kg==
X-CSE-MsgGUID: 0GoxnAXmRSun4bSOCOU/hg==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5219810"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5219810"
Received: from fmviesa003.fm.intel.com ([10.60.135.143])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 21:07:39 -0800
X-CSE-ConnectionGUID: ZL60ZclzRKCA2UfK5dUY7A==
X-CSE-MsgGUID: 2p3XA+OSSqek7MOSv0B0Cg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="14181610"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa003.fm.intel.com with ESMTP; 03 Dec 2026 21:07:37 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZLWB-00000001jCT-2P3T;
	Fri, 04 Dec 2026 05:07:35 +0000
Date: Fri, 4 Dec 2026 13:06:55 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 2/3] ALSA: hda: hdmi_chmap: Update HDMI channel map codec
 read callers
Message-ID: <20261204130455.Lkkkehps-lkp@intel.com>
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

kernel test robot noticed the following build errors:

[auto build test ERROR on tiwai-sound/for-next]
[also build test ERROR on tiwai-sound/for-linus broonie-sound/for-next linus/master v7.4-rc5 next-20261203]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Sreeraj-S-Kurup/ALSA-hda-core-Fix-command-creation-error-handling/20261203-170500
base:   https://git.kernel.org/pub/scm/linux/kernel/git/tiwai/sound.git for-next
patch link:    https://lore.kernel.org/r/20261203170741.3873-3-sreekuttan2156239%40gmail.com
patch subject: [PATCH 2/3] ALSA: hda: hdmi_chmap: Update HDMI channel map codec read callers
:::::: branch date: 12 hours ago
:::::: commit date: 12 hours ago
config: powerpc64-randconfig-1001-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204130455.Lkkkehps-lkp@intel.com/config)
compiler: powerpc64-linux-gcc (GCC) 10.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204130455.Lkkkehps-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204130455.Lkkkehps-lkp@intel.com/

All errors (new ones prefixed by >>):

   sound/hda/core/hdmi_chmap.c: In function 'hdmi_set_channel_count':
   sound/hda/core/hdmi_chmap.c:221:2: error: function declaration isn't a prototype [-Werror=strict-prototypes]
     221 |  int current;
         |  ^~~
   In file included from include/linux/sched.h:12,
                    from arch/powerpc/include/asm/elf.h:8,
                    from include/linux/elf.h:6,
                    from include/linux/module.h:20,
                    from sound/hda/core/hdmi_chmap.c:6:
>> arch/powerpc/include/asm/current.h:26:17: error: conflicting types for 'get_current'
      26 | #define current get_current()
         |                 ^~~~~~~~~~~
   sound/hda/core/hdmi_chmap.c:221:6: note: in expansion of macro 'current'
     221 |  int current;
         |      ^~~~~~~
   arch/powerpc/include/asm/current.h:15:35: note: previous definition of 'get_current' was here
      15 | static inline struct task_struct *get_current(void)
         |                                   ^~~~~~~~~~~
   sound/hda/core/hdmi_chmap.c:223:10: error: lvalue required as left operand of assignment
     223 |  current = hdmi_get_channel_count(codec, cvt_nid);
         |          ^
   cc1: some warnings being treated as errors
--
   hdmi_chmap.c: In function 'hdmi_set_channel_count':
   hdmi_chmap.c:221:2: error: function declaration isn't a prototype [-Werror=strict-prototypes]
     221 |  int current;
         |  ^~~
   In file included from include/linux/sched.h:12,
                    from arch/powerpc/include/asm/elf.h:8,
                    from include/linux/elf.h:6,
                    from include/linux/module.h:20,
                    from hdmi_chmap.c:6:
>> arch/powerpc/include/asm/current.h:26:17: error: conflicting types for 'get_current'
      26 | #define current get_current()
         |                 ^~~~~~~~~~~
   hdmi_chmap.c:221:6: note: in expansion of macro 'current'
     221 |  int current;
         |      ^~~~~~~
   arch/powerpc/include/asm/current.h:15:35: note: previous definition of 'get_current' was here
      15 | static inline struct task_struct *get_current(void)
         |                                   ^~~~~~~~~~~
   hdmi_chmap.c:223:10: error: lvalue required as left operand of assignment
     223 |  current = hdmi_get_channel_count(codec, cvt_nid);
         |          ^
   cc1: some warnings being treated as errors


vim +/get_current +26 arch/powerpc/include/asm/current.h

584224e4095d8ab include/asm-powerpc/current.h      David Gibson    2005-11-09  14  
5fe8e8b88e68e51 include/asm-powerpc/current.h      Hugh Dickins    2006-10-31  15  static inline struct task_struct *get_current(void)
5fe8e8b88e68e51 include/asm-powerpc/current.h      Hugh Dickins    2006-10-31  16  {
5fe8e8b88e68e51 include/asm-powerpc/current.h      Hugh Dickins    2006-10-31  17  	struct task_struct *task;
5fe8e8b88e68e51 include/asm-powerpc/current.h      Hugh Dickins    2006-10-31  18  
e354d7dc81d0e81 arch/powerpc/include/asm/current.h Nicholas Piggin 2019-06-13  19  	/* get_current can be cached by the compiler, so no volatile */
e354d7dc81d0e81 arch/powerpc/include/asm/current.h Nicholas Piggin 2019-06-13  20  	asm ("ld %0,%1(13)"
5fe8e8b88e68e51 include/asm-powerpc/current.h      Hugh Dickins    2006-10-31  21  	: "=r" (task)
5fe8e8b88e68e51 include/asm-powerpc/current.h      Hugh Dickins    2006-10-31  22  	: "i" (offsetof(struct paca_struct, __current)));
5fe8e8b88e68e51 include/asm-powerpc/current.h      Hugh Dickins    2006-10-31  23  
5fe8e8b88e68e51 include/asm-powerpc/current.h      Hugh Dickins    2006-10-31  24  	return task;
5fe8e8b88e68e51 include/asm-powerpc/current.h      Hugh Dickins    2006-10-31  25  }
5fe8e8b88e68e51 include/asm-powerpc/current.h      Hugh Dickins    2006-10-31 @26  #define current	get_current()
584224e4095d8ab include/asm-powerpc/current.h      David Gibson    2005-11-09  27  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
