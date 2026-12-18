Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797600724;
	b=It7FovmJopy/dOex2r0prqHkU9epWDssbOIZU6tL/RzV8Cubyz6kIl423rq9MDaV+oZX
	 0jLbZefpUyZymWSQ0b7gC293U1Y1wkFkbfHYzjPTz62j+VWBDmKVMtE9Hr4sjQJVdfLUu
	 P5/ec5AGF8R9qwC92lrSCzRbjJtWfkhm1ULe//Zr2MTusfvp34XtrikaL/hjRb6Cs2ThF
	 /N8RkC69bxhn14DxZh0UXXi2Zlu/aMTGTJQgZKsxJTf6BieFV66wiJOhEXJfq8wBhzuED
	 DXdRq6vMw4dZUyb7veo9MSIMIb+h2Ihepd2vgG9w00BQod0oCy+CUiunuAw20jVTs3w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797600724;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type;
	bh=4hRHSthdUrfzTQ1sve5UmwzeYMS60xzwKpg+aeQ3P6E=;
	b=SY514G5XdI92UChN8E41T9Nx+Gwb9AxPtLPHlN+bgVzTTuHuYTUtzC0JHaQQul4P5vjx
	 FLb6Gd6T3gm+5WGgvAtIsZk4lnlAyFrCtfZVCCfmmL57TCHWxqlIKU/o9aPFfKxfWaHMn
	 EpdOxf6Ruv5W6kQEV4cfdn0ZPAFyX8BqZFMv4vRhbzCN+ONEIcSEn5LdTRxfHhyTo63ny
	 whOBdT5H+papfGKxHIsMqEa5I8tpabcQgFGSUVOvFDJLxQLoKMn27pROCVkjRJyJBrOHr
	 Mt4YgMltpzphAmmWCD9gq4YpirWSmRryXJAjCQjFuBuVUMoE9hzmfWoco3B4cbZyRTA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hfavom6P;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DD11606A331
	for <oe-kbuild@lists.linux.dev>; Fri, 18 Dec 2026 13:32:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DD11606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Hfavom6P
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797600723; x=1829136723;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=4hRHSthdUrfzTQ1sve5UmwzeYMS60xzwKpg+aeQ3P6E=;
  b=Hfavom6PlgyOWTvs0WEsWp/Ak6QG8yIzJNtZkvSjYM05DkzvbmDngasY
   qeVXzdqhksAdaZwpyKjX2tL/A5F7BiNDFSrRNDoc6ceDbyLJbfUjQHoMb
   VnZNslyPG4BmNxN/YCJkFG7VI9TKNKwQ0o++ski/vEgTRCKIdPKlp8hKM
   vWqnOLeSQuZ33YTYzvBByxx+LZb2XwqTheiNGrb9AsO1qzHTHx4IuMZlq
   quHOQrWoeNujWPRAxphDBoJOXB9ONil/VVeusK+67C8nRoXne9WlaGg6X
   f/e1zUtxeDUYTbFrYQso+/yIMDCIwp5SGFHVlbxoZWQ6ZQW7SG7FR43xX
   w==;
X-CSE-ConnectionGUID: rUQn19hjRuiI28Klti8x3w==
X-CSE-MsgGUID: qVcb9ulKSam9VZeamYnaNA==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6717402"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6717402"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 05:32:02 -0800
X-CSE-ConnectionGUID: id04pP16ReutN6vTjiu/Wg==
X-CSE-MsgGUID: JlZT/kOMQ9+IXCV7wMR8Gg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18288992"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 18 Dec 2026 05:32:00 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeY3y-000000004cL-0slQ;
	Fri, 18 Dec 2026 13:31:58 +0000
Date: Fri, 18 Dec 2026 14:31:24 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: 
 =?us-ascii?Q?drivers/gpu/drm/amd/display/dc/dml2=5Fwrapper/dml21=5Fwrapp?=
 =?us-ascii?Q?er/dml21=5Ftranslation=5Fhelper.c:141:54-55:?= WARNING
 opportunity for max()
Message-ID: <20261218142234.bQeuAdkU-lkp@intel.com>
User-Agent: s-nail v14.9.25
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

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Austin Zheng <Austin.Zheng@amd.com>
CC: Alex Deucher <alexander.deucher@amd.com>
CC: Dillon Varone <dillon.varone@amd.com>
CC: Alex Hung <alex.hung@amd.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   93204efc930bd7e1d6c4ac323e77b7d1bd856023
commit: 2fb66192d3895d0dabb2f9b5b633e1aee5fa4a44 drm/amd/display: Move DML Wrapper into its own Component
date:   4 months ago
:::::: branch date: 9 hours ago
:::::: commit date: 4 months ago
config: x86_64-randconfig-2101-20261216 (https://download.01.org/0day-ci/archive/20261218/20261218142234.bQeuAdkU-lkp@intel.com/config)
compiler: clang version 23.1.7 (https://github.com/llvm/llvm-project 6532c21545b74e8dbc62183785d397da73e2442e)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: 2fb66192d389 ("drm/amd/display: Move DML Wrapper into its own Component")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261218142234.bQeuAdkU-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/gpu/drm/amd/display/dc/dml2_wrapper/dml21_wrapper/dml21_translation_helper.c:141:54-55: WARNING opportunity for max()
>> drivers/gpu/drm/amd/display/dc/dml2_wrapper/dml21_wrapper/dml21_translation_helper.c:311:64-66: WARNING opportunity for min()
--
>> drivers/gpu/drm/amd/display/dc/dml2_wrapper/dml2_mall_phantom.c:503:49-50: WARNING opportunity for max()
   drivers/gpu/drm/amd/display/dc/dml2_wrapper/dml2_mall_phantom.c:608:42-43: WARNING opportunity for max()
--
>> drivers/gpu/drm/amd/display/dc/dml2_wrapper/dml2_wrapper_fpu.c:389:56-57: WARNING opportunity for max()

vim +141 drivers/gpu/drm/amd/display/dc/dml2_wrapper/dml21_wrapper/dml21_translation_helper.c

413e05b9cea2fe drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-08-17  126  
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  127  static void populate_dml21_timing_config_from_stream_state(struct dml2_timing_cfg *timing,
a00e85713c372f drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Rodrigo Siqueira   2024-04-29  128  		struct dc_stream_state *stream,
7f33fb4f4f1594 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  129  		struct pipe_ctx *otg_master_pipe,
a00e85713c372f drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Rodrigo Siqueira   2024-04-29  130  		struct dml2_context *dml_ctx)
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  131  {
a7a2cbc6b08654 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-04-09  132  	const unsigned int min_v_front_porch = (stream->timing.flags.INTERLACE != 0) ? 2 : 1;
a7a2cbc6b08654 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-04-09  133  
3722df98c2e724 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Gaghik Khachatrian 2026-03-16  134  	unsigned int hblank_start, vblank_start;
3722df98c2e724 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Gaghik Khachatrian 2026-03-16  135  	uint64_t min_hardware_refresh_in_uhz;
edae98a2bdf25d drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Relja Vojvodic     2025-09-04  136  	uint32_t pix_clk_100hz;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  137  
7f33fb4f4f1594 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  138  	timing->h_active = stream->timing.h_addressable + stream->timing.h_border_left + stream->timing.h_border_right + otg_master_pipe->dsc_padding_params.dsc_hactive_padding;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  139  	timing->v_active = stream->timing.v_addressable + stream->timing.v_border_bottom + stream->timing.v_border_top;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  140  	timing->h_front_porch = stream->timing.h_front_porch;
a7a2cbc6b08654 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-04-09 @141  	timing->v_front_porch = stream->timing.v_front_porch > min_v_front_porch ?
a7a2cbc6b08654 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-04-09  142  			stream->timing.v_front_porch : min_v_front_porch;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  143  	timing->pixel_clock_khz = stream->timing.pix_clk_100hz / 10;
7f33fb4f4f1594 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  144  	if (otg_master_pipe->dsc_padding_params.dsc_hactive_padding != 0)
7f33fb4f4f1594 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  145  		timing->pixel_clock_khz = otg_master_pipe->dsc_padding_params.dsc_pix_clk_100hz / 10;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  146  	if (stream->timing.timing_3d_format == TIMING_3D_FORMAT_HW_FRAME_PACKING)
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  147  		timing->pixel_clock_khz *= 2;
7f33fb4f4f1594 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  148  	timing->h_total = stream->timing.h_total + otg_master_pipe->dsc_padding_params.dsc_htotal_padding;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  149  	timing->v_total = stream->timing.v_total;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  150  	timing->h_sync_width = stream->timing.h_sync_width;
3722df98c2e724 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Gaghik Khachatrian 2026-03-16  151  	timing->interlaced = (stream->timing.flags.INTERLACE != 0);
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  152  
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  153  	hblank_start = stream->timing.h_total - stream->timing.h_front_porch;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  154  
7f33fb4f4f1594 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  155  	timing->h_blank_end = hblank_start - stream->timing.h_addressable - otg_master_pipe->dsc_padding_params.dsc_hactive_padding
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  156  		- stream->timing.h_border_left - stream->timing.h_border_right;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  157  
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  158  	if (hblank_start < stream->timing.h_addressable)
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  159  		timing->h_blank_end = 0;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  160  
a7a2cbc6b08654 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-04-09  161  	vblank_start = timing->v_total - timing->v_front_porch;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  162  
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  163  	timing->v_blank_end = vblank_start - stream->timing.v_addressable
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  164  		- stream->timing.v_border_top - stream->timing.v_border_bottom;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  165  
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  166  	timing->drr_config.enabled = stream->ignore_msa_timing_param;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  167  	timing->drr_config.drr_active_variable = stream->vrr_active_variable;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  168  	timing->drr_config.drr_active_fixed = stream->vrr_active_fixed;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  169  	timing->drr_config.disallowed = !stream->allow_freesync;
a00e85713c372f drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Rodrigo Siqueira   2024-04-29  170  
a29997b7ac1f5c drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Dillon Varone      2024-11-13  171  	/* limit min refresh rate to DC cap */
a29997b7ac1f5c drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Dillon Varone      2024-11-13  172  	min_hardware_refresh_in_uhz = stream->timing.min_refresh_in_uhz;
a29997b7ac1f5c drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Dillon Varone      2024-11-13  173  	if (stream->ctx->dc->caps.max_v_total != 0) {
7f33fb4f4f1594 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  174  		if (otg_master_pipe->dsc_padding_params.dsc_hactive_padding != 0) {
7f33fb4f4f1594 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  175  			pix_clk_100hz = otg_master_pipe->dsc_padding_params.dsc_pix_clk_100hz;
edae98a2bdf25d drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Relja Vojvodic     2025-09-04  176  		} else {
edae98a2bdf25d drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Relja Vojvodic     2025-09-04  177  			pix_clk_100hz = stream->timing.pix_clk_100hz;
edae98a2bdf25d drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Relja Vojvodic     2025-09-04  178  		}
edae98a2bdf25d drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Relja Vojvodic     2025-09-04  179  		min_hardware_refresh_in_uhz = div64_u64((pix_clk_100hz * 100000000ULL),
edae98a2bdf25d drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Relja Vojvodic     2025-09-04  180  				(timing->h_total * (long long)calc_max_hardware_v_total(stream)));
a29997b7ac1f5c drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Dillon Varone      2024-11-13  181  	}
a29997b7ac1f5c drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Dillon Varone      2024-11-13  182  
3722df98c2e724 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Gaghik Khachatrian 2026-03-16  183  	{
3722df98c2e724 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Gaghik Khachatrian 2026-03-16  184  		uint64_t min_refresh = max((uint64_t)stream->timing.min_refresh_in_uhz, min_hardware_refresh_in_uhz);
2fb66192d3895d drivers/gpu/drm/amd/display/dc/dml2_wrapper/dml21_wrapper/dml21_translation_helper.c Austin Zheng       2026-08-06  185  
3722df98c2e724 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Gaghik Khachatrian 2026-03-16  186  		ASSERT(min_refresh <= ULONG_MAX);
3722df98c2e724 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Gaghik Khachatrian 2026-03-16  187  		timing->drr_config.min_refresh_uhz = (unsigned long)min_refresh;
3722df98c2e724 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Gaghik Khachatrian 2026-03-16  188  	}
a29997b7ac1f5c drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Dillon Varone      2024-11-13  189  
a00e85713c372f drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Rodrigo Siqueira   2024-04-29  190  	if (dml_ctx->config.callbacks.get_max_flickerless_instant_vtotal_increase &&
a00e85713c372f drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Rodrigo Siqueira   2024-04-29  191  			stream->ctx->dc->config.enable_fpo_flicker_detection == 1)
a00e85713c372f drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Rodrigo Siqueira   2024-04-29  192  		timing->drr_config.max_instant_vtotal_delta = dml_ctx->config.callbacks.get_max_flickerless_instant_vtotal_increase(stream, false);
a00e85713c372f drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Rodrigo Siqueira   2024-04-29  193  	else
a00e85713c372f drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Rodrigo Siqueira   2024-04-29  194  		timing->drr_config.max_instant_vtotal_delta = 0;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  195  
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  196  	if (stream->timing.flags.DSC) {
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  197  		timing->dsc.enable = dml2_dsc_enable;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  198  		timing->dsc.overrides.num_slices = stream->timing.dsc_cfg.num_slices_h;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  199  		timing->dsc.dsc_compressed_bpp_x16 = stream->timing.dsc_cfg.bits_per_pixel;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  200  	} else
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  201  		timing->dsc.enable = dml2_dsc_disable;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  202  
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  203  	switch (stream->timing.display_color_depth) {
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  204  	case COLOR_DEPTH_666:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  205  		timing->bpc = 6;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  206  		break;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  207  	case COLOR_DEPTH_888:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  208  		timing->bpc = 8;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  209  		break;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  210  	case COLOR_DEPTH_101010:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  211  		timing->bpc = 10;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  212  		break;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  213  	case COLOR_DEPTH_121212:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  214  		timing->bpc = 12;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  215  		break;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  216  	case COLOR_DEPTH_141414:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  217  		timing->bpc = 14;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  218  		break;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  219  	case COLOR_DEPTH_161616:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  220  		timing->bpc = 16;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  221  		break;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  222  	case COLOR_DEPTH_999:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  223  		timing->bpc = 9;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  224  		break;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  225  	case COLOR_DEPTH_111111:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  226  		timing->bpc = 11;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  227  		break;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  228  	default:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  229  		timing->bpc = 8;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  230  		break;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  231  	}
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  232  
413e05b9cea2fe drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-08-17  233  	timing->vblank_nom = calc_vblank_nom_lines(stream, dml_ctx->v21.dml_init.ip_caps.vblank_nom_default_us);
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  234  }
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  235  
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  236  static void populate_dml21_output_config_from_stream_state(struct dml2_link_output_cfg *output,
7f33fb4f4f1594 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  237  		struct dc_stream_state *stream, const struct pipe_ctx *otg_master_pipe)
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  238  {
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  239  	output->output_dp_lane_count = 4;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  240  
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  241  	switch (stream->signal) {
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  242  	case SIGNAL_TYPE_DISPLAY_PORT_MST:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  243  	case SIGNAL_TYPE_DISPLAY_PORT:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  244  		output->output_encoder = dml2_dp;
7f33fb4f4f1594 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  245  		if (check_dp2p0_output_encoder(otg_master_pipe))
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  246  			output->output_encoder = dml2_dp2p0;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  247  		break;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  248  	case SIGNAL_TYPE_EDP:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  249  		output->output_encoder = dml2_edp;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  250  		break;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  251  	case SIGNAL_TYPE_HDMI_TYPE_A:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  252  	case SIGNAL_TYPE_DVI_SINGLE_LINK:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  253  	case SIGNAL_TYPE_DVI_DUAL_LINK:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  254  		output->output_encoder = dml2_hdmi;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  255  		break;
8812fae1294ff7 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Harry Wentland     2026-05-08  256  	case SIGNAL_TYPE_HDMI_FRL:
8812fae1294ff7 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Harry Wentland     2026-05-08  257  		output->output_encoder = dml2_hdmifrl;
8812fae1294ff7 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Harry Wentland     2026-05-08  258  		break;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  259  	default:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  260  			output->output_encoder = dml2_dp;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  261  	}
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  262  
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  263  	switch (stream->timing.pixel_encoding) {
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  264  	case PIXEL_ENCODING_RGB:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  265  	case PIXEL_ENCODING_YCBCR444:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  266  		output->output_format = dml2_444;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  267  		break;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  268  	case PIXEL_ENCODING_YCBCR420:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  269  		output->output_format = dml2_420;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  270  		break;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  271  	case PIXEL_ENCODING_YCBCR422:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  272  		if (stream->timing.flags.DSC && !stream->timing.dsc_cfg.ycbcr422_simple)
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  273  			output->output_format = dml2_n422;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  274  		else
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  275  			output->output_format = dml2_s422;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  276  		break;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  277  	default:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  278  		output->output_format = dml2_444;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  279  		break;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  280  	}
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  281  
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  282  	switch (stream->signal) {
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  283  	case SIGNAL_TYPE_NONE:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  284  	case SIGNAL_TYPE_DVI_SINGLE_LINK:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  285  	case SIGNAL_TYPE_DVI_DUAL_LINK:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  286  	case SIGNAL_TYPE_HDMI_TYPE_A:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  287  	case SIGNAL_TYPE_LVDS:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  288  	case SIGNAL_TYPE_RGB:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  289  	case SIGNAL_TYPE_DISPLAY_PORT:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  290  	case SIGNAL_TYPE_DISPLAY_PORT_MST:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  291  	case SIGNAL_TYPE_EDP:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  292  	case SIGNAL_TYPE_VIRTUAL:
8812fae1294ff7 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Harry Wentland     2026-05-08  293  	case SIGNAL_TYPE_HDMI_FRL:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  294  	default:
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  295  		output->output_dp_link_rate = dml2_dp_rate_na;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  296  		break;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  297  	}
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  298  
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  299  	output->audio_sample_layout = stream->audio_info.modes->sample_size;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  300  	output->audio_sample_rate = stream->audio_info.modes->max_bit_rate;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  301  	output->output_disabled = true;
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  302  
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  303  	//TODO : New to DML2.1. How do we populate this ?
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  304  	// output->validate_output
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  305  }
70839da6360500 drivers/gpu/drm/amd/display/dc/dml2/dml21/dml21_translation_helper.c                 Aurabindo Pillai   2024-04-19  306  
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  307  static void populate_dml21_writeback_config_from_stream_state(struct dml2_writeback_cfg *writeback,
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  308  		const struct dc_stream_state *stream)
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  309  {
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  310  	if (stream->num_wb_info > 0) {
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26 @311  		writeback->active_writebacks_per_stream = stream->num_wb_info <= DML2_MAX_WRITEBACK ?
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  312  				stream->num_wb_info : DML2_MAX_WRITEBACK;
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  313  
2fb66192d3895d drivers/gpu/drm/amd/display/dc/dml2_wrapper/dml21_wrapper/dml21_translation_helper.c Austin Zheng       2026-08-06  314  		ASSERT(stream->num_wb_info <= MAX_DWB_PIPES);
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  315  
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  316  		for (unsigned int wb_index = 0; wb_index < stream->num_wb_info; wb_index++) {
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  317  			const struct dc_writeback_info *dc_wb_info = &stream->writeback_info[wb_index];
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  318  			struct dml2_writeback_info *wb_info = &writeback->writeback_stream[wb_index];
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  319  
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  320  			switch (dc_wb_info->dwb_params.cnv_params.fc_out_format) {
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  321  			case DWB_OUT_FORMAT_64BPP_ARGB:
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  322  			case DWB_OUT_FORMAT_64BPP_RGBA:
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  323  				wb_info->pixel_format = dml2_444_64;
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  324  				break;
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  325  			case DWB_OUT_FORMAT_32BPP_ARGB:
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  326  			case DWB_OUT_FORMAT_32BPP_RGBA:
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  327  			default:
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  328  				wb_info->pixel_format = dml2_444_32;
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  329  				break;
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  330  			}
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  331  
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  332  			wb_info->input_width = dc_wb_info->dwb_params.cnv_params.crop_en ?
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  333  					dc_wb_info->dwb_params.cnv_params.crop_width :
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  334  					dc_wb_info->dwb_params.cnv_params.src_width;
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  335  			wb_info->input_height = dc_wb_info->dwb_params.cnv_params.crop_en ?
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  336  					dc_wb_info->dwb_params.cnv_params.crop_height :
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  337  					dc_wb_info->dwb_params.cnv_params.src_height;
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  338  			wb_info->output_width = dc_wb_info->dwb_params.dest_width;
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  339  			wb_info->output_height = dc_wb_info->dwb_params.dest_height;
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  340  			wb_info->v_taps = dc_wb_info->dwb_params.scaler_taps.v_taps > 0 ?
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  341  					dc_wb_info->dwb_params.scaler_taps.v_taps : 1;
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  342  			wb_info->h_taps = dc_wb_info->dwb_params.scaler_taps.h_taps > 0 ?
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  343  					dc_wb_info->dwb_params.scaler_taps.h_taps : 1;
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  344  			wb_info->v_taps_chroma = dc_wb_info->dwb_params.scaler_taps.v_taps_c > 0 ?
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  345  					dc_wb_info->dwb_params.scaler_taps.v_taps_c : 1;
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  346  			wb_info->h_taps_chroma = dc_wb_info->dwb_params.scaler_taps.h_taps_c > 0 ?
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  347  					dc_wb_info->dwb_params.scaler_taps.h_taps_c : 1;
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  348  			wb_info->h_ratio = dc_wb_info->dwb_params.cnv_params.crop_en ?
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  349  					(double)dc_wb_info->dwb_params.cnv_params.crop_width /
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  350  					(double)dc_wb_info->dwb_params.dest_width :
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  351  					(double)dc_wb_info->dwb_params.cnv_params.src_width /
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  352  					(double)dc_wb_info->dwb_params.dest_width;
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  353  			wb_info->v_ratio = dc_wb_info->dwb_params.cnv_params.crop_en ?
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  354  					(double)dc_wb_info->dwb_params.cnv_params.crop_height /
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  355  					(double)dc_wb_info->dwb_params.dest_height :
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  356  					(double)dc_wb_info->dwb_params.cnv_params.src_height /
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  357  					(double)dc_wb_info->dwb_params.dest_height;
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  358  		}
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  359  	}
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  360  }
cfc867ccfabd29 drivers/gpu/drm/amd/display/dc/dml2_0/dml21/dml21_translation_helper.c               Dillon Varone      2026-03-26  361  

:::::: The code at line 141 was first introduced by commit
:::::: a7a2cbc6b08654ffa6f1e15fa6ff0e058d4fcbd9 drm/amd/display: Add minimum vfp requirement

:::::: TO: Dillon Varone <Dillon.Varone@amd.com>
:::::: CC: Alex Deucher <alexander.deucher@amd.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
