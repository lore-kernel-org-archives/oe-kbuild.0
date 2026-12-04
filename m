Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796365378;
	b=3M7arEOZ1jhRcwRzMeVXpheaJ+gFXhmE3hOjt+SsQnbdFYa3bAFo0mHl5MyXBFy1qX9u
	 B57ZrE4xunNaig6pNu2WkDsxRKZC7hIaJe2Ux9w8IpUHN1l/qlUlUR5Zz0xRiy3IS8RiC
	 bENm7zFkxtbnNU8mD4eg33Oyw/lpc1YbgfwZpBCAw1xyB8zbOWtukyBqkHsCiBwX+6hv8
	 LLp8Ec+Z8b2tdz6uRkXPr0nKefbRmT7qC3pT56rp1X9vJ/cILaef63yEeCkxn5dnqnbEf
	 wobfFJK4fOuXhnhLs7rnvqzLqs+sWDhZ9NWZ5rCSHwzldr2oIMbcLiZKexDd/LawByA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796365378;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=2o/1tP9aw0A5mCL6Dkpm83t1Q7uwSu075v86CusYrVM=;
	b=VMdb30zzGFJVlp2ckXYAtYTQZd23AI7VdrpVXuBGOXuEdiyZ1tq7fRngrcVG4mv5do7v
	 ECEL+KAs0pvr0ercuD1m+q8ZH78YD2azcHsm62myIGxbcmTyQcZcDvNF8Yzs17TfKOxeI
	 RsPDuQUrMTAfqh5ed7oRYwB8trs9G4LkSg1aytTxYtxoRz06x0x3+7U7aHJPfZkOOUgnN
	 iGgAGXkY516kaosVVebUrvpo/EYnZKg1xYZxbOOi3dKxMqFJ9krl/tvtq2bW+sQXQAUAf
	 cT38IT8WdgAmS7HO5N9VyBjkF5ClACDYwMBMypq8cObl3aI88zGv/ntk8ozemdS+G4A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BBvKpHch;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DA5F606A32D
	for <oe-kbuild@lists.linux.dev>; Fri,  4 Dec 2026 06:22:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DA5F606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=BBvKpHch
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796365378; x=1827901378;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=2o/1tP9aw0A5mCL6Dkpm83t1Q7uwSu075v86CusYrVM=;
  b=BBvKpHchM5ew6AbGkE02JyanMMbytL/PdYF4Go/LxSKYAsllGBMzJkK3
   d82TdwQpyUBByaenchFOTfBVyAWtD5AyvhRgsaK0WzOxj6y3WLjnugNkn
   3rPFGQAW2vW9hfHeF28NQp7cPnW/D/vcRoGF/9n5xZKCjBK7XEJXpkvs4
   qcQMJAvdbJ+AMCwKkrQwnBc6JrH5Q+lxYaLREsJgZnRUPXPYtxj7iC3gD
   LVweQ7NIxufcl/B1pRWKo3nKnJhtO061eaa4uOxQlftB2KFbvR6MhuBZ8
   hAWingWdtAnwmA/aqVHYMtAmUSQf4Jh0mgT3BVv/zS9fz9/+yryPt9sRc
   A==;
X-CSE-ConnectionGUID: Qht/jB66QFKT+pBy9GqZeA==
X-CSE-MsgGUID: MyHNI9bJTYKXlHedyR7+EQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11985"; a="5224810"
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="5224810"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 03 Dec 2026 22:22:57 -0800
X-CSE-ConnectionGUID: FnrgZ0EWQkO2wVTwqko2AQ==
X-CSE-MsgGUID: YczQ4Z2sQsu6V5TMvJX4/g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,77,1794902400"; 
   d="scan'208";a="13816214"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa005.jf.intel.com with ESMTP; 03 Dec 2026 22:22:56 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZMh3-00000001jPZ-3RCB;
	Fri, 04 Dec 2026 06:22:53 +0000
Date: Fri, 4 Dec 2026 14:22:17 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 1/3] ALSA: hda: core: Fix command creation error handling
Message-ID: <20261204141252.0oLIqhYH-lkp@intel.com>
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
:::::: branch date: 13 hours ago
:::::: commit date: 13 hours ago
config: arc-allmodconfig (https://download.01.org/0day-ci/archive/20261204/20261204141252.0oLIqhYH-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 16.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261204/20261204141252.0oLIqhYH-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261204141252.0oLIqhYH-lkp@intel.com/

All errors (new ones prefixed by >>):

   sound/hda/core/device.c: In function 'snd_hdac_check_power_state':
>> sound/hda/core/device.c:1150:30: error: too few arguments to function 'codec_read'; expected 6, have 5
    1150 |         unsigned int state = codec_read(hdac, nid, 0,
         |                              ^~~~~~~~~~
   sound/hda/core/device.c:1063:12: note: declared here
    1063 | static int codec_read(struct hdac_device *hdac, hda_nid_t nid,
         |            ^~~~~~~~~~
--
   In file included from sound/soc/codecs/hdac_hda.c:19:
   include/sound/hda_codec.h: In function 'snd_hda_codec_read':
>> include/sound/hda_codec.h:333:16: error: too few arguments to function 'snd_hdac_codec_read'; expected 6, have 5
     333 |         return snd_hdac_codec_read(&codec->core, nid, flags, verb, parm);
         |                ^~~~~~~~~~~~~~~~~~~
   In file included from include/sound/hdaudio_ext.h:5,
                    from sound/soc/codecs/hdac_hda.c:17:
   include/sound/hdaudio.h:157:5: note: declared here
     157 | int snd_hdac_codec_read(struct hdac_device *hdac, hda_nid_t nid,
         |     ^~~~~~~~~~~~~~~~~~~
   include/sound/hda_codec.h: In function 'snd_hda_codec_write_sync':
   include/sound/hda_codec.h:351:16: error: too few arguments to function 'snd_hdac_codec_read'; expected 6, have 5
     351 |         return snd_hdac_codec_read(&codec->core, nid, flags, verb, parm);
         |                ^~~~~~~~~~~~~~~~~~~
   include/sound/hdaudio.h:157:5: note: declared here
     157 | int snd_hdac_codec_read(struct hdac_device *hdac, hda_nid_t nid,
         |     ^~~~~~~~~~~~~~~~~~~


vim +/codec_read +1150 sound/hda/core/device.c

1b5e6167c27e1d3 sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1136  
78dd5e21b075053 sound/hda/hdac_device.c Takashi Iwai        2015-10-28  1137  /**
78dd5e21b075053 sound/hda/hdac_device.c Takashi Iwai        2015-10-28  1138   * snd_hdac_check_power_state - check whether the actual power state matches
1b5e6167c27e1d3 sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1139   * with the target state
1b5e6167c27e1d3 sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1140   *
1b5e6167c27e1d3 sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1141   * @hdac: the HDAC device
1b5e6167c27e1d3 sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1142   * @nid: NID to send the command
1b5e6167c27e1d3 sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1143   * @target_state: target state to check for
1b5e6167c27e1d3 sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1144   *
1b5e6167c27e1d3 sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1145   * Return true if state matches, false if not
1b5e6167c27e1d3 sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1146   */
1b5e6167c27e1d3 sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1147  bool snd_hdac_check_power_state(struct hdac_device *hdac,
1b5e6167c27e1d3 sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1148  		hda_nid_t nid, unsigned int target_state)
1b5e6167c27e1d3 sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08  1149  {
1b5e6167c27e1d3 sound/hda/hdac_device.c Subhransu S. Prusty 2015-10-08 @1150  	unsigned int state = codec_read(hdac, nid, 0,

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
