Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464561;
	b=JcELV1hq0rRsJJ4gU6g8hpWpDon3lnvJz6c+CjwsDvkuwFEGe/hIuL6GCHmZymerNWlC
	 RSrQujCk5+sExaeoU8Hi9xj5qcImGZ8T99eD3z5Dvddv9YPBHqGptT3eP3mF8PIVoAB45
	 PG/kLkjpPkzXxn8jWAU3qpGIBtl5hBFbZK8Dy/xFRJ9/wQVOCWGgkrpjgcHA5ay33t9Vt
	 GWhl7Llm1zFiI1zxGPDqLWRAeQ2KaF15EcJvzvrV9l/v73svboUMbRRYZuEsLyB76JPEK
	 0IAnDushXz+clUFXU33UHUYa5wDkdlm4suNKhQKFtLcGz3A3I0lfapIMbj4P9H0NkTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464561;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=EitLZvLCvSMSWzYHCOKwQvePjklFhLk9pe3jXVQmrcg=;
	b=rGF+6NB/ZHpWuIMzd+UM0vy5GqIA4Tp+DSTpQWmSkhyVpG9g4CuNd7jvqJGFHVvr6kmz
	 VcPZSJuY/UdU2XsnG50wxd6uV4fwbduGs3S1jjdUXJF08vmq/KGlMt+W+vnOxJrAmaI1K
	 6GAkELCYsxHcLjh//+nnoC0ddTIZbqpJ5Is7Hk37AC3wTWQ/xlLFDDG2DfKBKZZ5g60G1
	 IUfKF7ap54hNISZt//C0WumuBV7Wf6KkPiBpE8f7PnFPPDfnX5OiEA1Nh17MAlfeepkdc
	 lI2LMUYcKSDmpGbU51Va4ofMZA8kLi89SpqbIBbcZ3gGAW6YWEyO6IjHLP7BYCjFFuw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VhOalawl;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A8352606A330
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:56:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A8352606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VhOalawl
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464561; x=1828000561;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=EitLZvLCvSMSWzYHCOKwQvePjklFhLk9pe3jXVQmrcg=;
  b=VhOalawlAxVvSb5vZjJAs2TAGAi5JlYxm++XYk2XLRhhcge8hXQqazLC
   r8Wj1Ai1CLIao7HHOWtJGmUonJP5t7D31kFEJ2x3ArrCeLI3XD89wM9t4
   +3TnucC5+yAIlRTiZJq4sbr3GOZ6+JI/sFNj8QRaOvvYMA8Wz22PDMxk9
   onVWpFTTjL8RObXA0C1PgutVgjHF2LNHgPbCv46RDfMptgbBEybw8l66/
   RfGysg9qeWJPIty6DRUxCMSU4vLLbkWhYlVoimgZCbxx1Xe/27TldoY3p
   4h8Zvun6LDA5pmkuttqkB7Yzg55jYBw1Yg7nIdJjHxc+unhZV0tNKIrpb
   g==;
X-CSE-ConnectionGUID: 3lHHJcDCRE2j0G9fSVUfVw==
X-CSE-MsgGUID: 8MrZM+lwRhCn5I78wbMxrw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442052"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442052"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:00 -0800
X-CSE-ConnectionGUID: kQc1BD7yTFupMKuA4rR0xw==
X-CSE-MsgGUID: sIpVahOhTNm7gxNboEV+Pg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292190"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:55:59 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUm-00000001m1i-3mvt;
	Sat, 05 Dec 2026 09:55:56 +0000
Date: Sat, 5 Dec 2026 17:54:57 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 2/3] ALSA: hda: hdmi_chmap: Update HDMI channel map codec
 read callers
Message-ID: <20261204210053.LDipIkXg-lkp@intel.com>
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
:::::: branch date: 20 hours ago
:::::: commit date: 20 hours ago
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261204/20261204210053.LDipIkXg-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204210053.LDipIkXg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204210053.LDipIkXg-lkp@intel.com/

All errors (new ones prefixed by >>):

   sound/hda/core/hdmi_chmap.c: In function 'hdmi_set_channel_count':
>> sound/hda/core/hdmi_chmap.c:221:9: error: function declaration isn't a prototype [-Werror=strict-prototypes]
     221 |         int current;
         |         ^~~
   In file included from arch/x86/include/asm/processor.h:17,
                    from arch/x86/include/asm/timex.h:5,
                    from include/linux/timex.h:67,
                    from include/linux/time32.h:13,
                    from include/linux/time.h:60,
                    from include/linux/stat.h:19,
                    from include/linux/module.h:13,
                    from sound/hda/core/hdmi_chmap.c:6:
>> arch/x86/include/asm/current.h:28:17: error: conflicting types for 'get_current'; have 'int()'
      28 | #define current get_current()
         |                 ^~~~~~~~~~~
   sound/hda/core/hdmi_chmap.c:221:13: note: in expansion of macro 'current'
     221 |         int current;
         |             ^~~~~~~
   arch/x86/include/asm/current.h:20:44: note: previous definition of 'get_current' with type 'struct task_struct *(void)'
      20 | static __always_inline struct task_struct *get_current(void)
         |                                            ^~~~~~~~~~~
>> sound/hda/core/hdmi_chmap.c:223:17: error: lvalue required as left operand of assignment
     223 |         current = hdmi_get_channel_count(codec, cvt_nid);
         |                 ^
   cc1: some warnings being treated as errors
--
   hdmi_chmap.c: In function 'hdmi_set_channel_count':
   hdmi_chmap.c:221:9: error: function declaration isn't a prototype [-Werror=strict-prototypes]
     221 |         int current;
         |         ^~~
   In file included from arch/x86/include/asm/processor.h:17,
                    from arch/x86/include/asm/timex.h:5,
                    from include/linux/timex.h:67,
                    from include/linux/time32.h:13,
                    from include/linux/time.h:60,
                    from include/linux/stat.h:19,
                    from include/linux/module.h:13,
                    from hdmi_chmap.c:6:
>> arch/x86/include/asm/current.h:28:17: error: conflicting types for 'get_current'; have 'int()'
      28 | #define current get_current()
         |                 ^~~~~~~~~~~
   hdmi_chmap.c:221:13: note: in expansion of macro 'current'
     221 |         int current;
         |             ^~~~~~~
   arch/x86/include/asm/current.h:20:44: note: previous definition of 'get_current' with type 'struct task_struct *(void)'
      20 | static __always_inline struct task_struct *get_current(void)
         |                                            ^~~~~~~~~~~
   hdmi_chmap.c:223:17: error: lvalue required as left operand of assignment
     223 |         current = hdmi_get_channel_count(codec, cvt_nid);
         |                 ^
   cc1: some warnings being treated as errors


vim +221 sound/hda/core/hdmi_chmap.c

739ffee97ed550 sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  217  
739ffee97ed550 sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  218  static void hdmi_set_channel_count(struct hdac_device *codec,
739ffee97ed550 sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  219  				   hda_nid_t cvt_nid, int chs)
739ffee97ed550 sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  220  {
ff0a879067c2df sound/hda/core/hdmi_chmap.c Sreeraj S Kurup     2026-12-03 @221  	int current;
ff0a879067c2df sound/hda/core/hdmi_chmap.c Sreeraj S Kurup     2026-12-03  222  
ff0a879067c2df sound/hda/core/hdmi_chmap.c Sreeraj S Kurup     2026-12-03 @223  	current = hdmi_get_channel_count(codec, cvt_nid);
ff0a879067c2df sound/hda/core/hdmi_chmap.c Sreeraj S Kurup     2026-12-03  224  	if (current < 0)
ff0a879067c2df sound/hda/core/hdmi_chmap.c Sreeraj S Kurup     2026-12-03  225  		return;
ff0a879067c2df sound/hda/core/hdmi_chmap.c Sreeraj S Kurup     2026-12-03  226  
ff0a879067c2df sound/hda/core/hdmi_chmap.c Sreeraj S Kurup     2026-12-03  227  	if (chs != current)
739ffee97ed550 sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  228  		snd_hdac_codec_write(codec, cvt_nid, 0,
739ffee97ed550 sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  229  				    AC_VERB_SET_CVT_CHAN_COUNT, chs - 1);
739ffee97ed550 sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  230  }
739ffee97ed550 sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  231  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
