Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796769610;
	b=Cb3f675K7CtzAz+VnbP6mkX4oKBYlihqutzvmJ0oIXgATivdp1qEhxW69xLU3Hzx9fBv
	 cx+3vKYra3k/Jq3iUCLZ85NhDWdu6Q2WXO9FdesqR8/hm9nCEyILdt45SIgcORu0R7Ewt
	 m25oLBVKs5KZ0io75LeExoVDxe4Pp5Y2oFMYyxFlvEtFdY+GYVrftS6IVMAavOv1yH+Pn
	 Jaeodlbd54pWzUtMym7+pbX8VHiKeYdQmzUfQGOisrXHY+qWdaQkWtRiGslDDhRCmmXML
	 Qyf0quVCDHiQqzpZ/i0zdsuLe48u1KgQO9CrW5WOTgqJQX7g61SDBq1ikZPHfX8gHog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796769610;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=vugNWJrMQilAd4knsl3riNalRLiyEcMG14nU1SHgV3E=;
	b=gFqbuk+a9GN3DIMPPn5gdgC9DX514ZMRGEhiaj5fxRnU1gdO6BcbnWThHtzfZsJ50d9b
	 mM4GVYK1qBZcpsFWenGiQs2geZJpdP2fXAO1IT38Q3Dq15eomGpuBynoyy8jXPP3bLsqi
	 k60pb3oiwHYkPxB/olGblIE+pWwsDXYtfOz6w2mfZL9CNky8LDCWQIFy4lnd5cI3e2iY/
	 rffeqA+d7aQL+M8qVtS06SOuqyXjeE+OwmsdKYhFiBeJAiIBpxv9nmHTcvqbis7e7/pDz
	 kQNPhWHjj/Eo/CMrsWxrN/OlarC86C4a38o9UD8gXeCgh6+cT+Schm/mSLNDpRQRbUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Tg0tMFCH;
	arc=none smtp.remote-ip=192.198.163.17
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BD20B606A32D
	for <oe-kbuild@lists.linux.dev>; Tue,  8 Dec 2026 22:40:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BD20B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=Tg0tMFCH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796769610; x=1828305610;
  h=date:from:to:cc:subject:message-id;
  bh=vugNWJrMQilAd4knsl3riNalRLiyEcMG14nU1SHgV3E=;
  b=Tg0tMFCHaImLGEpkgPIGSOFlv54wT0ztbyn38vx92IuLKVnO6QgW13eX
   M9R5gqcw7QWbMariMHb1ISA91kbuqv0VzGBHB4Ia8BoerpffHNRnKeUMR
   iHl3M4bAQvYGN2KomhcK3ao3bt+tC3MwVWS6EqPeKFSQ5atD0uNPoTj9z
   ocPHAXjUFEWVmT65rK1TS54rA02XQITXv5LqP1bvRYYiw7An9/AmBy4+J
   CScTQgK/LkIafibCUJ9dRAAExD9St0/matvtFu7W9yUwzy5uxfIa+jBFO
   l5qttirveWkpJX1Q58Q2HXxELYXBSKuritdLoZd53n8JItNuof7J9fFd9
   g==;
X-CSE-ConnectionGUID: LqzRYtWeSO2/L0n9idA+RA==
X-CSE-MsgGUID: +mfNmUM6TX2CZOFWeVht8Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11990"; a="5737302"
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="5737302"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by fmvoesa111.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 08 Dec 2026 14:40:10 -0800
X-CSE-ConnectionGUID: QR4K6sN1S7q1JUqQsgtL5A==
X-CSE-MsgGUID: otAAOW/bQDGgS0V7tFw/Zg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,85,1794902400"; 
   d="scan'208";a="15513666"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 08 Dec 2026 14:40:07 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xb3qu-000000000nr-2Prn;
	Tue, 08 Dec 2026 22:40:04 +0000
Date: Tue, 08 Dec 2026 23:39:16 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [asahilinux:bits/240-isp 11/105]
 drivers/media/platform/apple/avd/avd-h264.c:127:8: error: call to undeclared
 function 'FIELD_PREP'; ISO C99 and later do not support implicit function
 declarations
Message-ID: <20261208233233.PV4c3j6i-lkp@intel.com>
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
TO: sofus <sofus.c@icloud.com>
CC: Janne Grunau <j@jannau.net>

Hi sofus,

FYI, the error/warning still remains.

tree:   https://github.com/AsahiLinux/linux bits/240-isp
head:   37066eb01395b1afdadb2cfe3ed9be919ec48982
commit: d0352139c245fdd54bce14b5de508b45ccdf5b8a [11/105] media: apple: avd: define static values and bitmasks
:::::: branch date: 31 hours ago
:::::: commit date: 5 weeks ago
config: loongarch-allyesconfig (https://download.01.org/0day-ci/archive/20261208/20261208233233.PV4c3j6i-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261208/20261208233233.PV4c3j6i-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261208233233.PV4c3j6i-lkp@intel.com/

All errors (new ones prefixed by >>):

>> drivers/media/platform/apple/avd/avd-h264.c:127:8: error: call to undeclared function 'FIELD_PREP'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     127 |                 push(AVD_REF_NUM(run->num_valid - 1)
         |                      ^
   drivers/media/platform/apple/avd/avd-inst.h:141:26: note: expanded from macro 'AVD_REF_NUM'
     141 | #define AVD_REF_NUM(v)                  FIELD_PREP(GENMASK(31, 28), v)
         |                                         ^
   drivers/media/platform/apple/avd/avd-h264.c:147:9: error: call to undeclared function 'FIELD_PREP'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     147 |                         push(AVD_SCALING_I3(scaling->scaling_list_4x4[i][j + 0])
         |                              ^
   drivers/media/platform/apple/avd/avd-inst.h:139:28: note: expanded from macro 'AVD_SCALING_I3'
     139 | #define AVD_SCALING_I3(v)               FIELD_PREP(GENMASK(31, 24), v)
         |                                         ^
   drivers/media/platform/apple/avd/avd-h264.c:190:7: error: call to undeclared function 'FIELD_PREP'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     190 |         push(AVD_OP_EXEC
         |              ^
   drivers/media/platform/apple/avd/avd-inst.h:15:23: note: expanded from macro 'AVD_OP_EXEC'
      15 | #define AVD_OP_EXEC                     FIELD_PREP(GENMASK(31, 24), 0x2b)
         |                                         ^
   drivers/media/platform/apple/avd/avd-h264.c:298:7: error: call to undeclared function 'FIELD_PREP'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     298 |         push(AVD_OP_WEIGHTS_HDR
         |              ^
   drivers/media/platform/apple/avd/avd-inst.h:29:29: note: expanded from macro 'AVD_OP_WEIGHTS_HDR'
      29 | #define AVD_OP_WEIGHTS_HDR              FIELD_PREP(GENMASK(31, 20), 0x2dd)
         |                                         ^
   drivers/media/platform/apple/avd/avd-h264.c:394:7: error: call to undeclared function 'FIELD_PREP'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     394 |         push(AVD_OP_CODED_DATA
         |              ^
   drivers/media/platform/apple/avd/avd-inst.h:45:28: note: expanded from macro 'AVD_OP_CODED_DATA'
      45 | #define AVD_OP_CODED_DATA               FIELD_PREP(GENMASK(31, 20), 0x2d8)
         |                                         ^
   5 errors generated.
--
>> drivers/media/platform/apple/avd/avd-vp9.c:197:8: error: call to undeclared function 'FIELD_PREP'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     197 |                 push(AVD_REF_FLAG_CONST, "hdr_9c_ref_100");
         |                      ^
   drivers/media/platform/apple/avd/avd-inst.h:142:29: note: expanded from macro 'AVD_REF_FLAG_CONST'
     142 | #define AVD_REF_FLAG_CONST              FIELD_PREP(BIT(24), 1)
         |                                         ^
   drivers/media/platform/apple/avd/avd-vp9.c:266:9: error: call to undeclared function 'FIELD_PREP'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     266 |         return VP9_FEAT_LVL_ALT_Q(feature_val) | enabled;
         |                ^
   drivers/media/platform/apple/avd/avd-vp9.c:42:32: note: expanded from macro 'VP9_FEAT_LVL_ALT_Q'
      42 | #define VP9_FEAT_LVL_ALT_Q(v)           FIELD_PREP(GENMASK(21, 12), v)
         |                                         ^
   drivers/media/platform/apple/avd/avd-vp9.c:281:7: error: call to undeclared function 'FIELD_PREP'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     281 |         push(AVD_OP_EXEC
         |              ^
   drivers/media/platform/apple/avd/avd-inst.h:15:23: note: expanded from macro 'AVD_OP_EXEC'
      15 | #define AVD_OP_EXEC                     FIELD_PREP(GENMASK(31, 24), 0x2b)
         |                                         ^
   drivers/media/platform/apple/avd/avd-vp9.c:434:9: error: call to undeclared function 'FIELD_PREP'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     434 |                         push(AVD_OP_CODED_DATA |
         |                              ^
   drivers/media/platform/apple/avd/avd-inst.h:45:28: note: expanded from macro 'AVD_OP_CODED_DATA'
      45 | #define AVD_OP_CODED_DATA               FIELD_PREP(GENMASK(31, 20), 0x2d8)
         |                                         ^
   4 errors generated.
--
>> drivers/media/platform/apple/avd/avd-hevc.c:125:8: error: call to undeclared function 'FIELD_PREP'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     125 |                 push(AVD_REF_NUM(decode->num_active_dpb_entries - 1)
         |                      ^
   drivers/media/platform/apple/avd/avd-inst.h:141:26: note: expanded from macro 'AVD_REF_NUM'
     141 | #define AVD_REF_NUM(v)                  FIELD_PREP(GENMASK(31, 28), v)
         |                                         ^
   drivers/media/platform/apple/avd/avd-hevc.c:154:8: error: call to undeclared function 'FIELD_PREP'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     154 |                 push(AVD_SCALING_I2(dc_16x16[i][0])
         |                      ^
   drivers/media/platform/apple/avd/avd-inst.h:138:28: note: expanded from macro 'AVD_SCALING_I2'
     138 | #define AVD_SCALING_I2(v)               FIELD_PREP(GENMASK(23, 16), v)
         |                                         ^
   drivers/media/platform/apple/avd/avd-hevc.c:206:7: error: call to undeclared function 'FIELD_PREP'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     206 |         push(HEVC_PCM_EN(sps->flags & V4L2_HEVC_SPS_FLAG_PCM_ENABLED)
         |              ^
   drivers/media/platform/apple/avd/avd-hevc.c:32:25: note: expanded from macro 'HEVC_PCM_EN'
      32 | #define HEVC_PCM_EN(v)          FIELD_PREP(BIT(12), !!(v))
         |                                 ^
   drivers/media/platform/apple/avd/avd-hevc.c:262:7: error: call to undeclared function 'FIELD_PREP'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     262 |         push(AVD_OP_EXEC
         |              ^
   drivers/media/platform/apple/avd/avd-inst.h:15:23: note: expanded from macro 'AVD_OP_EXEC'
      15 | #define AVD_OP_EXEC                     FIELD_PREP(GENMASK(31, 24), 0x2b)
         |                                         ^
   drivers/media/platform/apple/avd/avd-hevc.c:385:8: error: call to undeclared function 'FIELD_PREP'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     385 |                 push(AVD_OP_WEIGHTS_HDR, "slc_76c_cmd_weights_denom");
         |                      ^
   drivers/media/platform/apple/avd/avd-inst.h:29:29: note: expanded from macro 'AVD_OP_WEIGHTS_HDR'
      29 | #define AVD_OP_WEIGHTS_HDR              FIELD_PREP(GENMASK(31, 20), 0x2dd)
         |                                         ^
   drivers/media/platform/apple/avd/avd-hevc.c:392:7: error: call to undeclared function 'FIELD_PREP'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     392 |         push(AVD_OP_WEIGHTS_HDR |
         |              ^
   drivers/media/platform/apple/avd/avd-inst.h:29:29: note: expanded from macro 'AVD_OP_WEIGHTS_HDR'
      29 | #define AVD_OP_WEIGHTS_HDR              FIELD_PREP(GENMASK(31, 20), 0x2dd)
         |                                         ^
   drivers/media/platform/apple/avd/avd-hevc.c:466:7: error: call to undeclared function 'FIELD_PREP'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     466 |         push(AVD_OP_QP |
         |              ^
   drivers/media/platform/apple/avd/avd-inst.h:80:21: note: expanded from macro 'AVD_OP_QP'
      80 | #define AVD_OP_QP                       FIELD_PREP(GENMASK(31, 20), 0x2d9)
         |                                         ^
   drivers/media/platform/apple/avd/avd-hevc.c:518:8: error: call to undeclared function 'FIELD_PREP'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     518 |                 push(AVD_OP_SL_REF |
         |                      ^
   drivers/media/platform/apple/avd/avd-inst.h:66:25: note: expanded from macro 'AVD_OP_SL_REF'
      66 | #define AVD_OP_SL_REF                   FIELD_PREP(GENMASK(31, 24), 0x2d)
         |                                         ^
   drivers/media/platform/apple/avd/avd-hevc.c:539:7: error: call to undeclared function 'FIELD_PREP'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     539 |         push(AVD_OP_SL_REF |
         |              ^
   drivers/media/platform/apple/avd/avd-inst.h:66:25: note: expanded from macro 'AVD_OP_SL_REF'
      66 | #define AVD_OP_SL_REF                   FIELD_PREP(GENMASK(31, 24), 0x2d)
         |                                         ^
   drivers/media/platform/apple/avd/avd-hevc.c:567:7: error: call to undeclared function 'FIELD_PREP'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     567 |         push(AVD_OP_CODED_DATA
         |              ^
   drivers/media/platform/apple/avd/avd-inst.h:45:28: note: expanded from macro 'AVD_OP_CODED_DATA'
      45 | #define AVD_OP_CODED_DATA               FIELD_PREP(GENMASK(31, 20), 0x2d8)
         |                                         ^
   drivers/media/platform/apple/avd/avd-hevc.c:591:16: error: call to undeclared function 'FIELD_PREP'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     591 |                 tile_block = AVD_OP_SL_LOC_Y(tb_y) | AVD_OP_SL_LOC_X(tb_x);
         |                              ^
   drivers/media/platform/apple/avd/avd-inst.h:54:29: note: expanded from macro 'AVD_OP_SL_LOC_Y'
      54 | #define AVD_OP_SL_LOC_Y(v)              FIELD_PREP(GENMASK(23, 12), v)
         |                                         ^
   drivers/media/platform/apple/avd/avd-hevc.c:604:19: error: call to undeclared function 'FIELD_PREP'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     604 |                 tile_boundary = AVD_OP_SL_LOC_Y(row_bd[row]) |
         |                                 ^
   drivers/media/platform/apple/avd/avd-inst.h:54:29: note: expanded from macro 'AVD_OP_SL_LOC_Y'
      54 | #define AVD_OP_SL_LOC_Y(v)              FIELD_PREP(GENMASK(23, 12), v)
         |                                         ^
   drivers/media/platform/apple/avd/avd-hevc.c:609:8: error: call to undeclared function 'FIELD_PREP'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     609 |                 push(AVD_OP_SL_DIM_START |
         |                      ^
   drivers/media/platform/apple/avd/avd-inst.h:56:30: note: expanded from macro 'AVD_OP_SL_DIM_START'
      56 | #define AVD_OP_SL_DIM_START             FIELD_PREP(GENMASK(31, 24), 0x2a)
         |                                         ^
   drivers/media/platform/apple/avd/avd-hevc.c:631:7: error: call to undeclared function 'FIELD_PREP'; ISO C99 and later do not support implicit function declarations [-Wimplicit-function-declaration]
     631 |         push(AVD_SL_DIM_END_COL(1) |
         |              ^
   drivers/media/platform/apple/avd/avd-inst.h:63:32: note: expanded from macro 'AVD_SL_DIM_END_COL'
      63 | #define AVD_SL_DIM_END_COL(v)           FIELD_PREP(GENMASK(27, 24), v)
         |                                         ^
   14 errors generated.


vim +/FIELD_PREP +127 drivers/media/platform/apple/avd/avd-h264.c

4abef97266db7c7 sofus 2026-06-30   95  
4abef97266db7c7 sofus 2026-06-30   96  /* clang-format off */
4abef97266db7c7 sofus 2026-06-30   97  static void stream_refs(struct avd_ctx *ctx, struct avd_h264_run *run)
4abef97266db7c7 sofus 2026-06-30   98  {
4abef97266db7c7 sofus 2026-06-30   99  	const struct v4l2_ctrl_h264_decode_params *decode = run->decode_params;
4abef97266db7c7 sofus 2026-06-30  100  	const struct v4l2_h264_dpb_entry *dpb = decode->dpb;
4abef97266db7c7 sofus 2026-06-30  101  	struct avd_h264_ctx *h264_ctx = ctx->priv;
4abef97266db7c7 sofus 2026-06-30  102  	struct avd_dev *avd = ctx->dev;
4abef97266db7c7 sofus 2026-06-30  103  
4abef97266db7c7 sofus 2026-06-30  104  	push(INST_DMA2, "cm3_dma_config_6");
4abef97266db7c7 sofus 2026-06-30  105  	pusha(h264_ctx->bufs.pps_tile[4].addr, "hdr_9c_pps_tile_addr_lsb8", 7);
4abef97266db7c7 sofus 2026-06-30  106  	pusha(run->addresses.sps, "hdr_bc_sps_tile_addr_lsb8", 0);
4abef97266db7c7 sofus 2026-06-30  107  
4abef97266db7c7 sofus 2026-06-30  108  	push(INST_DMA3, "cm3_dma_config_7");
4abef97266db7c7 sofus 2026-06-30  109  	push(INST_DMA3, "cm3_dma_config_8");
4abef97266db7c7 sofus 2026-06-30  110  	push(INST_DMA3, "cm3_dma_config_9");
4abef97266db7c7 sofus 2026-06-30  111  	push(INST_DMA3, "cm3_dma_config_a");
4abef97266db7c7 sofus 2026-06-30  112  
4abef97266db7c7 sofus 2026-06-30  113  	for (int i = 0; i < ARRAY_SIZE(decode->dpb); i++) {
4abef97266db7c7 sofus 2026-06-30  114  		if (!(dpb[i].flags & V4L2_H264_DPB_ENTRY_FLAG_VALID))
4abef97266db7c7 sofus 2026-06-30  115  			continue;
4abef97266db7c7 sofus 2026-06-30  116  
4abef97266db7c7 sofus 2026-06-30  117  		struct vb2_buffer *vb = vb2_find_buffer(
4abef97266db7c7 sofus 2026-06-30  118  			&ctx->fh.m2m_ctx->cap_q_ctx.q, dpb[i].reference_ts);
4abef97266db7c7 sofus 2026-06-30  119  
4abef97266db7c7 sofus 2026-06-30  120  		dma_addr_t rvra_addr = vb
4abef97266db7c7 sofus 2026-06-30  121  			? vb2_dma_contig_plane_dma_addr(vb, 0)
4abef97266db7c7 sofus 2026-06-30  122  				+ (vb->planes[0].length
4abef97266db7c7 sofus 2026-06-30  123  						- sps_size(fmt_width(ctx), fmt_height(ctx))
4abef97266db7c7 sofus 2026-06-30  124  						- ctx->rvra.size)
4abef97266db7c7 sofus 2026-06-30  125  			: run->addresses.rvra; /* safe fallback */
4abef97266db7c7 sofus 2026-06-30  126  
d0352139c245fdd sofus 2026-08-02 @127  		push(AVD_REF_NUM(run->num_valid - 1)
d0352139c245fdd sofus 2026-08-02  128  				| AVD_REF_FLAG_CONST
d0352139c245fdd sofus 2026-08-02  129  				| AVD_REF_FLAG_LONG(dpb[i].flags & V4L2_H264_DPB_ENTRY_FLAG_LONG_TERM)
d0352139c245fdd sofus 2026-08-02  130  				| AVD_REF_DELTA_POC(run->cur_poc - dpb[i].top_field_order_cnt),
4abef97266db7c7 sofus 2026-06-30  131  				"hdr_d0_ref_hdr");
4abef97266db7c7 sofus 2026-06-30  132  
4abef97266db7c7 sofus 2026-06-30  133  		push_rvra(avd, ctx, rvra_addr, ctx->rvra.offsets);
4abef97266db7c7 sofus 2026-06-30  134  	}
4abef97266db7c7 sofus 2026-06-30  135  }
4abef97266db7c7 sofus 2026-06-30  136  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
