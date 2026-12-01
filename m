Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796167072;
	b=qkp67dImhhI8hh8260mDk5DtyTf+y7N2IL1AYRLTss7XAA9szqIEEpf5atmdgdt44Vat
	 WZ1go/w+CtDbaDjilsT/pS61rP4uucsyGZV6odzAqZQo0/rCPZZdagu3ZKUv1/4/ok3lX
	 hGAAmynFFPTLA+DvHWQeGUha9z9Su/7S+yo7r29oL2IXgID39a+Ahhz9y/ltx/bNSCTgU
	 Ah8Vv2Jf2OL1NNIxclbCpHAF02EBjofz8UGFAV7ygETSLbqKei1KRlrouFQiLF202hwHi
	 bdRCecyD/AEK6lTERiehyI+lnAeRs9edRcpqTj3VxrGVTSWWNU57vdZlW4UkPAGZHig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796167072;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=MyeJCAWU7kohWce1Alr0Eu2QQe7a6XMPJCQ1J6xT5U0=;
	b=SN3/KIYyOg7F32QplhpAyc2lThQcqzqkeSTx10eiPHvBlrte5TKDGhIGC82CUvkV/Mwq
	 BrInw9+HhBSLRNS0jHllM+M7XKil4U5J7Vmfjp8kJFA/u9Ce/3a6uBki9vkkvAlQyCDcv
	 xbh70dy4NM2vM0KXGMLSkD+IaZ+xW6yWX9lZxQv38iuynNVAhiM+sBdDwE1cjkbik59t+
	 /Y5uyeMzXTyiKVTTN0snqxqehdjL40NJ2tEqOxxvnf4RrAdYIBTVD+rheuRGYz6Qm3Ahe
	 XIXwwpspOnsvaYnn/T5hdGpIwic+qadrAbVKBJxVcfHeSoaDxrKPCYLhtgwt/1KU//Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EoKZTpXq;
	arc=none smtp.remote-ip=198.175.65.9
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4650B606A32C
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 23:17:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4650B606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EoKZTpXq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796167071; x=1827703071;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=MyeJCAWU7kohWce1Alr0Eu2QQe7a6XMPJCQ1J6xT5U0=;
  b=EoKZTpXqN5pFx2aouVsZe93Eg/WI/Ymw2WUY7PVPYYhgu2kSECy7iyHE
   ChTVZwxqY6FjsongfH73BsDfSVrbtFXpqnnoRxz2o01hhiqU3TcpmhRWE
   DWeXdl5a3K+pFxMWxp/ge0HjMOtd0aoC6JdWUJpG5vV9aMuDL6quqXpI1
   9eMphiWMxQ5w0jfFIWnzgtWXH529Oi/dw9Dajoqv0l+MD6synrKLOn+MP
   rxEtwjKiMMGdZcNLhLlLKMUnvqR3azUO0CLTfwa6ASPnI9lRQ7zeXtN9V
   zwk2AxASwoBq2/bwcalSkjDHOxhj0ppyNVSJadcAwnQuCaJfsVm/h9fNe
   w==;
X-CSE-ConnectionGUID: j/t5+AVMRISw5TSAmAgdIQ==
X-CSE-MsgGUID: eZIcPCbwTiaQ6LDd+bYNAQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4974024"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4974024"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by orvoesa101.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 15:17:51 -0800
X-CSE-ConnectionGUID: OW3lBtiyT5GwIWBGY2tdFQ==
X-CSE-MsgGUID: OEZl57GyQCqSJO9C87qmkw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="15107609"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa011.fm.intel.com with ESMTP; 01 Dec 2026 15:17:50 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYX6Z-00000001e2T-0egW;
	Tue, 01 Dec 2026 23:17:47 +0000
Date: Wed, 2 Dec 2026 07:17:34 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH] drm/xe/compat: remove leftover
 intel_uncore_arm_unclaimed_mmio_detection()
Message-ID: <20261202071105.b8znr0Bw-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

:::::: 
:::::: Manual check reason: "linux-review patch is more than 7 days old, verify it wasn't already superseded"
:::::: 

BCC: lkp@intel.com
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261124133804.1509493-1-jani.nikula@intel.com>
References: <20261124133804.1509493-1-jani.nikula@intel.com>
TO: Jani Nikula <jani.nikula@intel.com>
TO: intel-gfx@lists.freedesktop.org
TO: intel-xe@lists.freedesktop.org
CC: jani.nikula@intel.com

Hi Jani,

kernel test robot noticed the following build errors:

[auto build test ERROR on drm-xe/drm-xe-next]
[also build test ERROR on drm-i915/for-linux-next-fixes linus/master v7.4-rc5]
[cannot apply to drm-i915/for-linux-next drm-tip/drm-tip next-20261130]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Jani-Nikula/drm-xe-compat-remove-leftover-intel_uncore_arm_unclaimed_mmio_detection/20261124-153804
base:   https://gitlab.freedesktop.org/drm/xe/kernel.git drm-xe-next
patch link:    https://lore.kernel.org/r/20261124133804.1509493-1-jani.nikula%40intel.com
patch subject: [PATCH] drm/xe/compat: remove leftover intel_uncore_arm_unclaimed_mmio_detection()
:::::: branch date: 7 days ago
:::::: commit date: 7 days ago
config: sparc64-allmodconfig (https://download.01.org/0day-ci/archive/20261202/20261202071105.b8znr0Bw-lkp@intel.com/config)
compiler: clang version 20.1.8 (https://github.com/llvm/llvm-project 87f0227cb60147a26a1eeb4fb06e3b505e9c7261)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202071105.b8znr0Bw-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202071105.b8znr0Bw-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/gpu/drm/i915/display/intel_display.c:7798:3: error: call to undeclared function 'intel_uncore_arm_unclaimed_mmio_detection'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
    7798 |                 intel_uncore_arm_unclaimed_mmio_detection(uncore);
         |                 ^
   1 error generated.


vim +/intel_uncore_arm_unclaimed_mmio_detection +7798 drivers/gpu/drm/i915/display/intel_display.c

45c548642b563ec drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2024-09-30  7581  
855e0d684a3ef8c drivers/gpu/drm/i915/display/intel_display.c Maarten Lankhorst             2019-06-28  7582  static void intel_atomic_commit_tail(struct intel_atomic_state *state)
7f27126ea3db6ad drivers/gpu/drm/i915/intel_display.c         Jesse Barnes                  2014-11-05  7583  {
5dcfda5cfa42616 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2025-02-06  7584  	struct intel_display *display = to_intel_display(state);
fb48cb435500dce drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2025-12-22  7585  	struct intel_uncore *uncore = to_intel_uncore(display->drm);
855e0d684a3ef8c drivers/gpu/drm/i915/display/intel_display.c Maarten Lankhorst             2019-06-28  7586  	struct intel_crtc_state *new_crtc_state, *old_crtc_state;
855e0d684a3ef8c drivers/gpu/drm/i915/display/intel_display.c Maarten Lankhorst             2019-06-28  7587  	struct intel_crtc *crtc;
888a2a6312a14ea drivers/gpu/drm/i915/display/intel_display.c Imre Deak                     2022-04-15  7588  	struct intel_power_domain_mask put_domains[I915_MAX_PIPES] = {};
e1c727e6288d50f drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2025-11-25  7589  	struct ref_tracker *wakeref = NULL;
d75ea53314db7a8 drivers/gpu/drm/i915/display/intel_display.c Dibin Moolakadan Subrahmanian 2026-06-16  7590  	int power_async_delay;
7f27126ea3db6ad drivers/gpu/drm/i915/intel_display.c         Jesse Barnes                  2014-11-05  7591  
f49410baedcb46c drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2026-05-13  7592  	for_each_new_intel_crtc_in_state(state, crtc, new_crtc_state)
b0413571bc44219 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2024-09-30  7593  		intel_atomic_dsb_prepare(state, crtc);
b0413571bc44219 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2024-09-30  7594  
855e0d684a3ef8c drivers/gpu/drm/i915/display/intel_display.c Maarten Lankhorst             2019-06-28  7595  	intel_atomic_commit_fence_wait(state);
42b062b0d946355 drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2017-08-08  7596  
1572e2c5ef0a1a2 drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2026-07-28  7597  	intel_parent_transient_data_flush(display);
4071ada7ae313da drivers/gpu/drm/i915/display/intel_display.c Matthew Auld                  2024-04-30  7598  
b7e247b3c927493 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2024-09-30  7599  	intel_atomic_prepare_plane_clear_colors(state);
b7e247b3c927493 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2024-09-30  7600  
f49410baedcb46c drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2026-05-13  7601  	for_each_new_intel_crtc_in_state(state, crtc, new_crtc_state)
af23476af8a9ee8 drivers/gpu/drm/i915/display/intel_display.c Vinod Govindapillai           2025-02-28  7602  		intel_fbc_prepare_dirty_rect(state, crtc);
194ecad0b5fcd6f drivers/gpu/drm/i915/display/intel_display.c Vinod Govindapillai           2025-02-28  7603  
f49410baedcb46c drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2026-05-13  7604  	for_each_new_intel_crtc_in_state(state, crtc, new_crtc_state)
45c548642b563ec drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2024-09-30  7605  		intel_atomic_dsb_finish(state, crtc);
45c548642b563ec drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2024-09-30  7606  
855e0d684a3ef8c drivers/gpu/drm/i915/display/intel_display.c Maarten Lankhorst             2019-06-28  7607  	drm_atomic_helper_wait_for_dependencies(&state->base);
a5c2c0d164e96d2 drivers/gpu/drm/i915/display/intel_display.c Lyude Paul                    2022-08-17  7608  	drm_dp_mst_atomic_wait_for_dependencies(&state->base);
e0aee99015a79cf drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-12-19  7609  	intel_atomic_global_state_wait_for_dependencies(state);
ea0000f0d369a59 drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-06-13  7610  
41b4c7fe72b6105 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-20  7611  	/*
41b4c7fe72b6105 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-20  7612  	 * During full modesets we write a lot of registers, wait
41b4c7fe72b6105 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-20  7613  	 * for PLLs, etc. Doing that while DC states are enabled
41b4c7fe72b6105 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-20  7614  	 * is not a good idea.
41b4c7fe72b6105 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-20  7615  	 *
41b4c7fe72b6105 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-20  7616  	 * During fastsets and other updates we also need to
41b4c7fe72b6105 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-20  7617  	 * disable DC states due to the following scenario:
41b4c7fe72b6105 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-20  7618  	 * 1. DC5 exit and PSR exit happen
41b4c7fe72b6105 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-20  7619  	 * 2. Some or all _noarm() registers are written
41b4c7fe72b6105 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-20  7620  	 * 3. Due to some long delay PSR is re-entered
41b4c7fe72b6105 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-20  7621  	 * 4. DC5 entry -> DMC saves the already written new
41b4c7fe72b6105 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-20  7622  	 *    _noarm() registers and the old not yet written
41b4c7fe72b6105 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-20  7623  	 *    _arm() registers
41b4c7fe72b6105 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-20  7624  	 * 5. DC5 exit -> DMC restores a mixture of old and
41b4c7fe72b6105 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-20  7625  	 *    new register values and arms the update
41b4c7fe72b6105 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-20  7626  	 * 6. PSR exit -> hardware latches a mixture of old and
41b4c7fe72b6105 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-20  7627  	 *    new register values -> corrupted frame, or worse
41b4c7fe72b6105 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-20  7628  	 * 7. New _arm() registers are finally written
41b4c7fe72b6105 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-20  7629  	 * 8. Hardware finally latches a complete set of new
41b4c7fe72b6105 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-20  7630  	 *    register values, and subsequent frames will be OK again
01c2be8e1b97ee4 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-29  7631  	 *
01c2be8e1b97ee4 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-29  7632  	 * Also note that due to the pipe CSC hardware issues on
01c2be8e1b97ee4 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-29  7633  	 * SKL/GLK DC states must remain off until the pipe CSC
01c2be8e1b97ee4 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-29  7634  	 * state readout has happened. Otherwise we risk corrupting
01c2be8e1b97ee4 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-29  7635  	 * the CSC latched register values with the readout (see
01c2be8e1b97ee4 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-29  7636  	 * skl_read_csc() and skl_color_commit_noarm()).
41b4c7fe72b6105 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-03-20  7637  	 */
5dcfda5cfa42616 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2025-02-06  7638  	wakeref = intel_display_power_get(display, POWER_DOMAIN_DC_OFF);
565602d7501a3e8 drivers/gpu/drm/i915/intel_display.c         Maarten Lankhorst             2015-12-10  7639  
f49410baedcb46c drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2026-05-13  7640  	for_each_oldnew_intel_crtc_in_state(state, crtc, old_crtc_state, new_crtc_state) {
1e4da5df21cf63c drivers/gpu/drm/i915/display/intel_display.c Dave Airlie                   2020-12-21  7641  		if (intel_crtc_needs_modeset(new_crtc_state) ||
52a90349f2edb6b drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2022-10-21  7642  		    intel_crtc_needs_fastset(new_crtc_state))
2c7676b6b1f5771 drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2022-06-17  7643  			intel_modeset_get_crtc_power_domains(new_crtc_state, &put_domains[crtc->pipe]);
5a21b6650a239eb drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-05-24  7644  	}
7758a11340cc884 drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2012-07-08  7645  
66d9cec8a6c9f3e drivers/gpu/drm/i915/display/intel_display.c Manasi Navare                 2019-08-28  7646  	intel_commit_modeset_disables(state);
66d9cec8a6c9f3e drivers/gpu/drm/i915/display/intel_display.c Manasi Navare                 2019-08-28  7647  
e7e5048f4ad5e7a drivers/gpu/drm/i915/display/intel_display.c Imre Deak                     2024-02-20  7648  	intel_dp_tunnel_atomic_alloc_bw(state);
e7e5048f4ad5e7a drivers/gpu/drm/i915/display/intel_display.c Imre Deak                     2024-02-20  7649  
855e0d684a3ef8c drivers/gpu/drm/i915/display/intel_display.c Maarten Lankhorst             2019-06-28  7650  	/* FIXME: Eventually get rid of our crtc->config pointer */
f49410baedcb46c drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2026-05-13  7651  	for_each_new_intel_crtc_in_state(state, crtc, new_crtc_state)
855e0d684a3ef8c drivers/gpu/drm/i915/display/intel_display.c Maarten Lankhorst             2019-06-28  7652  		crtc->config = new_crtc_state;
ea9d758d6ddb9f4 drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2012-07-10  7653  
4c4cc7ac207f56e drivers/gpu/drm/i915/display/intel_display.c Mika Kahola                   2023-06-06  7654  	/*
4c4cc7ac207f56e drivers/gpu/drm/i915/display/intel_display.c Mika Kahola                   2023-06-06  7655  	 * In XE_LPD+ Pmdemand combines many parameters such as voltage index,
4c4cc7ac207f56e drivers/gpu/drm/i915/display/intel_display.c Mika Kahola                   2023-06-06  7656  	 * plls, cdclk frequency, QGV point selection parameter etc. Voltage
4c4cc7ac207f56e drivers/gpu/drm/i915/display/intel_display.c Mika Kahola                   2023-06-06  7657  	 * index, cdclk/ddiclk frequencies are supposed to be configured before
4c4cc7ac207f56e drivers/gpu/drm/i915/display/intel_display.c Mika Kahola                   2023-06-06  7658  	 * the cdclk config is set.
4c4cc7ac207f56e drivers/gpu/drm/i915/display/intel_display.c Mika Kahola                   2023-06-06  7659  	 */
4c4cc7ac207f56e drivers/gpu/drm/i915/display/intel_display.c Mika Kahola                   2023-06-06  7660  	intel_pmdemand_pre_plane_update(state);
4c4cc7ac207f56e drivers/gpu/drm/i915/display/intel_display.c Mika Kahola                   2023-06-06  7661  
ba91b9eecb4779d drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2025-09-23  7662  	if (state->modeset)
6069b21f58dc96e drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2025-03-04  7663  		drm_atomic_helper_update_legacy_modeset_state(display->drm, &state->base);
33c8df89351709e drivers/gpu/drm/i915/intel_display.c         Maarten Lankhorst             2016-02-10  7664  
5604e9ceaed5995 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2020-01-20  7665  	intel_set_cdclk_pre_plane_update(state);
f6d1973db2d2162 drivers/gpu/drm/i915/intel_display.c         Maarten Lankhorst             2016-03-23  7666  
ba91b9eecb4779d drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2025-09-23  7667  	if (state->modeset)
4627bef6265d8bf drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-10-04  7668  		intel_modeset_verify_disabled(state);
47fab7370b45c67 drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2012-10-26  7669  
ecab0f3d055d333 drivers/gpu/drm/i915/display/intel_display.c Stanislav Lisovskiy           2020-04-30  7670  	intel_sagv_pre_plane_update(state);
ecab0f3d055d333 drivers/gpu/drm/i915/display/intel_display.c Stanislav Lisovskiy           2020-04-30  7671  
896e5bb022bce64 drivers/gpu/drm/i915/intel_display.c         Lyude                         2016-08-24  7672  	/* Complete the events for pipes that have now been disabled */
f49410baedcb46c drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2026-05-13  7673  	for_each_new_intel_crtc_in_state(state, crtc, new_crtc_state) {
1e4da5df21cf63c drivers/gpu/drm/i915/display/intel_display.c Dave Airlie                   2020-12-21  7674  		bool modeset = intel_crtc_needs_modeset(new_crtc_state);
a539205a1628e76 drivers/gpu/drm/i915/intel_display.c         Maarten Lankhorst             2015-06-15  7675  
1f7528c4dbea46b drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-06-13  7676  		/* Complete events for now disable pipes here. */
2225f3c6f1d793c drivers/gpu/drm/i915/display/intel_display.c Maarten Lankhorst             2019-10-31  7677  		if (modeset && !new_crtc_state->hw.active && new_crtc_state->uapi.event) {
6069b21f58dc96e drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2025-03-04  7678  			spin_lock_irq(&display->drm->event_lock);
2225f3c6f1d793c drivers/gpu/drm/i915/display/intel_display.c Maarten Lankhorst             2019-10-31  7679  			drm_crtc_send_vblank_event(&crtc->base,
2225f3c6f1d793c drivers/gpu/drm/i915/display/intel_display.c Maarten Lankhorst             2019-10-31  7680  						   new_crtc_state->uapi.event);
6069b21f58dc96e drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2025-03-04  7681  			spin_unlock_irq(&display->drm->event_lock);
1f7528c4dbea46b drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-06-13  7682  
2225f3c6f1d793c drivers/gpu/drm/i915/display/intel_display.c Maarten Lankhorst             2019-10-31  7683  			new_crtc_state->uapi.event = NULL;
1f7528c4dbea46b drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-06-13  7684  		}
a6747b7304a9d66 drivers/gpu/drm/i915/intel_display.c         Maarten Lankhorst             2016-05-17  7685  	}
5a21b6650a239eb drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-05-24  7686  
24a7bfe0c2d7aec drivers/gpu/drm/i915/display/intel_display.c Imre Deak                     2019-06-28  7687  	intel_encoders_update_prepare(state);
24a7bfe0c2d7aec drivers/gpu/drm/i915/display/intel_display.c Imre Deak                     2019-06-28  7688  
c7c0e7ebe4d9963 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2020-02-25  7689  	intel_dbuf_pre_plane_update(state);
b06cf5953339db0 drivers/gpu/drm/i915/display/intel_display.c Stanislav Lisovskiy           2020-02-03  7690  
f49410baedcb46c drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2026-05-13  7691  	for_each_new_intel_crtc_in_state(state, crtc, new_crtc_state) {
2e08437160d1e8f drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2022-02-14  7692  		if (new_crtc_state->do_async_flip)
8693ee2e378da24 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2021-01-11  7693  			intel_crtc_enable_flip_done(state, crtc);
1288f9b0990857c drivers/gpu/drm/i915/display/intel_display.c Karthik B S                   2020-09-21  7694  	}
1288f9b0990857c drivers/gpu/drm/i915/display/intel_display.c Karthik B S                   2020-09-21  7695  
896e5bb022bce64 drivers/gpu/drm/i915/intel_display.c         Lyude                         2016-08-24  7696  	/* Now enable the clocks, plane, pipe, and connectors that we set up. */
68644d8fc854bf0 drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2026-04-30  7697  	display->modeset.funcs->commit_modeset_enables(state);
896e5bb022bce64 drivers/gpu/drm/i915/intel_display.c         Lyude                         2016-08-24  7698  
d75ea53314db7a8 drivers/gpu/drm/i915/display/intel_display.c Dibin Moolakadan Subrahmanian 2026-06-16  7699  	intel_display_power_dc3co_compute(state);
d75ea53314db7a8 drivers/gpu/drm/i915/display/intel_display.c Dibin Moolakadan Subrahmanian 2026-06-16  7700  
9367e41483125c3 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2025-06-24  7701  	/* FIXME probably need to sequence this properly */
555a09d54e371ad drivers/gpu/drm/i915/display/intel_display.c Suraj Kandpal                 2024-12-03  7702  	intel_program_dpkgc_latency(state);
555a09d54e371ad drivers/gpu/drm/i915/display/intel_display.c Suraj Kandpal                 2024-12-03  7703  
f7336de9924407d drivers/gpu/drm/i915/display/intel_display.c Dibin Moolakadan Subrahmanian 2026-06-16  7704  	if (intel_display_power_dc3co_allowed(display))
c588a324183b08d drivers/gpu/drm/i915/display/intel_display.c Animesh Manna                 2026-06-16  7705  		intel_cmtg_program(state);
c588a324183b08d drivers/gpu/drm/i915/display/intel_display.c Animesh Manna                 2026-06-16  7706  
2bbc6fcaf8c58a7 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2021-10-21  7707  	intel_wait_for_vblank_workers(state);
2bbc6fcaf8c58a7 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2021-10-21  7708  
94f050246b424ae drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-06-14  7709  	/* FIXME: We should call drm_atomic_helper_commit_hw_done() here
94f050246b424ae drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-06-14  7710  	 * already, but still need the state for the delayed optimization. To
94f050246b424ae drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-06-14  7711  	 * fix this:
94f050246b424ae drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-06-14  7712  	 * - wrap the optimization/post_plane_update stuff into a per-crtc work.
94f050246b424ae drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-06-14  7713  	 * - schedule that vblank worker _before_ calling hw_done
94f050246b424ae drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-06-14  7714  	 * - at the start of commit_tail, cancel it _synchrously
94f050246b424ae drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-06-14  7715  	 * - switch over to the vblank wait helper in the core after that since
94f050246b424ae drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-06-14  7716  	 *   we don't need out special handling any more.
94f050246b424ae drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-06-14  7717  	 */
6069b21f58dc96e drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2025-03-04  7718  	drm_atomic_helper_wait_for_flip_done(display->drm, &state->base);
5a21b6650a239eb drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-05-24  7719  
f49410baedcb46c drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2026-05-13  7720  	for_each_new_intel_crtc_in_state(state, crtc, new_crtc_state) {
2e08437160d1e8f drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2022-02-14  7721  		if (new_crtc_state->do_async_flip)
8693ee2e378da24 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2021-01-11  7722  			intel_crtc_disable_flip_done(state, crtc);
5ae0da3fc78d3fd drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-06-06  7723  
45c548642b563ec drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2024-09-30  7724  		intel_atomic_dsb_wait_commit(new_crtc_state);
c3571a239e108fe drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2025-02-10  7725  
c3571a239e108fe drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2025-02-10  7726  		if (!state->base.legacy_cursor_update && !new_crtc_state->use_dsb)
c3571a239e108fe drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2025-02-10  7727  			intel_vrr_check_push_sent(NULL, new_crtc_state);
ec3a347beaa21b4 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2025-06-24  7728  
ec3a347beaa21b4 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2025-06-24  7729  		if (new_crtc_state->use_flipq)
ec3a347beaa21b4 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2025-06-24  7730  			intel_flipq_disable(new_crtc_state);
051a6d8d3ca09da drivers/gpu/drm/i915/intel_display.c         Ville Syrjälä                 2019-02-05  7731  	}
051a6d8d3ca09da drivers/gpu/drm/i915/intel_display.c         Ville Syrjälä                 2019-02-05  7732  
5a21b6650a239eb drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-05-24  7733  	/*
5a21b6650a239eb drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-05-24  7734  	 * Now that the vblank has passed, we can go ahead and program the
5a21b6650a239eb drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-05-24  7735  	 * optimal watermarks on platforms that need two-step watermark
5a21b6650a239eb drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-05-24  7736  	 * programming.
5a21b6650a239eb drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-05-24  7737  	 *
5a21b6650a239eb drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-05-24  7738  	 * TODO: Move this (and other cleanup) to an async worker eventually.
5a21b6650a239eb drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-05-24  7739  	 */
f49410baedcb46c drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2026-05-13  7740  	for_each_oldnew_intel_crtc_in_state(state, crtc, old_crtc_state, new_crtc_state) {
7181f5c5861013f drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2019-11-27  7741  		/*
7181f5c5861013f drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2019-11-27  7742  		 * Gen2 reports pipe underruns whenever all planes are disabled.
7181f5c5861013f drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2019-11-27  7743  		 * So re-enable underrun reporting after some planes get enabled.
7181f5c5861013f drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2019-11-27  7744  		 *
7181f5c5861013f drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2019-11-27  7745  		 * We do this before .optimize_watermarks() so that we have a
7181f5c5861013f drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2019-11-27  7746  		 * chance of catching underruns with the intermediate watermarks
7181f5c5861013f drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2019-11-27  7747  		 * vs. the new plane configuration.
7181f5c5861013f drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2019-11-27  7748  		 */
6069b21f58dc96e drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2025-03-04  7749  		if (DISPLAY_VER(display) == 2 && planes_enabling(old_crtc_state, new_crtc_state))
53ba0e1d6618366 drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2025-02-12  7750  			intel_set_cpu_fifo_underrun_reporting(display, crtc->pipe, true);
7181f5c5861013f drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2019-11-27  7751  
02a1a6351e43963 drivers/gpu/drm/i915/display/intel_display.c Dave Airlie                   2021-09-29  7752  		intel_optimize_watermarks(state, crtc);
177246a84d13388 drivers/gpu/drm/i915/intel_display.c         Matt Roper                    2016-03-04  7753  	}
177246a84d13388 drivers/gpu/drm/i915/intel_display.c         Matt Roper                    2016-03-04  7754  
c7c0e7ebe4d9963 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2020-02-25  7755  	intel_dbuf_post_plane_update(state);
b06cf5953339db0 drivers/gpu/drm/i915/display/intel_display.c Stanislav Lisovskiy           2020-02-03  7756  
f49410baedcb46c drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2026-05-13  7757  	for_each_oldnew_intel_crtc_in_state(state, crtc, old_crtc_state, new_crtc_state) {
bee43ca4c1cc1ae drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2019-11-27  7758  		intel_post_plane_update(state, crtc);
5a21b6650a239eb drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-05-24  7759  
2c7676b6b1f5771 drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2022-06-17  7760  		intel_modeset_put_crtc_power_domains(crtc, &put_domains[crtc->pipe]);
5a21b6650a239eb drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-05-24  7761  
4627bef6265d8bf drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-10-04  7762  		intel_modeset_verify_crtc(state, crtc);
afeda4f3b1c88f9 drivers/gpu/drm/i915/display/intel_display.c Animesh Manna                 2020-05-20  7763  
92699ba9561a032 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2024-09-16  7764  		intel_post_plane_update_after_readout(state, crtc);
4c35e5d1190058b drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2022-10-20  7765  
afeda4f3b1c88f9 drivers/gpu/drm/i915/display/intel_display.c Animesh Manna                 2020-05-20  7766  		/*
afeda4f3b1c88f9 drivers/gpu/drm/i915/display/intel_display.c Animesh Manna                 2020-05-20  7767  		 * DSB cleanup is done in cleanup_work aligning with framebuffer
afeda4f3b1c88f9 drivers/gpu/drm/i915/display/intel_display.c Animesh Manna                 2020-05-20  7768  		 * cleanup. So copy and reset the dsb structure to sync with
afeda4f3b1c88f9 drivers/gpu/drm/i915/display/intel_display.c Animesh Manna                 2020-05-20  7769  		 * commit_done and later do dsb cleanup in cleanup_work.
efb2b57edf20c32 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2022-11-23  7770  		 *
efb2b57edf20c32 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2022-11-23  7771  		 * FIXME get rid of this funny new->old swapping
afeda4f3b1c88f9 drivers/gpu/drm/i915/display/intel_display.c Animesh Manna                 2020-05-20  7772  		 */
9dae0b6e9c8c059 drivers/gpu/drm/i915/display/intel_display.c Chaitanya Kumar Borah         2025-05-23  7773  		old_crtc_state->dsb_color = fetch_and_zero(&new_crtc_state->dsb_color);
45c548642b563ec drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2024-09-30  7774  		old_crtc_state->dsb_commit = fetch_and_zero(&new_crtc_state->dsb_commit);
a6747b7304a9d66 drivers/gpu/drm/i915/intel_display.c         Maarten Lankhorst             2016-05-17  7775  	}
2bfb4627580ae91 drivers/gpu/drm/i915/intel_display.c         Ander Conselvan de Oliveira   2015-04-21  7776  
7181f5c5861013f drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2019-11-27  7777  	/* Underruns don't always raise interrupts, so check manually */
f414bb4f717ad5a drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2025-02-12  7778  	intel_check_cpu_fifo_underruns(display);
f414bb4f717ad5a drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2025-02-12  7779  	intel_check_pch_fifo_underruns(display);
7181f5c5861013f drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2019-11-27  7780  
ecab0f3d055d333 drivers/gpu/drm/i915/display/intel_display.c Stanislav Lisovskiy           2020-04-30  7781  	if (state->modeset)
855e0d684a3ef8c drivers/gpu/drm/i915/display/intel_display.c Maarten Lankhorst             2019-06-28  7782  		intel_verify_planes(state);
cff109f06dfebc3 drivers/gpu/drm/i915/intel_display.c         Ville Syrjälä                 2017-11-17  7783  
680e1af713d9294 drivers/gpu/drm/i915/display/intel_display.c Stanislav Lisovskiy           2020-04-15  7784  	intel_sagv_post_plane_update(state);
fb64f5568c0e0b5 drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2025-02-18  7785  	intel_set_cdclk_post_plane_update(state);
4c4cc7ac207f56e drivers/gpu/drm/i915/display/intel_display.c Mika Kahola                   2023-06-06  7786  	intel_pmdemand_post_plane_update(state);
656d1b89e5ffb83 drivers/gpu/drm/i915/intel_display.c         Lyude                         2016-08-17  7787  
855e0d684a3ef8c drivers/gpu/drm/i915/display/intel_display.c Maarten Lankhorst             2019-06-28  7788  	drm_atomic_helper_commit_hw_done(&state->base);
e0aee99015a79cf drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2023-12-19  7789  	intel_atomic_global_state_commit_done(state);
94f050246b424ae drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-06-14  7790  
855e0d684a3ef8c drivers/gpu/drm/i915/display/intel_display.c Maarten Lankhorst             2019-06-28  7791  	if (state->modeset) {
d5553c0990c8b9c drivers/gpu/drm/i915/intel_display.c         Chris Wilson                  2017-05-04  7792  		/* As one of the primary mmio accessors, KMS has a high
d5553c0990c8b9c drivers/gpu/drm/i915/intel_display.c         Chris Wilson                  2017-05-04  7793  		 * likelihood of triggering bugs in unclaimed access. After we
d5553c0990c8b9c drivers/gpu/drm/i915/intel_display.c         Chris Wilson                  2017-05-04  7794  		 * finish modesetting, see if an error has been flagged, and if
d5553c0990c8b9c drivers/gpu/drm/i915/intel_display.c         Chris Wilson                  2017-05-04  7795  		 * so enable debugging for the next modeset - and hope we catch
d5553c0990c8b9c drivers/gpu/drm/i915/intel_display.c         Chris Wilson                  2017-05-04  7796  		 * the culprit.
d5553c0990c8b9c drivers/gpu/drm/i915/intel_display.c         Chris Wilson                  2017-05-04  7797  		 */
fb48cb435500dce drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2025-12-22 @7798  		intel_uncore_arm_unclaimed_mmio_detection(uncore);
d5553c0990c8b9c drivers/gpu/drm/i915/intel_display.c         Chris Wilson                  2017-05-04  7799  	}
d75ea53314db7a8 drivers/gpu/drm/i915/display/intel_display.c Dibin Moolakadan Subrahmanian 2026-06-16  7800  
d75ea53314db7a8 drivers/gpu/drm/i915/display/intel_display.c Dibin Moolakadan Subrahmanian 2026-06-16  7801  	power_async_delay = intel_display_power_select_target_dc_state(state);
d75ea53314db7a8 drivers/gpu/drm/i915/display/intel_display.c Dibin Moolakadan Subrahmanian 2026-06-16  7802  
d75ea53314db7a8 drivers/gpu/drm/i915/display/intel_display.c Dibin Moolakadan Subrahmanian 2026-06-16  7803  	intel_display_power_put_async_delay(display,
d75ea53314db7a8 drivers/gpu/drm/i915/display/intel_display.c Dibin Moolakadan Subrahmanian 2026-06-16  7804  					    POWER_DOMAIN_DC_OFF, wakeref, power_async_delay);
d75ea53314db7a8 drivers/gpu/drm/i915/display/intel_display.c Dibin Moolakadan Subrahmanian 2026-06-16  7805  
31630f39e7a5f61 drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2025-03-20  7806  	intel_display_rpm_put(display, state->wakeref);
5a21b6650a239eb drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-05-24  7807  
8d52e447807b350 drivers/gpu/drm/i915/intel_display.c         Chris Wilson                  2018-06-23  7808  	/*
8d52e447807b350 drivers/gpu/drm/i915/intel_display.c         Chris Wilson                  2018-06-23  7809  	 * Defer the cleanup of the old state to a separate worker to not
8d52e447807b350 drivers/gpu/drm/i915/intel_display.c         Chris Wilson                  2018-06-23  7810  	 * impede the current task (userspace for blocking modesets) that
8d52e447807b350 drivers/gpu/drm/i915/intel_display.c         Chris Wilson                  2018-06-23  7811  	 * are executed inline. For out-of-line asynchronous modesets/flips,
8d52e447807b350 drivers/gpu/drm/i915/intel_display.c         Chris Wilson                  2018-06-23  7812  	 * deferring to a new worker seems overkill, but we would place a
8d52e447807b350 drivers/gpu/drm/i915/intel_display.c         Chris Wilson                  2018-06-23  7813  	 * schedule point (cond_resched()) here anyway to keep latencies
8d52e447807b350 drivers/gpu/drm/i915/intel_display.c         Chris Wilson                  2018-06-23  7814  	 * down.
8d52e447807b350 drivers/gpu/drm/i915/intel_display.c         Chris Wilson                  2018-06-23  7815  	 */
0768530b7c5bedd drivers/gpu/drm/i915/display/intel_display.c Ville Syrjälä                 2024-11-27  7816  	INIT_WORK(&state->cleanup_work, intel_atomic_cleanup_work);
6069b21f58dc96e drivers/gpu/drm/i915/display/intel_display.c Jani Nikula                   2025-03-04  7817  	queue_work(display->wq.cleanup, &state->cleanup_work);
94f050246b424ae drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-06-14  7818  }
94f050246b424ae drivers/gpu/drm/i915/intel_display.c         Simona Vetter                 2016-06-14  7819  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
