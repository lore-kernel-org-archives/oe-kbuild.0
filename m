Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.20
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798527833;
	b=xdnl2BHuu/K1C8aZTrzGqMLCxaU3ABbIF02hse79iRJ6tqAWYG7nE4ktyLDX27pOcQyB
	 sPSbSztganvP9h2XvBMvN3tYgh/U9Arg8J8MoEvNB6XWbCylgWcikv31O83JT9rgqQRhS
	 Z+zLA7SR0YY2A7q/GwkWzzaJHKyFHbox0KGtzuOTxtG9r39qnbbNbLiaRg7q9FpD5V8pm
	 jnurZ8Vs2zIlspKvjEarp676qyE8Vqdg8MdNemGvKMn/mi4eGXr1tbRnJzxlX4tnNJLKE
	 USAohn2pUN3Rz1AqoxKkisjHHXtURlqwofsmiaNj/atWb0C/fspkoLpy+5MLJoe1bbA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798527833;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=OXkbmkj3Qad254yCett9eRtuA6R71IkLeJUcfPRm+sE=;
	b=ljunkybmzU2l0c1qTTAg2zEV7xf8ZuXVSXAKckZxbvqasDOCs4yI7dt/RrzA31yKxyMD
	 lSPzsymH80n98iU26AjQAVcROFEhItiXRk77hYsvy/KPnlsx6xmKxQ7etve0fLeiwxfmv
	 nyuYSwHPLHUa4OtFSODXy/p3PbvTaGIJjtNv7vsapNYSBj/o+TvWX/4qrV/aslphB2EGW
	 vM3aRh6dEw+tIAJMZnjYoGWQbjXjralRkAHUDs35+64qER384BO+MdBl6A/jIyQyKHrIZ
	 heeKCrPpHHZQ8SeakJVDyudAlenTn5odyNiU1ABWtDiaIgGiOwoEn41scM039NYnw7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U8Qlr0lP;
	arc=none smtp.remote-ip=198.175.65.20
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 53335606A335
	for <oe-kbuild@lists.linux.dev>; Tue, 29 Dec 2026 07:03:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 53335606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=U8Qlr0lP
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798527834; x=1830063834;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=OXkbmkj3Qad254yCett9eRtuA6R71IkLeJUcfPRm+sE=;
  b=U8Qlr0lPW8gzV7xym64wlp7uenbKvS1pDgJ9ZV9e3HPYk5U05Y1yTk0g
   vxbmxuAnaYv/n+k5TfsRIr1/qOZC3/dxi4PPBw3/pTkkb38CRGcHUrY+o
   zRgSccUTdhUeKMxAJ8tk8n9BRDT6kTsY3mjL+hzYADSu3ZXvqzbwf1H55
   Lcd+400vsJ+yLdARUDpvzyqgKjrKWid4FOam/HwN6we28z5OGYS7MhcMm
   bXZi+Cf61rI+wzrvAMGXywX6Wc2t9YzjYLEYLOiZwAq1GnsLy3x8yXGER
   /5hFxZI+BGujmtiMsmjE76MHOK/qNiPYi+LVCyd82KU4Sce+fAYbtXT98
   g==;
X-CSE-ConnectionGUID: mq+BmoC1SkCk3rBc1NdpNQ==
X-CSE-MsgGUID: InmVcK7zTZO3+h7heQ6npw==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7496775"
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="7496775"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa112.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 23:03:52 -0800
X-CSE-ConnectionGUID: FCLfK0oESJK26dfAlfZhJQ==
X-CSE-MsgGUID: ryniGjXRTO6pHlClo2VVMw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,133,1794902400"; 
   d="scan'208";a="20720304"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 28 Dec 2026 23:03:51 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiRFM-0000000046x-1jn7;
	Tue, 29 Dec 2026 07:03:48 +0000
Date: Tue, 29 Dec 2026 08:03:18 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH v13 10/13] drm/nouveau: add connector luminance support
Message-ID: <20261229075751.tyDK2BiC-lkp@intel.com>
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

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261228-superm1-backlight-property-v13-10-ad85c77ae277@kernel.org>
References: <20261228-superm1-backlight-property-v13-10-ad85c77ae277@kernel.org>
TO: "Mario Limonciello (AMD)" <superm1@kernel.org>
TO: Maxime Ripard <mripard@kernel.org>
TO: Alex Deucher <alexander.deucher@amd.com>
TO: Jani Nikula <jani.nikula@linux.intel.com>
TO: Javier Martinez Canillas <javierm@redhat.com>
TO: Maarten Lankhorst <maarten.lankhorst@linux.intel.com>
TO: Thomas Zimmermann <tzimmermann@suse.de>
TO: David Airlie <airlied@gmail.com>
TO: Simona Vetter <simona@ffwll.ch>
TO: Harry Wentland <harry.wentland@amd.com>
TO: Leo Li <sunpeng.li@amd.com>
TO: Rodrigo Siqueira <siqueira@igalia.com>
CC: Mario Limonciello <superm1@kernel.org>
CC: Xaver Hugl <xaver.hugl@gmail.com>
CC: dri-devel@lists.freedesktop.org
CC: linux-kernel@vger.kernel.org
CC: amd-gfx@lists.freedesktop.org
CC: intel-gfx@lists.freedesktop.org
CC: intel-xe@lists.freedesktop.org
CC: nouveau@lists.freedesktop.org

Hi Mario,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 5eb3613c6c87bfb44d8c5758d021aee28320622b]

url:    https://github.com/intel-lab-lkp/linux/commits/Mario-Limonciello-AMD/drm-add-connector-LUMINANCE-property/20261228-111556
base:   5eb3613c6c87bfb44d8c5758d021aee28320622b
patch link:    https://lore.kernel.org/r/20261228-superm1-backlight-property-v13-10-ad85c77ae277%40kernel.org
patch subject: [PATCH v13 10/13] drm/nouveau: add connector luminance support
:::::: branch date: 14 hours ago
:::::: commit date: 14 hours ago
config: arc-randconfig-2200-20261229 (https://download.01.org/0day-ci/archive/20261229/20261229075751.tyDK2BiC-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 11.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261229075751.tyDK2BiC-lkp@intel.com/

smatch warnings:
drivers/gpu/drm/nouveau/nouveau_backlight.c:368 nouveau_backlight_create() warn: missing error code 'ret'

vim +/ret +368 drivers/gpu/drm/nouveau/nouveau_backlight.c

0085d945e764506 Mario Limonciello  2026-12-28  306  
0085d945e764506 Mario Limonciello  2026-12-28  307  static int
0085d945e764506 Mario Limonciello  2026-12-28  308  nouveau_backlight_create(struct drm_connector *connector)
e15e4c13e5b77e8 Lyude Paul         2018-09-06  309  {
e15e4c13e5b77e8 Lyude Paul         2018-09-06  310  	struct nouveau_drm *drm = nouveau_drm(connector->dev);
6d757753cef8d52 Lyude Paul         2018-09-06  311  	struct nouveau_backlight *bl;
e15e4c13e5b77e8 Lyude Paul         2018-09-06  312  	struct nouveau_encoder *nv_encoder = NULL;
e15e4c13e5b77e8 Lyude Paul         2018-09-06  313  	struct nvif_device *device = &drm->client.device;
db1a0ae21461afa Pierre Moreau      2016-12-08  314  	char backlight_name[BL_NAME_SIZE];
e15e4c13e5b77e8 Lyude Paul         2018-09-06  315  	struct backlight_properties props = {0};
e15e4c13e5b77e8 Lyude Paul         2018-09-06  316  	const struct backlight_ops *ops;
e15e4c13e5b77e8 Lyude Paul         2018-09-06  317  	int ret;
10b461e40a5a552 Ben Skeggs         2011-08-02  318  
e15e4c13e5b77e8 Lyude Paul         2018-09-06  319  	if (apple_gmux_present()) {
e15e4c13e5b77e8 Lyude Paul         2018-09-06  320  		NV_INFO_ONCE(drm, "Apple GMUX detected: not registering Nouveau backlight interface\n");
e15e4c13e5b77e8 Lyude Paul         2018-09-06  321  		return 0;
e15e4c13e5b77e8 Lyude Paul         2018-09-06  322  	}
e15e4c13e5b77e8 Lyude Paul         2018-09-06  323  
e15e4c13e5b77e8 Lyude Paul         2018-09-06  324  	if (connector->connector_type == DRM_MODE_CONNECTOR_LVDS)
cb75d97e9c77743 Ben Skeggs         2012-07-11  325  		nv_encoder = find_encoder(connector, DCB_OUTPUT_LVDS);
e15e4c13e5b77e8 Lyude Paul         2018-09-06  326  	else if (connector->connector_type == DRM_MODE_CONNECTOR_eDP)
cb75d97e9c77743 Ben Skeggs         2012-07-11  327  		nv_encoder = find_encoder(connector, DCB_OUTPUT_DP);
e15e4c13e5b77e8 Lyude Paul         2018-09-06  328  	else
e15e4c13e5b77e8 Lyude Paul         2018-09-06  329  		return 0;
e15e4c13e5b77e8 Lyude Paul         2018-09-06  330  
10b461e40a5a552 Ben Skeggs         2011-08-02  331  	if (!nv_encoder)
e15e4c13e5b77e8 Lyude Paul         2018-09-06  332  		return 0;
e15e4c13e5b77e8 Lyude Paul         2018-09-06  333  
bf4afc53b77aeaa Linus Torvalds     2026-02-21  334  	bl = kzalloc_obj(*bl);
6eca310e8924ab9 Lyude Paul         2021-05-14  335  	if (!bl)
6eca310e8924ab9 Lyude Paul         2021-05-14  336  		return -ENOMEM;
0085d945e764506 Mario Limonciello  2026-12-28  337  	bl->id = -1;
0085d945e764506 Mario Limonciello  2026-12-28  338  	bl->encoder = nv_encoder;
6eca310e8924ab9 Lyude Paul         2021-05-14  339  
e15e4c13e5b77e8 Lyude Paul         2018-09-06  340  	switch (device->info.family) {
e15e4c13e5b77e8 Lyude Paul         2018-09-06  341  	case NV_DEVICE_INFO_V0_CURIE:
e15e4c13e5b77e8 Lyude Paul         2018-09-06  342  		ret = nv40_backlight_init(nv_encoder, &props, &ops);
e15e4c13e5b77e8 Lyude Paul         2018-09-06  343  		break;
e15e4c13e5b77e8 Lyude Paul         2018-09-06  344  	case NV_DEVICE_INFO_V0_TESLA:
e15e4c13e5b77e8 Lyude Paul         2018-09-06  345  	case NV_DEVICE_INFO_V0_FERMI:
e15e4c13e5b77e8 Lyude Paul         2018-09-06  346  	case NV_DEVICE_INFO_V0_KEPLER:
e15e4c13e5b77e8 Lyude Paul         2018-09-06  347  	case NV_DEVICE_INFO_V0_MAXWELL:
15f77c4ade33641 Ben Skeggs         2019-01-11  348  	case NV_DEVICE_INFO_V0_PASCAL:
15f77c4ade33641 Ben Skeggs         2019-01-11  349  	case NV_DEVICE_INFO_V0_VOLTA:
15f77c4ade33641 Ben Skeggs         2019-01-11  350  	case NV_DEVICE_INFO_V0_TURING:
3b050680c84153d Ben Skeggs         2021-01-13  351  	case NV_DEVICE_INFO_V0_AMPERE: //XXX: not confirmed
6eca310e8924ab9 Lyude Paul         2021-05-14  352  		ret = nv50_backlight_init(bl, nouveau_connector(connector),
6eca310e8924ab9 Lyude Paul         2021-05-14  353  					  nv_encoder, &props, &ops);
e15e4c13e5b77e8 Lyude Paul         2018-09-06  354  		break;
e15e4c13e5b77e8 Lyude Paul         2018-09-06  355  	default:
6eca310e8924ab9 Lyude Paul         2021-05-14  356  		ret = 0;
6eca310e8924ab9 Lyude Paul         2021-05-14  357  		goto fail_alloc;
10b461e40a5a552 Ben Skeggs         2011-08-02  358  	}
10b461e40a5a552 Ben Skeggs         2011-08-02  359  
6eca310e8924ab9 Lyude Paul         2021-05-14  360  	if (ret) {
e15e4c13e5b77e8 Lyude Paul         2018-09-06  361  		if (ret == -ENODEV)
6eca310e8924ab9 Lyude Paul         2021-05-14  362  			ret = 0;
6eca310e8924ab9 Lyude Paul         2021-05-14  363  		goto fail_alloc;
6eca310e8924ab9 Lyude Paul         2021-05-14  364  	}
6d757753cef8d52 Lyude Paul         2018-09-06  365  
7f908d332dc48a1 Hans de Goede      2022-04-15  366  	if (!nouveau_acpi_video_backlight_use_native()) {
7f908d332dc48a1 Hans de Goede      2022-04-15  367  		NV_INFO(drm, "Skipping nv_backlight registration\n");
7f908d332dc48a1 Hans de Goede      2022-04-15 @368  		goto fail_alloc;
7f908d332dc48a1 Hans de Goede      2022-04-15  369  	}
7f908d332dc48a1 Hans de Goede      2022-04-15  370  
0085d945e764506 Mario Limonciello  2026-12-28  371  	props.type = BACKLIGHT_RAW;
0085d945e764506 Mario Limonciello  2026-12-28  372  	if (nouveau_backlight_use_luminance(connector->dev)) {
0085d945e764506 Mario Limonciello  2026-12-28  373  		/* The hardware level isn't clamped, but the property requires it */
0085d945e764506 Mario Limonciello  2026-12-28  374  		props.brightness = min(props.brightness, props.max_brightness);
0085d945e764506 Mario Limonciello  2026-12-28  375  		ret = drm_connector_attach_luminance_property(connector, 0, props.max_brightness,
0085d945e764506 Mario Limonciello  2026-12-28  376  							      props.brightness);
0085d945e764506 Mario Limonciello  2026-12-28  377  		if (ret)
0085d945e764506 Mario Limonciello  2026-12-28  378  			goto fail_alloc;
0085d945e764506 Mario Limonciello  2026-12-28  379  	} else {
6d757753cef8d52 Lyude Paul         2018-09-06  380  		if (!nouveau_get_backlight_name(backlight_name, bl)) {
0085d945e764506 Mario Limonciello  2026-12-28  381  			NV_ERROR(drm,
0085d945e764506 Mario Limonciello  2026-12-28  382  				 "Failed to retrieve a unique name for the backlight interface\n");
6d757753cef8d52 Lyude Paul         2018-09-06  383  			goto fail_alloc;
db1a0ae21461afa Pierre Moreau      2016-12-08  384  		}
6d757753cef8d52 Lyude Paul         2018-09-06  385  
6d757753cef8d52 Lyude Paul         2018-09-06  386  		bl->dev = backlight_device_register(backlight_name, connector->kdev,
5024c54b5cc6e93 Ben Skeggs         2011-08-03  387  						    nv_encoder, ops, &props);
6d757753cef8d52 Lyude Paul         2018-09-06  388  		if (IS_ERR(bl->dev)) {
6d757753cef8d52 Lyude Paul         2018-09-06  389  			if (bl->id >= 0)
ab244be47a8f111 Christophe JAILLET 2022-02-09  390  				ida_free(&bl_ida, bl->id);
6d757753cef8d52 Lyude Paul         2018-09-06  391  			ret = PTR_ERR(bl->dev);
6d757753cef8d52 Lyude Paul         2018-09-06  392  			goto fail_alloc;
db1a0ae21461afa Pierre Moreau      2016-12-08  393  		}
0085d945e764506 Mario Limonciello  2026-12-28  394  	}
6ee738610f41b59 Ben Skeggs         2009-12-11  395  
6d757753cef8d52 Lyude Paul         2018-09-06  396  	nouveau_connector(connector)->backlight = bl;
0085d945e764506 Mario Limonciello  2026-12-28  397  	if (bl->dev) {
6eca310e8924ab9 Lyude Paul         2021-05-14  398  		if (!bl->dev->props.brightness)
6eca310e8924ab9 Lyude Paul         2021-05-14  399  			bl->dev->props.brightness =
6eca310e8924ab9 Lyude Paul         2021-05-14  400  				bl->dev->ops->get_brightness(bl->dev);
6d757753cef8d52 Lyude Paul         2018-09-06  401  		backlight_update_status(bl->dev);
0085d945e764506 Mario Limonciello  2026-12-28  402  	}
e15e4c13e5b77e8 Lyude Paul         2018-09-06  403  
6ee738610f41b59 Ben Skeggs         2009-12-11  404  	return 0;
6d757753cef8d52 Lyude Paul         2018-09-06  405  
6d757753cef8d52 Lyude Paul         2018-09-06  406  fail_alloc:
6d757753cef8d52 Lyude Paul         2018-09-06  407  	kfree(bl);
c053383813fd172 Hans de Goede      2022-04-30  408  	/*
c053383813fd172 Hans de Goede      2022-04-30  409  	 * If we get here we have an internal panel, but no nv_backlight,
c053383813fd172 Hans de Goede      2022-04-30  410  	 * try registering an ACPI video backlight device instead.
c053383813fd172 Hans de Goede      2022-04-30  411  	 */
c053383813fd172 Hans de Goede      2022-04-30  412  	if (ret == 0)
c053383813fd172 Hans de Goede      2022-04-30  413  		nouveau_acpi_video_register_backlight();
c053383813fd172 Hans de Goede      2022-04-30  414  
6d757753cef8d52 Lyude Paul         2018-09-06  415  	return ret;
6ee738610f41b59 Ben Skeggs         2009-12-11  416  }
6ee738610f41b59 Ben Skeggs         2009-12-11  417  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
