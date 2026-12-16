Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797413804;
	b=NlWV6wJ3S/hYyYOERidi/ZV35S/FZAORS0d1c/DgkxmbpI/F+uloci98t9l5JPGYd/F4
	 FQh1/LUxdvMLsjVh0SLGYekSnm6PwBTPzIn/SM2PojXeGAtT69m5WPmRWm2YqxvJReHED
	 WKtc0YUXI7YlvBH8BFPYzWbMOdp1oJvqIU/E53IkjsKJSWKgRyZ2F5NBrpE0G3hyZHd4h
	 bR/cdlLb0Tdqa1K4/rSNhREo9XglHVWdv0fmR85NFaRN9NSlh5M1WRr9Od64pwTA9bxxb
	 iojUT1iND6HaHxMqP+EnuXFzNoufjRGR8lrW8vhOHE66/YvcH6xmD/keGE/6OUCnROA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797413804;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=pJROQaDbsRuM9hUnBs2uSbKBHrBRknH/wrrcrFX/7cA=;
	b=brhXqD45yWfd3Z76yk55Jyri/U8uzNvJnv9dvf41JC0JCYGYYRMca8yIQmW6drv7CkoU
	 ZCvGiJv2jw7FInpK+FxGWgtmIFkLFH6+alPOMomtEY1/kfLoo5Ve1M5wWr/84Rrwr68qW
	 KXbUXUg1kgLPQZnHla6mk0vqE2ux150mMK78UKTrBWF5429bm8738qj5fYQLA5OvWaUY3
	 hyzbNTW6dxbUuIBmGwxDCVtvzarxkzlRAr7i8radBKIFzRj4Puut/8cCCQfT64THsAqwj
	 OThtwNT36XYhVnm94ASj4rEt0FFHfnA6iSCWf0zOSXLoxPBosS5NNR/ZI7y93YImcaQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VAFDrIqa;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4891B606A31F
	for <oe-kbuild@lists.linux.dev>; Wed, 16 Dec 2026 09:36:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4891B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=VAFDrIqa
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797413804; x=1828949804;
  h=date:from:to:cc:subject:message-id;
  bh=LuFR1agPVnSZF4orTQpVfK9CyS0BbWiK+sjH0GvQLyM=;
  b=VAFDrIqaP62hPBPmUXyFAZ4UkbH9Ph+jx99wobJx6WYohK3ArMb0+Gk0
   CrUXQVxZ1XfQdYdI2eaRWPb5/EmuB+HWaEh1WgP1/Ka8l0Rw3GpqIODHM
   dpEUbC8usulCT0O9RqINbovP1Cm6Z12cEY3yKlibXBx84lWvGpjsSJJXW
   fGlOtgUmldOVtgSROS/6M1s4MRpXQIGbbYXCSQPuvF5RIdK0iENBfZVCe
   e3YK0chlK8bEjAfHRzt0Jv1AgulAVqwCY/zTvmEl7Ydf7k9Dqhb4bp7lQ
   Cddy4716OeMjrEVdUck8HDIVmOQLF3SKSu8nisBsnYPo2UACj7tY7GvVW
   A==;
X-CSE-ConnectionGUID: DIOp5aKIRBCfu0j3r7GWRA==
X-CSE-MsgGUID: d6ollee0RVKNfONiu2JRQA==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="1256197"
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="1256197"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 01:36:43 -0800
X-CSE-ConnectionGUID: QFr5PrRGSlyPoruOLJVkdQ==
X-CSE-MsgGUID: +iFnQRJBSf6IfCCmlBnMDA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,106,1794902400"; 
   d="scan'208";a="17197548"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 16 Dec 2026 01:36:42 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdlR8-000000003e9-48zd;
	Wed, 16 Dec 2026 09:36:38 +0000
Date: Wed, 16 Dec 2026 10:36:09 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [morimoto:sound-cleanup-2026-12-16-2 158/288]
 sound/soc/codecs/aw88261.c:912:68: error: invalid use of undefined type
 'struct snd_soc_dai'
Message-ID: <20261216103214.KB607roc-lkp@intel.com>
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
TO: Kuninori Morimoto <kuninori.morimoto.gx@renesas.com>

tree:   https://github.com/morimoto/linux sound-cleanup-2026-12-16-2
head:   c97cbcd0278895db76de46684cfd2dffd15ec506
commit: 54e1072f36ccc3e7b542eabc390c4983e21dd9de [158/288] ASoC: soc-dai: move struct snd_soc_dai to soc-dai.c
:::::: branch date: 5 hours ago
:::::: commit date: 5 hours ago
config: i386-randconfig-2200-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216103214.KB607roc-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
smatch: v0.5.0-9187-g5189e3fb
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261216/20261216103214.KB607roc-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261216103214.KB607roc-lkp@intel.com/

All errors (new ones prefixed by >>):

   sound/soc/codecs/aw88261.c: In function 'aw88261_startup':
>> sound/soc/codecs/aw88261.c:912:68: error: invalid use of undefined type 'struct snd_soc_dai'
     912 |         struct aw88261 *aw88261 = snd_soc_component_get_drvdata(dai->component);
         |                                                                    ^~
   sound/soc/codecs/aw88261.c: In function 'aw88261_mute_stream':
   sound/soc/codecs/aw88261.c:922:68: error: invalid use of undefined type 'struct snd_soc_dai'
     922 |         struct aw88261 *aw88261 = snd_soc_component_get_drvdata(dai->component);
         |                                                                    ^~


vim +912 sound/soc/codecs/aw88261.c

028a2ae256916e Weidong Wang         2023-08-04  908  
8b9cb258abf67a Vladyslav Tymoshchuk 2026-10-17  909  static int aw88261_startup(struct snd_pcm_substream *substream,
8b9cb258abf67a Vladyslav Tymoshchuk 2026-10-17  910  			   struct snd_soc_dai *dai)
8b9cb258abf67a Vladyslav Tymoshchuk 2026-10-17  911  {
8b9cb258abf67a Vladyslav Tymoshchuk 2026-10-17 @912  	struct aw88261 *aw88261 = snd_soc_component_get_drvdata(dai->component);
8b9cb258abf67a Vladyslav Tymoshchuk 2026-10-17  913  
8b9cb258abf67a Vladyslav Tymoshchuk 2026-10-17  914  	if (substream->stream == SNDRV_PCM_STREAM_PLAYBACK)
8b9cb258abf67a Vladyslav Tymoshchuk 2026-10-17  915  		aw88261->nonatomic = substream->pcm->nonatomic;
8b9cb258abf67a Vladyslav Tymoshchuk 2026-10-17  916  
8b9cb258abf67a Vladyslav Tymoshchuk 2026-10-17  917  	return 0;
8b9cb258abf67a Vladyslav Tymoshchuk 2026-10-17  918  }
8b9cb258abf67a Vladyslav Tymoshchuk 2026-10-17  919  

:::::: The code at line 912 was first introduced by commit
:::::: 8b9cb258abf67a96d126564eb063e8842b7c5113 ASoC: codecs: aw88261: complete the start at trigger time

:::::: TO: Vladyslav Tymoshchuk <tvlad744@gmail.com>
:::::: CC: Mark Brown <broonie@kernel.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
