Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796464560;
	b=sj/Yq0tOyDoz7BglnZicJSpG3XbPxXbfRXoE+wS12UYFyEKog3aN25zkaKbuxaTi9ByX
	 yXlTwhBu0Lwv+JqA0iiO109mQ/7wklo1JoIsUbEGu+d1qFOCDxx5jCPOInSvTrMNzyUOQ
	 h3yF0pViZbv59CDJJo7QkVIa7BfyYXs/GyVjk9clzBeu8cTAJJzbL4le0fflWq1Uwuoav
	 uZz8hThr2lrRiWF5iMRgls4LS4wjUZR4zBFnyDl9Seof81gvjOpSD3ld5zCDNfA+A4gdU
	 /ogPjDWiJAMk6wRkLl2cRPUv33sy2HwE0YfLANHW1naOxuV8FNzh+x/1rrcVDyle0BQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796464560;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=dpgGlo8BzAZ2jTkNe2mDQwQtevV89P5ciecCr2HmiKI=;
	b=nCSSsi7HaT6N8lWTg3R+3BvuRqLoU2EDxrcYOyiwP/yFR9dRDFUeQjDTEDKgXFGHTk+q
	 TznGgExwEJxT9iOTqC0kqpDnegVBgPzvuoWE4yENEmO/pAzLZgjXcl5g1J5NaFZ3Y5FMn
	 blA04qTuolZB3RxkMWW0fUhkqrM96MVTAMJAX8EXEmUBXfJVZ3F29+hQmF/036D/wSUt6
	 DJzsmw+zG8O7f4P54FDzZ8dzrS69ST1EEbuYWbLgJxil2msSVPHphNT3RHPifFgS2R2it
	 ftZt3Te0hXks90h9gKpwxx2CB8Ajc0AYLCiiyuQR1ia1Um6PEmCo9bjgyH+sswctWFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JxKB7iF8;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AE55606A322
	for <oe-kbuild@lists.linux.dev>; Sat,  5 Dec 2026 09:55:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AE55606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JxKB7iF8
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796464560; x=1828000560;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=dpgGlo8BzAZ2jTkNe2mDQwQtevV89P5ciecCr2HmiKI=;
  b=JxKB7iF8X+XaZvqwb+4dUy7XNUJv09PiVTrRao1f0FlwK7rCZDvMb8zk
   fznijlXOaMenB0TARpRsUoPIzJzUju7keRcyIzrrKkO9+v9I96Wgtp1i/
   pdaQZv1pqJA/PkiQ8dKaCsQfNgelEbLPgrnxpL654pIklqSasmwKSsKwv
   qPS5O6JOcb7ULhTKke1Fjd1Le0a/33gAryTEE+hwOuqBTgb1vNCyAganb
   eELs3gYiTHCeureAiB8lQBE3McOrs3KKIy9XmdqLe3Couk8XwPx5P2kYs
   xqdHlwf2SBB4V9AthGpB8ajCFEPPSttODTipgH9b4xcmVghWLEwRQMd6C
   A==;
X-CSE-ConnectionGUID: gYhnXy3iSbikaBoSyMvwgQ==
X-CSE-MsgGUID: clei8AM8TESBxAEsXzasYw==
X-IronPort-AV: E=McAfee;i="6800,10657,11986"; a="5442051"
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="5442051"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 05 Dec 2026 01:56:00 -0800
X-CSE-ConnectionGUID: OKPZ9uLsTfuLfK2zVnGxkg==
X-CSE-MsgGUID: p62hY1CxSAORIaIBDuVKOA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,80,1794902400"; 
   d="scan'208";a="14292185"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa007.jf.intel.com with ESMTP; 05 Dec 2026 01:55:59 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xZmUm-00000001m1V-35Du;
	Sat, 05 Dec 2026 09:55:56 +0000
Date: Sat, 5 Dec 2026 17:55:12 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 05/13] platform/x86: lenovo: tlmi: New tlmi driver for
 common WMI implementation
Message-ID: <20261205013343.OMNtwiK9-lkp@intel.com>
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
In-Reply-To: <20261204022032.3074618-6-mpearson-lenovo@squebb.ca>
References: <20261204022032.3074618-6-mpearson-lenovo@squebb.ca>
TO: Mark Pearson <mpearson-lenovo@squebb.ca>
TO: mpearson-lenovo@squebb.ca
CC: derekjohn.clark@gmail.com
CC: i@rong.moe
CC: hansg@kernel.org
CC: ilpo.jarvinen@linux.intel.com
CC: platform-driver-x86@vger.kernel.org
CC: linux-kernel@vger.kernel.org

Hi Mark,

kernel test robot noticed the following build errors:

[auto build test ERROR on linus/master]
[also build test ERROR on v7.4-rc5 next-20261203]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Mark-Pearson/platform-x86-lenovo-think-lmi-Convert-name-arrays-to-pointers/20261203-212010
base:   linus/master
patch link:    https://lore.kernel.org/r/20261204022032.3074618-6-mpearson-lenovo%40squebb.ca
patch subject: [PATCH 05/13] platform/x86: lenovo: tlmi: New tlmi driver for common WMI implementation
:::::: branch date: 13 hours ago
:::::: commit date: 13 hours ago
config: x86_64-rhel-9.4 (https://download.01.org/0day-ci/archive/20261205/20261205013343.OMNtwiK9-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261205/20261205013343.OMNtwiK9-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261205013343.OMNtwiK9-lkp@intel.com/

All errors (new ones prefixed by >>):

   drivers/platform/x86/lenovo/tlmi-config.c: In function 'tlmi_config_probe':
>> drivers/platform/x86/lenovo/tlmi-config.c:73:73: error: implicit declaration of function 'MKDEV' [-Wimplicit-function-declaration]
      73 |         td->class_dev = device_create(&firmware_attributes_class, NULL, MKDEV(0, 0),
         |                                                                         ^~~~~


vim +/MKDEV +73 drivers/platform/x86/lenovo/tlmi-config.c

25b27328a38db62 Mark Pearson 2026-12-03  52  
25b27328a38db62 Mark Pearson 2026-12-03  53  static int tlmi_config_probe(struct wmi_device *wdev, const void *context)
25b27328a38db62 Mark Pearson 2026-12-03  54  {
25b27328a38db62 Mark Pearson 2026-12-03  55  	struct component_match *match = NULL;
25b27328a38db62 Mark Pearson 2026-12-03  56  	guid_t tlmi_attr_guid;
25b27328a38db62 Mark Pearson 2026-12-03  57  	struct think_lmi *td;
25b27328a38db62 Mark Pearson 2026-12-03  58  	int ret;
25b27328a38db62 Mark Pearson 2026-12-03  59  
25b27328a38db62 Mark Pearson 2026-12-03  60  	guid_parse(TLMI_ATTRIBUTE_GUID, &tlmi_attr_guid);
25b27328a38db62 Mark Pearson 2026-12-03  61  
25b27328a38db62 Mark Pearson 2026-12-03  62  	/* At minimum need to support BIOS settings */
25b27328a38db62 Mark Pearson 2026-12-03  63  	if (!wmidev_exists(&tlmi_attr_guid))
25b27328a38db62 Mark Pearson 2026-12-03  64  		return -EOPNOTSUPP;
25b27328a38db62 Mark Pearson 2026-12-03  65  
25b27328a38db62 Mark Pearson 2026-12-03  66  	td = devm_kzalloc(&wdev->dev, sizeof(struct think_lmi), GFP_KERNEL);
25b27328a38db62 Mark Pearson 2026-12-03  67  	if (!td)
25b27328a38db62 Mark Pearson 2026-12-03  68  		return -ENOMEM;
25b27328a38db62 Mark Pearson 2026-12-03  69  
25b27328a38db62 Mark Pearson 2026-12-03  70  	td->config_wdev = wdev;
25b27328a38db62 Mark Pearson 2026-12-03  71  	dev_set_drvdata(&wdev->dev, td);
25b27328a38db62 Mark Pearson 2026-12-03  72  
25b27328a38db62 Mark Pearson 2026-12-03 @73  	td->class_dev = device_create(&firmware_attributes_class, NULL, MKDEV(0, 0),
25b27328a38db62 Mark Pearson 2026-12-03  74  				      NULL, "%s", "tlmi");
25b27328a38db62 Mark Pearson 2026-12-03  75  	if (IS_ERR(td->class_dev))
25b27328a38db62 Mark Pearson 2026-12-03  76  		return PTR_ERR(td->class_dev);
25b27328a38db62 Mark Pearson 2026-12-03  77  	dev_set_drvdata(td->class_dev, td);
25b27328a38db62 Mark Pearson 2026-12-03  78  
25b27328a38db62 Mark Pearson 2026-12-03  79  	/* Register the other components */
25b27328a38db62 Mark Pearson 2026-12-03  80  	tlmi_attr_match_add(&wdev->dev, &match);
25b27328a38db62 Mark Pearson 2026-12-03  81  
25b27328a38db62 Mark Pearson 2026-12-03  82  	ret = component_master_add_with_match(&wdev->dev, &aggregate_ops, match);
25b27328a38db62 Mark Pearson 2026-12-03  83  	if (ret)
25b27328a38db62 Mark Pearson 2026-12-03  84  		device_unregister(td->class_dev);
25b27328a38db62 Mark Pearson 2026-12-03  85  
25b27328a38db62 Mark Pearson 2026-12-03  86  	return ret;
25b27328a38db62 Mark Pearson 2026-12-03  87  }
25b27328a38db62 Mark Pearson 2026-12-03  88  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
