Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796746225;
	b=nlPCF5KtnQVOuGWKGU/XgAkFR1wi+wx9tawMOGO6GQJNRYABZ9RFSu5sT3CuOe/tAUW1
	 ecDwSuQH34g7nkW37SeYuX7Ehyis/3hZniuoNKjYRnOPXSVDkJdoKhSrm07OzfZD9GWj9
	 5ZTIuEawtgE3GOmk+/mmX4C4iEHTZ+aisBMINqxBo6u8PWTf3b+fdp/Tmy476+J2TlQxp
	 D5Jl8VgUGYHDRDvQORfiXjlGhFgM/IsEwREgJHhHxbMpyivCoEM1lx0yL1xRhnP78Gmpt
	 Ca/BtQFtJnp/AHAO470DRbdOjaHhHHeYY3LrU8EdqfGdQ6F7sNXYiyobywLcVRRv9EA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796746225;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=XJPzJE+00gevPmQJWyn/Ok3B210Evo4S2+LbfmpT318=;
	b=3yguyS7EwUBjfrZ92+qtMqd66xQTHsJhPpB3FygVCV/kNsqQCRaOTULg55wnLOTOgVFy
	 6MppP60dsPH3F8MuoD8H0Uw4vj+/o2Ffau58O2CZu39huR0Ugw71OBdQkRSTmW9/XBthN
	 v13Y8EaVCk24KWs8AAyWlcB1LsOpo6cFYwvIVQ5hkvSdzlxWyFRB8prKpybvwf3Nas+v9
	 MGIXQkHmqqwU0/e2lhBNFM9YdGYELXF4+kiGilZXJnlMZy6aDNINXGtiwuIcF+Jejm/y7
	 s0Cu0HD6gjoHOQaeA1/sRYWEUlXTk8A3EaC4JoV5CdoMZAcOgRtUYW61+RFoSIzt1MA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EV8oDdgv;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3179C606A330
	for <oe-kbuild@lists.linux.dev>; Tue,  8 Dec 2026 16:10:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3179C606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EV8oDdgv
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796746224; x=1828282224;
  h=date:from:to:cc:subject:message-id;
  bh=XJPzJE+00gevPmQJWyn/Ok3B210Evo4S2+LbfmpT318=;
  b=EV8oDdgvj5Vk9iLWQaujogqmpI3QeFn0Beh4t9QcBqLDkY867+cGl12H
   eQ1wdJYGQ6eKggNV8EdEBLxYv4qqCteVFEyoBj2uqakgKvXqBpVO+7Hvh
   7eebIxjbx0RnxsYJxmoiiOY0V54D7sfjy5nzQIwUAy31T09SmoHYYpONN
   3VOp/5AVg97Q8B9mQVaKwXdy/+M5RigVK4n9s2O+OIlhNorrljlCPS9R+
   ve+GlUG69jOuBhMemSu+FKH1hyx0pBpOjeRmNgdhGVfNjsjQli/S7J9Rx
   f2O4Jw3HbrKxGeqZGCdmp8/oWE73CZYg2nv/XwPJ9ip+CMjVYqfWkJDGW
   w==;
X-CSE-ConnectionGUID: mhmM8lN3SgqhGfhocc4noA==
X-CSE-MsgGUID: iAtf/PmIQs6FcK358ZSXEg==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5608670"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5608670"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 08:10:23 -0800
X-CSE-ConnectionGUID: N0Fl0YApS9Ki+q2xs9pljA==
X-CSE-MsgGUID: gEmj82XSSc+Ud9zsJkVyeQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15226342"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 08 Dec 2026 08:10:22 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaxlk-00000000071-0HRi;
	Tue, 08 Dec 2026 16:10:20 +0000
Date: Tue, 08 Dec 2026 17:10:00 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [android-common:android12-kiwi-5.10 344/344]
 sound/pci/hda/hda_tegra.c:181 hda_tegra_runtime_resume() warn: variable
 dereferenced before check 'chip' (see line 172)
Message-ID: <20261208170539.r9Ja2Gi3-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: cros-kernel-buildreports@googlegroups.com

tree:   https://android.googlesource.com/kernel/common android12-kiwi-5.10
head:   7bff5f224ee5a390a614e2f75ad5e75d582a75ab
commit: c1256c531d6733bda3397e7428bcef2a9ad9dd1a [344/344] ALSA: hda/tegra: Reset hardware
:::::: branch date: 17 hours ago
:::::: commit date: 4 years, 2 months ago
config: arm64-randconfig-2200-20261208 (https://download.01.org/0day-ci/archive/20261208/20261208170539.r9Ja2Gi3-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261208170539.r9Ja2Gi3-lkp@intel.com/

smatch warnings:
sound/pci/hda/hda_tegra.c:181 hda_tegra_runtime_resume() warn: variable dereferenced before check 'chip' (see line 172)

vim +/chip +181 sound/pci/hda/hda_tegra.c

f2974aa21a414f Sameer Pujar    2019-01-22  164  
7472946915aad1 Arnd Bergmann   2019-03-04  165  static int __maybe_unused hda_tegra_runtime_resume(struct device *dev)
f2974aa21a414f Sameer Pujar    2019-01-22  166  {
707e0759f2f4ae Sameer Pujar    2019-01-22  167  	struct snd_card *card = dev_get_drvdata(dev);
707e0759f2f4ae Sameer Pujar    2019-01-22  168  	struct azx *chip = card->private_data;
707e0759f2f4ae Sameer Pujar    2019-01-22  169  	struct hda_tegra *hda = container_of(chip, struct hda_tegra, chip);
707e0759f2f4ae Sameer Pujar    2019-01-22  170  	int rc;
707e0759f2f4ae Sameer Pujar    2019-01-22  171  
c1256c531d6733 Dmitry Osipenko 2021-01-20 @172  	if (!chip->running) {
c1256c531d6733 Dmitry Osipenko 2021-01-20  173  		rc = reset_control_assert(hda->reset);
c1256c531d6733 Dmitry Osipenko 2021-01-20  174  		if (rc)
c1256c531d6733 Dmitry Osipenko 2021-01-20  175  			return rc;
c1256c531d6733 Dmitry Osipenko 2021-01-20  176  	}
c1256c531d6733 Dmitry Osipenko 2021-01-20  177  
ded9e8964d0020 Dmitry Osipenko 2021-01-20  178  	rc = clk_bulk_prepare_enable(hda->nclocks, hda->clocks);
707e0759f2f4ae Sameer Pujar    2019-01-22  179  	if (rc != 0)
707e0759f2f4ae Sameer Pujar    2019-01-22  180  		return rc;
707e0759f2f4ae Sameer Pujar    2019-01-22 @181  	if (chip && chip->running) {
707e0759f2f4ae Sameer Pujar    2019-01-22  182  		hda_tegra_init(hda);
707e0759f2f4ae Sameer Pujar    2019-01-22  183  		azx_init_chip(chip, 1);
23d63a31d9f44d Mohan Kumar     2020-08-25  184  		/* disable controller wake up event*/
23d63a31d9f44d Mohan Kumar     2020-08-25  185  		azx_writew(chip, WAKEEN, azx_readw(chip, WAKEEN) &
23d63a31d9f44d Mohan Kumar     2020-08-25  186  			   ~STATESTS_INT_MASK);
c1256c531d6733 Dmitry Osipenko 2021-01-20  187  	} else {
c1256c531d6733 Dmitry Osipenko 2021-01-20  188  		usleep_range(10, 100);
c1256c531d6733 Dmitry Osipenko 2021-01-20  189  
c1256c531d6733 Dmitry Osipenko 2021-01-20  190  		rc = reset_control_deassert(hda->reset);
c1256c531d6733 Dmitry Osipenko 2021-01-20  191  		if (rc)
c1256c531d6733 Dmitry Osipenko 2021-01-20  192  			return rc;
707e0759f2f4ae Sameer Pujar    2019-01-22  193  	}
707e0759f2f4ae Sameer Pujar    2019-01-22  194  
f2974aa21a414f Sameer Pujar    2019-01-22  195  	return 0;
f2974aa21a414f Sameer Pujar    2019-01-22  196  }
f2974aa21a414f Sameer Pujar    2019-01-22  197  

:::::: The code at line 181 was first introduced by commit
:::::: 707e0759f2f4aefcc5c3f08ce5fb9e98495fdc93 ALSA: hda/tegra: implement runtime suspend/resume

:::::: TO: Sameer Pujar <spujar@nvidia.com>
:::::: CC: Takashi Iwai <tiwai@suse.de>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
