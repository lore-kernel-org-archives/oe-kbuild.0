Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798083594;
	b=04T0FpDTstvYzplVMkmOGvnVQ2/xE0yeD0g+KS62MkyxfwUv6ru2wXZtbg3TFJ9VaVcN
	 sz6U1i9IeDQR75f9xYIwssT3PJgj9+gdYnwaLm9mZ1MOC6J6YqyAraOnW2TkM0whfM6uQ
	 y42fJ0p5j14VvPMo+3Mhyc1yB6+TWTJSwzVX8pngGOGc8b3SmvF8lq9BolTL9GfypXNAm
	 n1HS+OUvkfTXK32SqXZqJaHFSlxE+trWVC/S7tPyobkDO25+zIU4BRzOjctmEYiwxxgtX
	 IX4XpVLi9sq2NOnjUPOibg1keXC129CkdVe9lkaGyW8/Y4FGjNx1b5EJS55ehHXGVsA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798083594;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=0sSX/YiPKIQ3I3yh9FALmu7c5NGV+PehCmCle8/Gs40=;
	b=3j0Dc0xqZahUl48ZpxvrUIKKgVq0FsNOcazw8yYd/MwtiE+OJem/Ztff7KeLgvGnS2pA
	 QasGNowHoBzVQoj8ygqe3FPWeZAVA3P0S2XVDCo6O0N5W/luAz/we0AoMmpya9rvpzYZB
	 1h9NqnanKrfWVkE6JiR9W5L4CZiHfAgA0b6DNfY1RiS5ey93DM9ckZWQes1PKF1kCxbTv
	 GulF8540BykBR0Ued7avio089peWE4ykrxHImqHA8ICYP/nJNA4dhfLkY7qywCX0RorFP
	 OIuvY/JIEKfgG+sw7B6ktzSLn5jxRKdJzJ/E5JeKt21ExxqrI8gUTxFUYui8iY2n70g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CcO7N1se;
	arc=none smtp.remote-ip=198.175.65.19
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.19])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45B34606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 03:39:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 45B34606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=CcO7N1se
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798083593; x=1829619593;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=0sSX/YiPKIQ3I3yh9FALmu7c5NGV+PehCmCle8/Gs40=;
  b=CcO7N1seTO3Qngm/fqFTBAR9oFotigDYPPu4P7fBYBuYxNvHCmtLLB3d
   bTeh5q4C4rDpoiQPTabvHvuRjFh3akP5+DfK/Jv44BkZOcodmzuETkIpu
   ImQLzIHtoJTowf20AMFfDVPnl9pTbPVHLXfEt37r4OgGy/OtdJhHjRChJ
   uvwBb3uj92nkWNjeCl3f7FeX2m6SY1uNDjT+c5qIlHpczgqMbmB40HLxQ
   b3bNE/CDYrtoha6ZfRZbTybNJPD0+CjvPBRL+cqJ/rIxy6pwoSYq0tSdG
   XdkBhugFSvxBJWSHh2FwQGH8wz9nBgntfZHIdFRM+kDSwpUQNCEq9gAmh
   Q==;
X-CSE-ConnectionGUID: vgZqshHaTm2QxJHc8BgJFQ==
X-CSE-MsgGUID: CWXsMcbqQZ6bTYGQdHiiPg==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7263603"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7263603"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa111.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 19:39:53 -0800
X-CSE-ConnectionGUID: LMUQ0rBzS22kK8eKB1b3pg==
X-CSE-MsgGUID: 6UnCkwlMQKqqduAHt6G3LA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19341452"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 23 Dec 2026 19:39:52 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgZgD-000000001fX-2R0L;
	Thu, 24 Dec 2026 03:39:49 +0000
Date: Thu, 24 Dec 2026 04:39:22 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 1/3] drm/meson: add IVCS HDMI TX bridge support [1/3]
Message-ID: <20261224043213.p99m9KLb-lkp@intel.com>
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
In-Reply-To: <20261223-ivcs-bridge-v1-1-fafd18e39de8@amlogic.com>
References: <20261223-ivcs-bridge-v1-1-fafd18e39de8@amlogic.com>
TO: Wenjie Qiao via B4 Relay <devnull+wenjie.qiao.amlogic.com@kernel.org>
TO: Neil Armstrong <neil.armstrong@linaro.org>
TO: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
TO: Maxime Ripard <mripard@kernel.org>
TO: Thomas Zimmermann <tzimmermann@suse.de>
TO: David Airlie <airlied@gmail.com>
TO: Simona Vetter <simona@ffwll.ch>
TO: Kevin Hilman <khilman@baylibre.com>
TO: Jerome Brunet <jbrunet@baylibre.com>
TO: Martin Blumenstingl <martin.blumenstingl@googlemail.com>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
CC: linux-kernel@vger.kernel.org
CC: dri-devel@lists.freedesktop.org
CC: linux-amlogic@lists.infradead.org
CC: linux-arm-kernel@lists.infradead.org
CC: devicetree@vger.kernel.org
CC: Wenjie Qiao <wenjie.qiao@amlogic.com>

Hi Wenjie,

kernel test robot noticed the following build errors:

[auto build test ERROR on 204d9a62039b78714199e4e77b03d07618af1f3e]

url:    https://github.com/intel-lab-lkp/linux/commits/Wenjie-Qiao-via-B4-Relay/drm-meson-add-IVCS-HDMI-TX-bridge-support-1-3/20261223-075224
base:   204d9a62039b78714199e4e77b03d07618af1f3e
patch link:    https://lore.kernel.org/r/20261223-ivcs-bridge-v1-1-fafd18e39de8%40amlogic.com
patch subject: [PATCH 1/3] drm/meson: add IVCS HDMI TX bridge support [1/3]
:::::: branch date: 20 hours ago
:::::: commit date: 20 hours ago
config: arm-randconfig-2003-20261223 (https://download.01.org/0day-ci/archive/20261224/20261224043213.p99m9KLb-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 64c41754d504403311cc333e8aa322736fb3e8c3)
rustc: rustc 1.96.0 (ac68faa20 2026-05-25)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224043213.p99m9KLb-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261224043213.p99m9KLb-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/gpu/drm/meson/meson_ivcs_hdmi.ko: symbol '__aeabi_uldivmod' undefined!

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
