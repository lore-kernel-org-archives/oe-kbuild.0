Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798073089;
	b=SMTWZmgTq4CLjd5YZvmkdYBinZyXE2cgVZSgnU096E/S8eVxnptGNn/7KpIp5nZm2tC5
	 t+kJ2ghe8h3hzHU31+h75ttd5shOgQu8UhqL3E+HLBncpP6FI1P2OaOKn8zV/Ellu//Dc
	 iJO/9NLZRq4wAYr5tdJ9EQ6Mz6V4a0vlTUnxWgX8/mq7adM880K9QV/u9rvFBUbhYxxKy
	 Vs85Az6vVo8XQXmxv2wNv93tFcWmAMB8tLEIUZwOLYfJoeVCpwQzCgBDpPcDf4H7Ei2fy
	 Tn8bn7bITmbAf83OCaav0Ho22TEyDMO4xcZ/UMuy6I2+MivvrTTdnnpZwJ7dTKSKTsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798073089;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=h+9KXt/J4Qgmt+ZH5Pt1gvIsbh/0bI4sxU4fH3dTA6A=;
	b=JiqnU1Y5R6wkcsEEYjVc2Egvht5bZrxluR+ebwD5D/Ik54ZGVhsxucgFTvAJHV63BcGw
	 arVPDWI/nveec10PwWDcPQo5kFzVlMjxt7gsb+ZwdHBHVu5nQLh0MT5dw+uRVFveofUWm
	 RAIvLUpv2pY4AFB3wKIfpQfbolv5s5ubwNTtH8r/1uPZV69RiwFg/FXhGyDFI4k+CN2x/
	 GPQYX7lojPQAmJUrht//ZBk1N1VTRmlg9WkFLAe83QEzPmCj2BUcwOoOlx4WlgBIIdm0o
	 NnAOnrT1QOiMUdFyqGiyp8OxMAacELI2Ug7He4XKcoGuBkYiaLPBrFWZHCquVHiKz3g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WIKwrsNC;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4E2D9606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 00:44:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4E2D9606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WIKwrsNC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798073089; x=1829609089;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=h+9KXt/J4Qgmt+ZH5Pt1gvIsbh/0bI4sxU4fH3dTA6A=;
  b=WIKwrsNC36oX58LJiXm1uXBjzvB8FnXXBAVF7uxweGpqkU9bm5LzJq4m
   2MVHpJPHQi65MuCNCFRS/52bLUJ7WG7hLqKxgUIjRN9gwmfmu3bPlvSRe
   tmmhG9uvCzL+BtDS8X44e1YkMSy75oVM696HYQ98S/NzYyYQGk1o1jaiP
   pvB5LL/JYlJU1T46MlTk8s7Rwqg7ml76redd62MJJ8724gXMliv983r2Q
   nbjDFoXDr33fhpFRsdiODQADLnSd6dn2jP59zCoPmlSPeewPC+YgaJA1O
   KaybXjfrZCSJgDb0nN7UjrzXGrC/QbwlG6SuRrIkgCvXl5iJin/IxDBNv
   A==;
X-CSE-ConnectionGUID: VEdjhrPKQIaXCScdEByEhw==
X-CSE-MsgGUID: 9SsLPYH/SmS8WlXF/Kd2zQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="7073999"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="7073999"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 16:44:48 -0800
X-CSE-ConnectionGUID: +sqpqmc0TYOvsssDop/XmA==
X-CSE-MsgGUID: ICFO/rKBQZia2AOmh4pc9g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19742536"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 23 Dec 2026 16:44:47 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgWwm-000000001bf-2tE1;
	Thu, 24 Dec 2026 00:44:44 +0000
Date: Thu, 24 Dec 2026 01:44:21 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: Re: [PATCH 1/3] drm/meson: add IVCS HDMI TX bridge support [1/3]
Message-ID: <20261224014158.c5zPB8vn-lkp@intel.com>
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
:::::: branch date: 17 hours ago
:::::: commit date: 17 hours ago
config: arm-randconfig-2002-20261223 (https://download.01.org/0day-ci/archive/20261224/20261224014158.c5zPB8vn-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 13.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261224/20261224014158.c5zPB8vn-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261224014158.c5zPB8vn-lkp@intel.com/

All errors (new ones prefixed by >>):

   arm-linux-gnueabi-ld: drivers/gpu/drm/meson/meson_ivcs_hdmi.o: in function `meson_ivcs_hdmi_audio_set_interface':
>> meson_ivcs_hdmi.c:(.text.meson_ivcs_hdmi_audio_set_interface+0x194): undefined reference to `__aeabi_uldivmod'
>> arm-linux-gnueabi-ld: meson_ivcs_hdmi.c:(.text.meson_ivcs_hdmi_audio_set_interface+0x1a0): undefined reference to `__aeabi_uldivmod'
   arm-linux-gnueabi-ld: meson_ivcs_hdmi.c:(.text.meson_ivcs_hdmi_audio_set_interface+0x388): undefined reference to `__aeabi_uldivmod'
   arm-linux-gnueabi-ld: meson_ivcs_hdmi.c:(.text.meson_ivcs_hdmi_audio_set_interface+0x484): undefined reference to `__aeabi_uldivmod'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
