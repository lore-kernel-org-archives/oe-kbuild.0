Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464561;
	b=OWgiUCr7VB+k/2zwUgJYVTBqOUIQNifgT8CAQOtbxFr7GJrcAVTpYFfIkNhinNJg8uAV
	 wNAi3Wvs5KQDVrhsoVEK4Cv0DDLyUXqeMxOvNCdu7/SEW59X8BfV5nmTZV0O4RTpnvoAx
	 /yObjU/qlMHhpNfNCVoLSfmo5WtG5UxVLwXXO0FfL3tNoRVsooZoUXjsCPV0rXzZmMRIL
	 ZGpTuu1wjWgia5Loa0qjZgW5BS/ABmD9Cr49NbnhfpC+Hoi+vHAEU6PGwE3SfNlBS/MXy
	 rzI7oxatTQAkk/U6+0pCYs4k4VP4TX1Aptz7IDi3MiKdjspX2FPFxdkCBrO3Ts1z/zA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464561;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=d/1eufID3D8YQWuKxBexDm0aW3CGMROTj/wAt+2yCm4=;
	b=onSldbQDvTOTalcoZkgZBe3q2UrLkgwW9C5Yr1RrZiFFQqqcTH753wDwYITfCPK6OiXv
	 ec5wSzqYxKsOU4emm5DIudB9pOy7t6YfYxUg8Lcm8V9f0o4D+PQMZQOo5kt37Es+Zix1I
	 YDKl+8XR16rrtSouDH4s1JcwrEBflI9QCP17mHGb9cS4Y6ErzNEex6MraEIxN7rDFbV7A
	 GlkfycUx5C6TKr+THjc3H2QOb0iGNUEx9kRsTJOoiy7V7nJ3AzOWQpZDNM6TwVgZaG2xE
	 330KkpN/JX1Yx5l5zNq/kJCFz0cXR3rh52dx9qi/PL3fnWQMEogOSfr6mz/ovjZnkNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q5BlhgHG;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 302DE606A334
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:56:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 302DE606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Q5BlhgHG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464561; x=1828000561;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=d/1eufID3D8YQWuKxBexDm0aW3CGMROTj/wAt+2yCm4=;
  b=Q5BlhgHGfFCAGfm/kzwz5QaX0VALUxvKYcjcgPBL9gunIHMl56/t/0TJ
   h0c6CqFAcEgb5CGANrA1zoePbXr3Uzqa/9mEqvwoUmTTG7wmha9DThw5g
   nMqEQ5sBstZvJn+psLVk+hBnqk1nqPohkbE+oL3ys7NVm/Gfd/VOgnkH0
   05hpmdTJRg2MenPSytou0kdTvVN8nI0olQoKNfrxVCRri6tgsgAH73jl3
   pBMPLMGyIgSLDQFF/Rsz8z2I6RiP+l3NGsTdjFW6g+NufIfOj+i9zBAxy
   s4PGFu4Zmmn8jgHjxGltM5szRisHG6tyGQvHnkAdN2SDb2yTG/JoXAeUt
   Q==;
X-CSE-ConnectionGUID: bhpzcgOvR6WD7y7W4N4sJg==
X-CSE-MsgGUID: uR/sihjsSEyrNWmTBphARg==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442054"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442054"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:00 -0800
X-CSE-ConnectionGUID: GU78EK5uRnuW/kIuHIezVQ==
X-CSE-MsgGUID: TwYPSWTnTuimleCueMR/HQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292200"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:55:59 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUm-00000001m1m-3w91;
	Sat, 05 Dec 2026 09:55:56 +0000
Date: Sat, 5 Dec 2026 17:55:03 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 2/3] ALSA: hda: hdmi_chmap: Update HDMI channel map codec
 read callers
Message-ID: <20261204224338.85xbZ8oi-lkp@intel.com>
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
CC: llvm@lists.linux.dev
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
:::::: branch date: 21 hours ago
:::::: commit date: 21 hours ago
config: x86_64-kexec (https://download.01.org/0day-ci/archive/20261204/20261204224338.85xbZ8oi-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204224338.85xbZ8oi-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204224338.85xbZ8oi-lkp@intel.com/

All errors (new ones prefixed by >>):

>> sound/hda/core/hdmi_chmap.c:221:6: error: a function declaration without a prototype is deprecated in all versions of C [-Werror,-Wstrict-prototypes]
     221 |         int current;
         |             ^
   arch/x86/include/asm/current.h:28:28: note: expanded from macro 'current'
      28 | #define current get_current()
         |                            ^
>> sound/hda/core/hdmi_chmap.c:221:6: error: conflicting types for 'get_current'
   arch/x86/include/asm/current.h:28:17: note: expanded from macro 'current'
      28 | #define current get_current()
         |                 ^
   arch/x86/include/asm/current.h:20:44: note: previous definition is here
      20 | static __always_inline struct task_struct *get_current(void)
         |                                            ^
   2 errors generated.


vim +221 sound/hda/core/hdmi_chmap.c

739ffee97ed550a sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  217  
739ffee97ed550a sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  218  static void hdmi_set_channel_count(struct hdac_device *codec,
739ffee97ed550a sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  219  				   hda_nid_t cvt_nid, int chs)
739ffee97ed550a sound/hda/hdmi_chmap.c      Subhransu S. Prusty 2016-03-04  220  {
ff0a879067c2df2 sound/hda/core/hdmi_chmap.c Sreeraj S Kurup     2026-12-03 @221  	int current;
ff0a879067c2df2 sound/hda/core/hdmi_chmap.c Sreeraj S Kurup     2026-12-03  222  
ff0a879067c2df2 sound/hda/core/hdmi_chmap.c Sreeraj S Kurup     2026-12-03  223  	current = hdmi_get_channel_count(codec, cvt_nid);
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
