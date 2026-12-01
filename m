Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.16
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137576;
	b=twKblSiZMLTTshCma4IfypNm+tapikmZxbIWU+plbcrnGyMd+093V3EqEGGUokS+Cdqr
	 ogr/8SOAQh+GJFyLgARReSQs+lF/Hf0NSP1Mt0GjOLQiKoUrYG0pt60Qf7/fwEQ6JpW7x
	 W2pdEzwgjTo6oDAZURnLDwT0301nCJuJ3ogFfwthxzHv7iF5fLbTJ0MQk8MH8hrgSUeCa
	 QYjJUVCapgtMVAmoXltrZI+rKl8FnxGBtpNlKQIvAnefWR+ZOy1PIfC7V5GreBqgfpdcW
	 ncIXKNNNsZqXYqpz1o6qmJqWEz3jDoexEFE5wEMQW8uxNyTxXMewqnInCBCx/DfoelA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137576;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=sfPDVAreU43biHmHR8yz8CU4jXYeTH94TgnUaI47JHE=;
	b=jEmbmY05srHfu3h9MklpJLvHXQczfttPuhyUVyBp7424h308jZGo6AlKI6OeBIuaVH2y
	 yrbsGMfAMMP9S9hVcRTgnT1+WEsFwKq4UG7AsSMF27Qu465pO7GSKU+Zi3jEZC5g9JmHf
	 luf6g8bIzOoUqieCs5YRvLnZqCGBNozllSfWlIWgUK45ahiJoG+wgHEwxExtPKgiRnFJ9
	 jsrPjc38zicTG7l64fjlJFDyzARU4SWxvp/Ee8460T2S8kekb2ohnEakWoAYNOYb/cl7E
	 CioI+H8PsrijHBmxUFyvJB4p9/1PPNpXjpMxGHlY5mk+r/apPIbSWc5XTibU1LhtMdQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jc4YZf8a;
	arc=none smtp.remote-ip=192.198.163.16
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.16])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C0DD606A31A
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 15:06:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C0DD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jc4YZf8a
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796137576; x=1827673576;
  h=date:from:to:cc:subject:message-id;
  bh=sfPDVAreU43biHmHR8yz8CU4jXYeTH94TgnUaI47JHE=;
  b=jc4YZf8afX0qSBkzRkztPugzUJRqKNjBnVwA6SZ23oZlANOhh0RUOGA4
   kAz2Ewe44UxD5m0a1iBKrJv0TC70gfcdJdzbq2Lzx+T6pUnXAcQEBm4fH
   do2CyW1l4ttukUdm/lK2Yita+Sznjdfyd0LQr63zpXx3aHmE3TB1NDTd+
   Q3efs7LaKnQDTWDhG0UWPMvukhgWUr+YcxFBNGu8akOsX9M22uqY14tCd
   WVo25TK2BzC1ezxU3ryOS5gyd17q2nDyYFEpM+majnH5664EidcO8Mudh
   JIqQdpVtXqII1vjaDTBJ6n0Qtx5axMidPqO+w2NXVt/PvOvDWb1umNf11
   A==;
X-CSE-ConnectionGUID: yJoOXx91QWmNW9aQVkJPpQ==
X-CSE-MsgGUID: LEA/I3KRROmVIRw4lbZ+0w==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="5022144"
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="5022144"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by fmvoesa110.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 07:06:15 -0800
X-CSE-ConnectionGUID: pJOS44sUST+hUIVyit1hzw==
X-CSE-MsgGUID: ozOthStyRVenCDqgh2Xw9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,244,1787036400"; 
   d="scan'208";a="13427005"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 01 Dec 2026 07:06:14 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYPQp-000000001ty-1GpE;
	Tue, 01 Dec 2026 15:06:11 +0000
Date: Tue, 01 Dec 2026 16:05:31 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/clk/rockchip/clk-rv1106.c:1088:9: sparse: warning:
 Initializer entry defined twice
Message-ID: <20261201160218.NPNn0bhZ-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/clk/rockchip/clk-rv1106.c:1088:9: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Simon Glass <sjg@chromium.org>
CC: Heiko Stuebner <heiko@sntech.de>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   19cc08c1a6a650f8e54c0461ff198be6448f425d
commit: b520d056f2619972ad09ced2985b534bba4f9599 clk: rockchip: Add clock controller for the RV1106
date:   4 months ago
:::::: branch date: 18 hours ago
:::::: commit date: 4 months ago
config: arc-randconfig-r2306-20261130 (https://download.01.org/0day-ci/archive/20261201/20261201160218.NPNn0bhZ-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 9.5.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261201/20261201160218.NPNn0bhZ-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: b520d056f261 ("clk: rockchip: Add clock controller for the RV1106")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261201160218.NPNn0bhZ-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/clk/rockchip/clk-rv1106.c:1088:9: sparse: warning: Initializer entry defined twice
   drivers/clk/rockchip/clk-rv1106.c:1089:9: sparse:   also defined here

vim +1088 drivers/clk/rockchip/clk-rv1106.c

b520d056f26199 Simon Glass 2026-07-29  1086  
b520d056f26199 Simon Glass 2026-07-29  1087  static const struct of_device_id clk_rv1106_match_table[] = {
b520d056f26199 Simon Glass 2026-07-29 @1088  	{ .compatible = "rockchip,rv1106-cru" },
b520d056f26199 Simon Glass 2026-07-29  1089  	{ /* end */ }
b520d056f26199 Simon Glass 2026-07-29  1090  };
b520d056f26199 Simon Glass 2026-07-29  1091  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
