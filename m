Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796897026;
	b=ZWv3+3q2TmORFM56cALC0Fn6AIYfemAO5a52g6ExfDzdGOzaqbSE2HicoxZ0gXZjEAqp
	 38QAz1W4Y+a8Nm7I7vjg4QnENp86KonOpUeyA6NuDZmlS5O1tMiOmoXUhwe6iyWi4stgi
	 eWj2ojP4YnhJ3UGoC3Ecq71BuYTtae6gPds9wI0WcfCwarnRKeX6ukiw5uOM32T/CGjOo
	 MBLLQTZ5gIJHpneL6teLYQuDZd27VWhkX8dUVREvbc1ECH714nHIQy/Ki6+aBRM14VZkP
	 rwIC9SnuGYxGfJHjcHbzIfYeVbFFauXza7ZWsT5CSzlPEHTxL4CbQmKhqWZi2onMnfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796897026;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=ETj28Bn1FbqEH2+/PvsJVUuGTfZ+jFnXKjXmq/mjcrM=;
	b=h/lS0AQkIg7Qjxn6vuFR4gNwzS9nz9qP6h1GNQ2ptoYcL/ItUaGjTAGxzlETDnFaGata
	 wx828fIiisED+LH0CTh561gfJRTLXxCMKIbyK+4JHDIc2dY8ybkwUDD2MTpM6+nKluGly
	 asrYeMZnOqA//97WIontzSHNVhNaLqdm02EQ8tRHpjOJ9ytrbBklb4lZlPD3+YXRhi0IM
	 OEAcGb+T9i4jPlu9hVV5zoPM16Go2uJYZyZDnIAfx7tgJ8j1hh6DxfkJpXM5CFGCWaIIO
	 5WA/JML48AcHw8ypt5sriiRVCzZL2VGyxvY0S+x93k9YdUSUlzNjaSv+Vd05XXZJIzQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=neyI16Ik;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BB6DD606C24E
	for <oe-kbuild@lists.linux.dev>; Thu, 10 Dec 2026 10:03:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BB6DD606C24E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=neyI16Ik
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796897004; x=1828433004;
  h=date:from:to:cc:subject:message-id;
  bh=ETj28Bn1FbqEH2+/PvsJVUuGTfZ+jFnXKjXmq/mjcrM=;
  b=neyI16Ike+VR0gqdqluo+whZJsqIictEAtsPMSo2sOOaMmrONRy89dwP
   aWDEiNcJQFgUixdkrrLERejxj0hntgzug19A1o8/zrCRdxd24p/KEheKm
   axzyolZxh6DW/kqsT+z5Rm8b9pdGq60g0UHB0+lLBv/WKVTIwHXURgXnE
   AGMx9rVAbnTF0x7eU20nVQIgMtXPLObuSzfHTI4KUNwg0ueMCTD10AWf/
   4JoNtaxxkOWj5LVgsCQmQ92h/5StFHBEd3rA8xJBuNYxp4ky0Jg8ndaoY
   a9yhRF7W2u3kgdxDSkzMjFAjy9eL8YKS+CBbTQ97DNQGC7XWR9yvRLg+H
   g==;
X-CSE-ConnectionGUID: yl4s7or1QbejxD+3WlmJEQ==
X-CSE-MsgGUID: MruZB/z4QeeNqOJ/Gyuh5Q==
X-IronPort-AV: E=McAfee;i="6800,10657,11991"; a="5832180"
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="5832180"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 10 Dec 2026 02:03:24 -0800
X-CSE-ConnectionGUID: /pf1Ku7URFy+U9dlMqvxrQ==
X-CSE-MsgGUID: zU6/3x74QFOOuNPs19P89w==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,89,1794902400"; 
   d="scan'208";a="15560860"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 10 Dec 2026 02:03:24 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xbazh-000000001Vb-1Etu;
	Thu, 10 Dec 2026 10:03:21 +0000
Date: Thu, 10 Dec 2026 11:02:34 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [linux-next:master 17876/19187]
 drivers/gpu/drm/meson/meson_crtc.c:186 meson_g12a_crtc_atomic_disable() warn:
 mixing irqsave and irq
Message-ID: <20261210105821.u7lNwd3b-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Guillaume La Roque <glaroque@baylibre.com>
CC: Neil Armstrong <neil.armstrong@linaro.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   15908e5a31434d8e401f705a065ad534c8a6b22a
commit: 28eb538a479aa18706aa7e773a143615c934dce8 [17876/19187] drm/meson: serialize OSD state updates with the IRQ
:::::: branch date: 17 hours ago
:::::: commit date: 2 days ago
config: nios2-randconfig-2200-20261210 (https://download.01.org/0day-ci/archive/20261210/20261210105821.u7lNwd3b-lkp@intel.com/config)
compiler: nios2-linux-gcc (GCC) 11.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261210105821.u7lNwd3b-lkp@intel.com/

smatch warnings:
drivers/gpu/drm/meson/meson_crtc.c:186 meson_g12a_crtc_atomic_disable() warn: mixing irqsave and irq
drivers/gpu/drm/meson/meson_crtc.c:219 meson_crtc_atomic_disable() warn: mixing irqsave and irq

vim +186 drivers/gpu/drm/meson/meson_crtc.c

81033b5f59b47d7 Guillaume La Roque 2026-12-07  165  
68679d41a3d6d7e Neil Armstrong     2019-03-25  166  static void meson_g12a_crtc_atomic_disable(struct drm_crtc *crtc,
5164f7e7ff8ec7d Maxime Ripard      2026-04-27  167  					   struct drm_atomic_commit *state)
68679d41a3d6d7e Neil Armstrong     2019-03-25  168  {
68679d41a3d6d7e Neil Armstrong     2019-03-25  169  	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
68679d41a3d6d7e Neil Armstrong     2019-03-25  170  	struct meson_drm *priv = meson_crtc->priv;
28eb538a479aa18 Guillaume La Roque 2026-12-07  171  	unsigned long flags;
68679d41a3d6d7e Neil Armstrong     2019-03-25  172  
68679d41a3d6d7e Neil Armstrong     2019-03-25  173  	DRM_DEBUG_DRIVER("\n");
68679d41a3d6d7e Neil Armstrong     2019-03-25  174  
68679d41a3d6d7e Neil Armstrong     2019-03-25  175  	drm_crtc_vblank_off(crtc);
68679d41a3d6d7e Neil Armstrong     2019-03-25  176  
28eb538a479aa18 Guillaume La Roque 2026-12-07  177  	spin_lock_irqsave(&priv->drm->event_lock, flags);
f73d19c83a67eda Guillaume La Roque 2026-12-07  178  	priv->viu.osd[0].enabled = false;
f73d19c83a67eda Guillaume La Roque 2026-12-07  179  	priv->viu.osd[0].commit = false;
28eb538a479aa18 Guillaume La Roque 2026-12-07  180  	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
68679d41a3d6d7e Neil Armstrong     2019-03-25  181  
68679d41a3d6d7e Neil Armstrong     2019-03-25  182  	priv->viu.vd1_enabled = false;
68679d41a3d6d7e Neil Armstrong     2019-03-25  183  	priv->viu.vd1_commit = false;
68679d41a3d6d7e Neil Armstrong     2019-03-25  184  
68679d41a3d6d7e Neil Armstrong     2019-03-25  185  	if (crtc->state->event && !crtc->state->active) {
68679d41a3d6d7e Neil Armstrong     2019-03-25 @186  		spin_lock_irq(&crtc->dev->event_lock);
68679d41a3d6d7e Neil Armstrong     2019-03-25  187  		drm_crtc_send_vblank_event(crtc, crtc->state->event);
68679d41a3d6d7e Neil Armstrong     2019-03-25  188  		spin_unlock_irq(&crtc->dev->event_lock);
68679d41a3d6d7e Neil Armstrong     2019-03-25  189  
68679d41a3d6d7e Neil Armstrong     2019-03-25  190  		crtc->state->event = NULL;
68679d41a3d6d7e Neil Armstrong     2019-03-25  191  	}
68679d41a3d6d7e Neil Armstrong     2019-03-25  192  }
68679d41a3d6d7e Neil Armstrong     2019-03-25  193  
64581714b58bc3e Laurent Pinchart   2017-06-30  194  static void meson_crtc_atomic_disable(struct drm_crtc *crtc,
5164f7e7ff8ec7d Maxime Ripard      2026-04-27  195  				      struct drm_atomic_commit *state)
bbbe775ec5b5dac Neil Armstrong     2016-11-10  196  {
bbbe775ec5b5dac Neil Armstrong     2016-11-10  197  	struct meson_crtc *meson_crtc = to_meson_crtc(crtc);
bbbe775ec5b5dac Neil Armstrong     2016-11-10  198  	struct meson_drm *priv = meson_crtc->priv;
28eb538a479aa18 Guillaume La Roque 2026-12-07  199  	unsigned long flags;
bbbe775ec5b5dac Neil Armstrong     2016-11-10  200  
f9a2348196d1ab9 Neil Armstrong     2018-11-06  201  	DRM_DEBUG_DRIVER("\n");
f9a2348196d1ab9 Neil Armstrong     2018-11-06  202  
2bcd3ecab773f73 Neil Armstrong     2018-11-22  203  	drm_crtc_vblank_off(crtc);
2bcd3ecab773f73 Neil Armstrong     2018-11-22  204  
28eb538a479aa18 Guillaume La Roque 2026-12-07  205  	spin_lock_irqsave(&priv->drm->event_lock, flags);
f73d19c83a67eda Guillaume La Roque 2026-12-07  206  	priv->viu.osd[0].enabled = false;
f73d19c83a67eda Guillaume La Roque 2026-12-07  207  	priv->viu.osd[0].commit = false;
bbbe775ec5b5dac Neil Armstrong     2016-11-10  208  
f9a2348196d1ab9 Neil Armstrong     2018-11-06  209  	priv->viu.vd1_enabled = false;
f9a2348196d1ab9 Neil Armstrong     2018-11-06  210  	priv->viu.vd1_commit = false;
f9a2348196d1ab9 Neil Armstrong     2018-11-06  211  
bbbe775ec5b5dac Neil Armstrong     2016-11-10  212  	/* Disable VPP Postblend */
f9a2348196d1ab9 Neil Armstrong     2018-11-06  213  	writel_bits_relaxed(VPP_OSD1_POSTBLEND | VPP_VD1_POSTBLEND |
f9a2348196d1ab9 Neil Armstrong     2018-11-06  214  			    VPP_VD1_PREBLEND | VPP_POSTBLEND_ENABLE, 0,
bbbe775ec5b5dac Neil Armstrong     2016-11-10  215  			    priv->io_base + _REG(VPP_MISC));
28eb538a479aa18 Guillaume La Roque 2026-12-07  216  	spin_unlock_irqrestore(&priv->drm->event_lock, flags);
bbbe775ec5b5dac Neil Armstrong     2016-11-10  217  
bbbe775ec5b5dac Neil Armstrong     2016-11-10  218  	if (crtc->state->event && !crtc->state->active) {
bbbe775ec5b5dac Neil Armstrong     2016-11-10 @219  		spin_lock_irq(&crtc->dev->event_lock);
bbbe775ec5b5dac Neil Armstrong     2016-11-10  220  		drm_crtc_send_vblank_event(crtc, crtc->state->event);
bbbe775ec5b5dac Neil Armstrong     2016-11-10  221  		spin_unlock_irq(&crtc->dev->event_lock);
bbbe775ec5b5dac Neil Armstrong     2016-11-10  222  
bbbe775ec5b5dac Neil Armstrong     2016-11-10  223  		crtc->state->event = NULL;
bbbe775ec5b5dac Neil Armstrong     2016-11-10  224  	}
bbbe775ec5b5dac Neil Armstrong     2016-11-10  225  }
bbbe775ec5b5dac Neil Armstrong     2016-11-10  226  

:::::: The code at line 186 was first introduced by commit
:::::: 68679d41a3d6d7e55ed49b4e5688d1089de7c5a7 drm/meson: Add G12A support for plane handling in CRTC driver

:::::: TO: Neil Armstrong <narmstrong@baylibre.com>
:::::: CC: Neil Armstrong <narmstrong@baylibre.com>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
