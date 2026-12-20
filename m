Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.5
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797761643;
	b=sPLpbJf9NKoaE2i+xuuPyrjfloCffpEvVnCSz5bgQASjIBUmbhOBO8yfsLlZBkHyy20F
	 6o1REdcFVmv38XlhyB4CsCmIZ+aakwGpcT4CoYWo327VYGQgX6dOEm9suXbaSfDFqhGV2
	 l5WpY0xVzwhyhHqjzHTH5fb++BVxWb0gQ4q7CJx+UfnfgwWrOgkGbuP2HFRVYT+YG5cAM
	 WnUnTcOgFzqLO5YVUK7lWSffWpdfK0xiQSTYzxlzcFEmceRfij2M1EJpwD5+9gBnU5Ppm
	 6s8liRZ5T8sq+Y6ooseyAF/A4lIZiiHBIqRYh9LXakR2b9N94n+BAZl1tROIfCtnDmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797761643;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=dBo3wUg3+UQ+MFA1UU89EPrLWzCWaiyssybXxGy83SY=;
	b=u/8sz+IyIt6a/ZDolv0O9RDfPivN7+vZEa1xiIKDlGKfFGWrwZ2JCeS2tChvM2CHOIpd
	 maw3gnST7KRIB2qLReiitsQhCYqbxLSKyshkjxa+4xo5GcIBbo9vj/4JgLR8iy6uKjxpJ
	 Z00S25N2avT0M8JwpkMB779cobvmaaM4BZ+mKtA/ZQ8c44AgydfosWY73hOhZcsO2yYBU
	 WQpJ0XY4+v1BZWwvCm3pOML5jDcXnBYNpcFyOUWyBQUJ0wBla0EplS8ZjgKcG6tsjR5PF
	 mxqkgH+TfTWJJJrC5R8OAMIwmkXnkjEX9WUEbY0R4fIPtv8tsmcJ7VZAn76GMVdxEBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZlQy0+qF;
	arc=none smtp.remote-ip=192.198.163.5
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.5])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFF6B606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 10:14:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFF6B606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZlQy0+qF
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797761643; x=1829297643;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=fCO3LyCqvQGJn3LCO45B7VszpqaprJehQYp0G/2Ine0=;
  b=ZlQy0+qFJYNVrTWosp7XJ5IkzyM8kkk+vvYAQ0SHdqXpE8RA88GZYEo4
   rBQ3ukq6la1Ht/UkwN6M1yvlqxhSXX0iEK53N1ohXuXY4PaL2Jzx34iTv
   a0fV2cu3t+E7VJsF+L87yRinJiB0v602W3WAUq9Vh9vr5ACJpcTc4bDbv
   Wp/Aflqi/aoww5rK1tUQ9ymdRhdGbYo5xkknoIkAVtcW7t50kXy6qncto
   VhpCGKHTov11THR4F2pUBOzjbhaPFnJelIqcn5JNGWs2DPfN6cvHJNuFo
   J4VTcX6O6H+J2do36AA9QBU6zP//lZXIFiHExFrg4gh1SDEpxTPAbZbzK
   A==;
X-CSE-ConnectionGUID: 2Vi/KuweTJeQVylt6XLb1Q==
X-CSE-MsgGUID: hIC3TUGWQeSl806Guu+JbQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12001"; a="914398"
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="914398"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa115.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 02:14:03 -0800
X-CSE-ConnectionGUID: Kyzgr7XzQmWSCiFkjQIyLA==
X-CSE-MsgGUID: bhjWSqyuSAGIpJMbtYNb1Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,116,1794902400"; 
   d="scan'208";a="18319207"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 20 Dec 2026 02:14:02 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfDvT-00000000043-05oy;
	Sun, 20 Dec 2026 10:13:59 +0000
Date: Sun, 20 Dec 2026 11:13:34 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v4 3/4] drm/intel-display: introduce new kernel module
 for Intel display
Message-ID: <20261220111238.0AD5xEbz-lkp@intel.com>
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
config: x86_64-randconfig-2010-20261220 (https://download.01.org/0day-ci/archive/20261220/20261220111238.0AD5xEbz-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220111238.0AD5xEbz-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261220111238.0AD5xEbz-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dsc_dp_rc_buffer_size' undefined!
ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_connector_attach_content_protection_property' undefined!
ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_hdcp_update_content_protection' undefined!
ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_hdcp_check_ksvs_revoked' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'mipi_dsi_set_maximum_return_packet_size' undefined!
ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dsc_compute_rc_parameters' undefined!
ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'mipi_dsi_dcs_nop' undefined!
ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'mipi_dsi_create_packet' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'mipi_dsi_packet_format_is_long' undefined!
ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'mipi_dsi_dcs_read' undefined!
WARNING: modpost: suppressed 11 unresolved symbol warnings because there were too many)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
