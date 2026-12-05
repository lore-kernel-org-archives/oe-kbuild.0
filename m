Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464501;
	b=U5sTMD4XXTjRdZ1aOWO9UPgmG5PXbrPh42Z1nbfJJcV7gCAMZ7XgIyJaWILRPE2qi7Ud
	 VjpaAbOpL5/z1JNJkW06mxK1EJN6pbHg1dsDkH2UOkAWK29EzErrFwWroSOlIKKfGpeyS
	 cXYOULkDvPZHqdykW6z5u1v/CvIiQq7SuNsPBTvtukdEA1xjxirLJeYvMXu3fSaMWt1i1
	 vlXM/gvfMxkgwycex++eZQoDglsS/Vx6LeK/HZoklNbmcDFele91Mt7Xdy6qRfjhvk9o5
	 N/nJKsLdjUq8Y/Lv3gQFjvemTh7iI9+Bv3VFKFJmQfa01bwqe9c6aHUkIX4FMxaMAng==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464501;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=EbhMbSd2c7OARl89iN31C8+QFhcvesNAyRhGBpeChyo=;
	b=B3Wgc28iPBPavamhil1B+EjUbBhp/3ww3ijd7jZU8tbekwrZRQBKlKuKdqwiUGvYF2Nz
	 /rrIfClYEK4gVzsGSeedZDZP2c9PTEPTSCFokfHr+cOYf/NV+7aDIfAwUGQlgmGCuiG7u
	 b/p/1D3dKentUIKSZscJhEmdXKPBk6AuS4PqV5zTxnypUSGqPvnnI1CbWsBnQC3Hejk67
	 44sfCXwYy+O6pz5lUJGuhhN9+guCBlGgQ46o1EEtajZxcazV22ZyeXoUu2TOpFo4guKKr
	 1hmdzPcDtOjUKRiaLTFp6Hynp09Sc15/1LN/gj795CIKRoL+CWZsQBJFBGX0CmSBGwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ek1oQ1Aj;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11114606A333
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:54:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11114606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ek1oQ1Aj
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464500; x=1828000500;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=EbhMbSd2c7OARl89iN31C8+QFhcvesNAyRhGBpeChyo=;
  b=ek1oQ1AjVtv6Ggi9AfOW3WKG0YapYU41/RQCQKnHhJd3y7Cp4lde/aYM
   AQ6KPlzqRzM95Zs2GoV2ziFOzxUg7z5lQOOhXtOk2fdR9mMyVM0IH/E2W
   Gv7EkrLjjVRvSWhenoZxmiaLPwecsagVvZpP8Fq/i5RQUO8P6gCwb95L8
   lSk9zAKzeVVdkvNFR7HxnVpCembpxrKPBHhmDO9e9+08QIw8wJmd7KNsh
   welbgDK2Ua29Bh8h5PMo1GTLOXUE5MsixNyyPFZl1kosrZo1iZeDdyNoA
   HLF/rI2ud1XtutwA0YAtqkW+adEiebf1bnMrMFhRCsNqtC1AX61jQzcUu
   g==;
X-CSE-ConnectionGUID: BlT9cZztTXiGPZx5WZVrUg==
X-CSE-MsgGUID: WHLNafKiSt6PQbeNyLBOJA==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5357555"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5357555"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:55:00 -0800
X-CSE-ConnectionGUID: amhe/hMdRBWvbHOw+jf/zg==
X-CSE-MsgGUID: J6VMJAYpRnGgqj8tr54K+A==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14059106"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa008.jf.intel.com with ESMTP; 05 Dec 2026 01:54:59 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmTo-00000001m0r-2Bsr;
	Sat, 05 Dec 2026 09:54:56 +0000
Date: Sat, 5 Dec 2026 17:54:48 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 1/3] ALSA: hda: core: Fix command creation error handling
Message-ID: <20261204164357.VeP1ejrV-lkp@intel.com>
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
CC: llvm@lists.linux.dev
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
:::::: branch date: 15 hours ago
:::::: commit date: 15 hours ago
config: x86_64-kexec (https://download.01.org/0day-ci/archive/20261204/20261204164357.VeP1ejrV-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204164357.VeP1ejrV-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204164357.VeP1ejrV-lkp@intel.com/

All errors (new ones prefixed by >>):

>> sound/hda/core/device.c:1151:31: error: too few arguments to function call, expected 6, have 5
    1150 |         unsigned int state = codec_read(hdac, nid, 0,
         |                              ~~~~~~~~~~
    1151 |                                 AC_VERB_GET_POWER_STATE, 0);
         |                                                           ^
   sound/hda/core/device.c:1063:12: note: 'codec_read' declared here
    1063 | static int codec_read(struct hdac_device *hdac, hda_nid_t nid,
         |            ^          ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    1064 |                         int flags, unsigned int verb, unsigned int parm,
         |                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
    1065 |                         unsigned int *res)
         |                         ~~~~~~~~~~~~~~~~~
   1 error generated.
--
   In file included from sound/hda/common/bind.c:14:
>> include/sound/hda_codec.h:333:65: error: too few arguments to function call, expected 6, have 5
     333 |         return snd_hdac_codec_read(&codec->core, nid, flags, verb, parm);
         |                ~~~~~~~~~~~~~~~~~~~                                     ^
   include/sound/hdaudio.h:157:5: note: 'snd_hdac_codec_read' declared here
     157 | int snd_hdac_codec_read(struct hdac_device *hdac, hda_nid_t nid,
         |     ^                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     158 |                         int flags, unsigned int verb, unsigned int parm, unsigned int *res);
         |                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   In file included from sound/hda/common/bind.c:14:
   include/sound/hda_codec.h:351:65: error: too few arguments to function call, expected 6, have 5
     351 |         return snd_hdac_codec_read(&codec->core, nid, flags, verb, parm);
         |                ~~~~~~~~~~~~~~~~~~~                                     ^
   include/sound/hdaudio.h:157:5: note: 'snd_hdac_codec_read' declared here
     157 | int snd_hdac_codec_read(struct hdac_device *hdac, hda_nid_t nid,
         |     ^                   ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
     158 |                         int flags, unsigned int verb, unsigned int parm, unsigned int *res);
         |                         ~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~~
   2 errors generated.


vim +1151 sound/hda/core/device.c

1b5e6167c27e1d sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1136  
78dd5e21b07505 sound/hda/hdac_device.c Takashi Iwai        2015-10-28  1137  /**
78dd5e21b07505 sound/hda/hdac_device.c Takashi Iwai        2015-10-28  1138   * snd_hdac_check_power_state - check whether the actual power state matches
1b5e6167c27e1d sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1139   * with the target state
1b5e6167c27e1d sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1140   *
1b5e6167c27e1d sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1141   * @hdac: the HDAC device
1b5e6167c27e1d sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1142   * @nid: NID to send the command
1b5e6167c27e1d sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1143   * @target_state: target state to check for
1b5e6167c27e1d sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1144   *
1b5e6167c27e1d sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1145   * Return true if state matches, false if not
1b5e6167c27e1d sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1146   */
1b5e6167c27e1d sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1147  bool snd_hdac_check_power_state(struct hdac_device *hdac,
1b5e6167c27e1d sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1148  		hda_nid_t nid, unsigned int target_state)
1b5e6167c27e1d sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1149  {
1b5e6167c27e1d sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1150  	unsigned int state = codec_read(hdac, nid, 0,
1b5e6167c27e1d sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08 @1151  				AC_VERB_GET_POWER_STATE, 0);

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
