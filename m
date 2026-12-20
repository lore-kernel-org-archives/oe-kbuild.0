Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797764765;
	b=Sc1hL2QMI49Jr2X8CWnk+DLD2Foexe95hMiKBu4ITxxYZReoc1H2bzfhYcNPlohn6yZ5
	 +oZ4HAgy1hpaX5NWlZguGJfRP6OCBXJW0Mv5E3eRN0+rjh81Cur/hL67Due/N0kgO9Rq4
	 otwNgQFhHlbmG+0x8b927uY9HIWkz4xJpDMolM+y04uHG43uhl/cy/G6ryUA14Bo0d9PH
	 y381YJ/WURg2cFxYIZw72F5SXXjUCMCA9pANGj1R2b2YqAoQ8cS1UhyP+E/+rBI5SvxAr
	 I2TFMjJApYBbG+zPWnAEGWFs8/do+xNJV5rz+ZQ9O3Ke/krbwFzBWQOt3+W8VDm2cvw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797764765;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=ETmc3J5oLQuNaNvyGdBHYls+GzKdIVQmgXW0GMRMQuA=;
	b=rcDdc2VOSkizYKrmMFFIo5VFduYtBxoBRHE5yjv5Iw3zszBzm4RGUsLkF8ER/hbRfBYz
	 v4O1ToV3ejKBzJ6r5fXqiMw3sPGFYBtIiZLQ6ozJkLuykYvz3RVe2Lw3wCASVK6JNv2K5
	 GS43hpvz14CeUv8rmOmL7Vvs69MZU2P+yoZkFM/DfoJsiZ7wG5EvfBJcpLmxP2VHBtX9p
	 W7h8G2vnkz9a2xpepe0N284jCgN3At+Lt8HxqEMo0sMo40RFY2jdnFYdsT+oRjKmscOVm
	 3brUKLRpYzZdPzWlh2Fu7kmK6m8YIWZH4Bzz34NfBkKQ+frh4MP0bYUzHg24wQ8SywA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QUh1Dq00;
	arc=none smtp.remote-ip=192.198.163.11
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 697EE606A32F
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 11:06:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 697EE606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=QUh1Dq00
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797764766; x=1829300766;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=ETmc3J5oLQuNaNvyGdBHYls+GzKdIVQmgXW0GMRMQuA=;
  b=QUh1Dq00vgnE63GiQiQwJqh908U+4ezyMiUCYbdNfeWMSXdA+SibgGf8
   JZPB5/A7yPUClbgCpBCrar1Aec/NNOLKlXOfdTRs9igpQiJ6jQctYJ1Rv
   UpekOPGCMpoR3yvtjqWQeO9f/0TdLNlMaEA96QqSH9bpyiFweO2eG0CAZ
   WiqteaJYxbm6mRoXOCCWNRS1jfItj7TPvJMrXbfDdo5hFYPgnIIqpsaJC
   zj1RlQwq9+saX7JdVlmZyic/7/g451H1H/9Lbn4XYyV5WLn9aOJxoogbR
   I9gfuhuJMbL43FY406xf84EQMiYdZm2NKbmNEzu29GiqQ8Nv3p6cwCLx/
   A==;
X-CSE-ConnectionGUID: F0whOnzqRLCE82gP4MhyzA==
X-CSE-MsgGUID: mVyOfvIRT2CSOGF2aaKzQw==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="6786590"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="6786590"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa105.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 03:06:05 -0800
X-CSE-ConnectionGUID: EA2VBg47TpaHkXTv32Dwhw==
X-CSE-MsgGUID: hsR+GiN8SRGzVCuxXN+4aw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18340588"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 20 Dec 2026 03:06:04 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfEjq-00000000050-12SK;
	Sun, 20 Dec 2026 11:06:02 +0000
Date: Sun, 20 Dec 2026 12:05:03 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v4 3/4] drm/intel-display: introduce new kernel module
 for Intel display
Message-ID: <20261220120414.d540awOi-lkp@intel.com>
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
config: riscv-defconfig (https://download.01.org/0day-ci/archive/20261220/20261220120414.d540awOi-lkp@intel.com/config)
compiler: clang version 19.1.7 (https://github.com/llvm/llvm-project cd708029e0b2869e80abe31ddb175f7c35361f90)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220120414.d540awOi-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261220120414.d540awOi-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dsc_dp_rc_buffer_size' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_connector_attach_content_protection_property' undefined!
ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_hdcp_update_content_protection' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_hdcp_check_ksvs_revoked' undefined!
ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dsc_compute_rc_parameters' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dsc_set_rc_buf_thresh' undefined!
ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dsc_setup_rc_params' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dsc_pps_payload_pack' undefined!
ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dsc_dp_pps_header_init' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dsc_dump_config' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
