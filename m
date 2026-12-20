Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797779959;
	b=gnODtr+SK3H24vP3iGDR7snPKB5FCfWgGIIXwhvjgJ51blWh7Fz6MCuKmLrpJM1CMsO2
	 AiMg8W0SdYB06L7wiZ5LPDWWRhAXNGQ+zO8YjccUHTGoy002gzRegkMeYvrnf1ZacZJsv
	 s565UzgoKLU6OPVD/ptYju5RRbgXqvR+Gw1GvjCh/v3Ti09Y44ypEjfkH7EXfAkK2U92U
	 mfRn7Gf0JsqntMjggfpCbJb10gAmppnKAqoQjfAbb3cf9az/KKLroYPWocOLJcxreXZ21
	 2W620gYIDoCAbG1LixPTm+2mcN+u1DgRWrszUysHrKNOm4svoVGxGvb0jXUIh9EtRzQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797779959;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=szXiAKTuI19WZkkBE7JAdffnFoOcFOB2VfOzD+28a90=;
	b=fk5aQSNcjpfURM+6EG0yavUCtFFBjNPDUaQI+1t8T+3HBhjFo2D/3j7H0NykICxR1bJ5
	 DcPE7+90g54Tg+PEBfpq3mAYnGdlQMBVFU/MARCpayGsO/UGdr06UhqD/AbGyLUSbdYPV
	 qSQToMyGkXrP4EIEHAWdXhTPgb0Mh0akhfzWK3htjfM1ozMHPVB9hA1qeK/iqWHwGUs/d
	 hMOibIT2PM1VlQbyf9HIubeIDQ1YkzdlzaF7TBTt+o51CcmtmIRxdOsJGM2XJF8WgLACU
	 1v4xFn9qXYlt8PVB6CJcT0LwHO36R1gOr1JaRw5rMORgWShl6UgAwt/Ih2qW/WHRoaw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hMEwobDk;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4BF01606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 15:19:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4BF01606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=hMEwobDk
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797779957; x=1829315957;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=5OnaaPf46y6uL3wZhfellXkpTZjnGjZDb26K+pabQE0=;
  b=hMEwobDksO+tgClqy7aLim57j4zvHsy/+Rpsc7z33YofdS1cDTQ2qIrn
   JynV+hKdzFmzWmGXbGRFzMPzesihXndoStzWiN/HZ2c6LfjFus8B5WBcX
   R9b+Zlgq/z+f1U8nNyrntRX8hvhlcXc40dwJaoSAt9E/EHAtAnpOnPKsb
   t4g9RlNQy36vjDVnKM0jw5y8Hte3B14jvyRf1NRBAr3HiAeRoZg5lQJoD
   1e+bY9LswXWQ6LswpcdkVq6xUE28BnktNqjn1ugxJdNUwD6QhOw/8HiJz
   el9Ix2BCg4igK1vowk9GqpezrrNNXtCe8qqe+wPhvo7U1m/LXQGmIHtzK
   A==;
X-CSE-ConnectionGUID: 7dinQUOMRZOkSpuR/Bykdw==
X-CSE-MsgGUID: yHK11UsqRby1ie2x9IZf+Q==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="1637811"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="1637811"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 07:19:17 -0800
X-CSE-ConnectionGUID: UblqYjpSTn6b+xbPHzZsMQ==
X-CSE-MsgGUID: OwG+YHZyTkGIkfbHMNzvlQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18687771"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 20 Dec 2026 07:19:16 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfIgr-0000000007b-1Jjh;
	Sun, 20 Dec 2026 15:19:13 +0000
Date: Sun, 20 Dec 2026 16:19:02 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v4 3/4] drm/intel-display: introduce new kernel module
 for Intel display
Message-ID: <20261220161111.AicPZp5G-lkp@intel.com>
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
In-Reply-To: <7bdadd57b7701922b02f897e3ab57047880cf093.1797528775.git.jani.nikula@intel.com>
References: <7bdadd57b7701922b02f897e3ab57047880cf093.1797528775.git.jani.nikula@intel.com>
TO: Jani Nikula <jani.nikula@intel.com>
TO: intel-gfx@lists.freedesktop.org
TO: intel-xe@lists.freedesktop.org
CC: dri-devel@lists.freedesktop.org
CC: jani.nikula@intel.com
CC: jeevan.b@intel.com

Hi Jani,

kernel test robot noticed the following build errors:

[auto build test ERROR on 8edd09dce60210eccc19c11e1842f281183027a3]

url:    https://github.com/intel-lab-lkp/linux/commits/Jani-Nikula/drm-xe-display-remove-xe-display-kunit-tests/20261217-193613
base:   8edd09dce60210eccc19c11e1842f281183027a3
patch link:    https://lore.kernel.org/r/7bdadd57b7701922b02f897e3ab57047880cf093.1797528775.git.jani.nikula%40intel.com
patch subject: [PATCH v4 3/4] drm/intel-display: introduce new kernel module for Intel display
:::::: branch date: 3 days ago
:::::: commit date: 3 days ago
config: i386-randconfig-2009-20261220 (https://download.01.org/0day-ci/archive/20261220/20261220161111.AicPZp5G-lkp@intel.com/config)
compiler: gcc-12 (Debian 12.4.0-5) 12.4.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220161111.AicPZp5G-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261220161111.AicPZp5G-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'mipi_dsi_dcs_read' undefined!
ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'mipi_dsi_dcs_nop' undefined!
ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'mipi_dsi_create_packet' undefined!
ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'mipi_dsi_attach' undefined!
ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'mipi_dsi_dcs_write' undefined!
ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'mipi_dsi_generic_write' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'mipi_dsi_picture_parameter_set' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'mipi_dsi_dcs_write_buffer' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'mipi_dsi_compression_mode' undefined!
ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'mipi_dsi_packet_format_is_long' undefined!
WARNING: modpost: suppressed 1 unresolved symbol warnings because there were too many)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
