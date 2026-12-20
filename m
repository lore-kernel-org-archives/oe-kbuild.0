Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797787885;
	b=V+iFOWKsRlacrRgQDTw9H76M00XHu90JWeqNi6sgP/uDKWUnv/oZjWdD38B7T/1zJm1o
	 OZ3jTSTC1/v6DugNPmbyzcR4OrqQk5/kwlHKwJrZVj9sIR2dn8KnWrEghEwXIo0FxE4F0
	 t1W6DuxXkn1KJjqQI1U/it8/Ryzpemh4BB6gPRuKH8eDmWMUgTpzyEhpQ3vpRZwzwXInU
	 vJVuUWRjrm8lD1zCfPw5a7WzWd0qrOdPlHIfCpZREkmNE/7yzBZiunmiC6qnExP5negY9
	 CgJ950DuxTqpRIGlfobgEgqxXjP5PH2nKLsRDZzUBGX1DBSHJZ/5Jm1pM1Hwl0JyyMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797787885;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=xkcygUCAEuWzR1zfq8C+7nmoOKdNcMWMbUCzD0GfHAE=;
	b=YYhnBDd19WW+9MfbkfJZzw1j5BMqDPGCdl1nwvt7eoRP57Zb6vUclj7Sz8+c3gHFTW1X
	 +8CGxH0U0mVX3c3cFWJMHxbpDRteihpBMeEdzdhPJ+WqgEqxuYjbtrH2hsgkcCh/a8ie6
	 el64GwxYUEpvMtor8+7LF6UJesvoBa7p9Tp/+X6Vy/Zcil3SltgWDFmWIOOY+tc6NxZ7g
	 Cnf1sYi2vZ6CvSaMRAug8MiKOPLH9VUXzqHfLufNczg+TRCjRG+XimG3nZJJhKzrrvzU2
	 GRuyOep6ARqiNYeBII5KWnLx5oGwy84Vwl7Q3mCIMAbannBx22tw1ZPZYDo2/4piUWw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TRQkEOl9;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DBAA4606A31A
	for <oe-kbuild@lists.linux.dev>; Sun, 20 Dec 2026 17:31:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DBAA4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=TRQkEOl9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797787884; x=1829323884;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=YyPcE6GUFoR+Jp2hQDgo7Wc2p4i1sl2OvhFIo8ayioM=;
  b=TRQkEOl9F6j3sKbvLrEd1FICnhokilgfYfB8tadQ29ujB1SNTmV/098l
   X3rtccVrhJA6oiqwI7kzYPlsCLn0+pJsERpP7BGKVBe1wo6kw2LqBRly7
   eS9DsC1p7XUAZdByTwz6XeNq6/lakWtAvYXIIC0PivjIeXxxFAFE+6+PK
   RVWDDZCG1Ff/zhvAbSA1epKlxIc1kr7Trp4c0nUn5b3x8DBhcAWSOo1D7
   eEAVLrlyaDK9TItzDzL7gAPVjN4fw5T8jbCqi1sBHsDMh2Oj7bdwJtrGW
   79tpAXgCDsOjQ4Z0MBHW8aV0wDNEtbpQ4XYQxUO99ofm0W/RfNi+CYWA/
   Q==;
X-CSE-ConnectionGUID: tk7kK5w3ScyhIlHtw1l5cg==
X-CSE-MsgGUID: UweYwJu2R0CNnADbGpeJ/w==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="205950"
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="205950"
Received: from fmviesa009.fm.intel.com ([10.60.135.149])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 20 Dec 2026 09:31:23 -0800
X-CSE-ConnectionGUID: b/+kf8VuTtSOOm9vsgITjg==
X-CSE-MsgGUID: mndBiXS6Tqqa+p0MSUE7FQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,117,1794902400"; 
   d="scan'208";a="18753673"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa009.fm.intel.com with ESMTP; 20 Dec 2026 09:31:22 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfKki-0000000009T-29Zp;
	Sun, 20 Dec 2026 17:31:20 +0000
Date: Sun, 20 Dec 2026 18:31:14 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH v4 3/4] drm/intel-display: introduce new kernel module
 for Intel display
Message-ID: <20261220182031.fuBZqRmr-lkp@intel.com>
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
config: x86_64-randconfig-r2309-20261220 (https://download.01.org/0day-ci/archive/20261220/20261220182031.fuBZqRmr-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
sparse: v0.6.5-rc1-360-g56b9aef7
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261220/20261220182031.fuBZqRmr-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261220182031.fuBZqRmr-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dp_downstream_max_dotclock' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dp_mst_topology_mgr_set_mst' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dp_remove_payload_part2' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dp_channel_eq_ok' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dp_downstream_debug' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_hdmi_avi_infoframe_colorimetry' undefined!
ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dp_mst_connector_late_register' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_dp_remove_payload_part1' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_scdc_get_scrambling_status' undefined!
>> ERROR: modpost: drivers/gpu/drm/i915/display/intel-display.ko: symbol 'drm_scdc_read' undefined!
WARNING: modpost: suppressed 155 unresolved symbol warnings because there were too many)

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
