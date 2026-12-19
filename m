Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797668064;
	b=leaQz2IKh8Fg/z6apJP6o0tQy1ONCodOSuAYEKm5xb0YbVYSintDWSHNB7+hCwo8QCW9
	 B2HJf96cnd/Y6pBmH19TAQAM6IP4ZU9P/xV0SkEVpzwVgmFBblIMUUMiZ9y4jXVOmFwuE
	 B1KqrMBqlwbTCYE1RGJztp8u94/5lrrxHjZtQmVznNhWhCkXrBFrzhb+ve+xzic5SEHMJ
	 ySzAdJOx6zVlkx0sdy0QOD0WCRRp86HC9BINOMsIqkDiQhV0gV2p3Ou5Uv8kS+qwnH4iE
	 etWydpETiY1svosGlQNI8Uh6HCbqNYmFLfBbnoZzPAPw6dgjd5EgLD6BrHavvt9iAzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797668064;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=jlJOQIHId1O+445GVILwPgb78CmfnbkZANwiqIKCm0o=;
	b=s7VA66EhNbx8mGC2cNGva4b6YJ9V9B39R8/UQcdAB3NEEBJGRa6gGf93r8Jtv+NGJwrj
	 QONAfpZkoriIGgHPNv95MfsHLZgBbSdNXgdAsq+S1kMStYssA1dQMSAgbQbIbvfpjrTvL
	 +BEp8KdRHYraAGmbak6Hk8Tj0KeJ4xaErgpQGCxpRbTD028cGXGwmsStidA6Fsdy/ZB6J
	 XPb2CE8t03JhL8ExDZn/0hD2CLYAake9ZQR+3ErF7SIUoNDn8R91LJowoDI+blSW7TbHR
	 xm2+wUrPVpcocu3YjxiefBJeS4So1BP2rc+QQw6KnvDlzRh/sm1Z8JupHWb1ON5NRiA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HOTCY9Ko;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3DF22606A32F
	for <oe-kbuild@lists.linux.dev>; Sat, 19 Dec 2026 08:14:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3DF22606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HOTCY9Ko
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797668063; x=1829204063;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=jlJOQIHId1O+445GVILwPgb78CmfnbkZANwiqIKCm0o=;
  b=HOTCY9KoSGLLqFxM2aC39WSHuUV+TAOZUXe08cQo3Fc4xLJQHxuAvGAU
   ZoYnsXOcc5JwPd07WciuW2apcnRYLYfhPsqJA73OUZVtGEpCRT9u+eW0/
   21twvBCikTqFVgFkVogXP33iFYmGTwHEL943QAaEcgVl6elAAyid733Js
   v/1H94zmHvB/iC2nYJYgMw4PE8CJTuY1eqvH7MbSj40n52xd3029R3792
   zOwXaJ4NMmgCJboMI7L91rKDszN80Yy893ggORsZFs5oKCpPsxT4+ulDw
   +ARf1iiFO77UVVjMgWomGqfj2sVeV015DwSHgpZ/BTub4yfdHzrmGHw83
   g==;
X-CSE-ConnectionGUID: 3DiGc6wGQNWcd71MK0aV/w==
X-CSE-MsgGUID: 2Z+okMK1TQKWWt0cCj/5sg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6708026"
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="6708026"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 19 Dec 2026 00:14:22 -0800
X-CSE-ConnectionGUID: ICqe++SVTEakVDB7Z6w7mQ==
X-CSE-MsgGUID: +fSJzMoRSLW3dyEIeLEcmA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,115,1794902400"; 
   d="scan'208";a="17941598"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 19 Dec 2026 00:14:20 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xepa6-000000004th-0plj;
	Sat, 19 Dec 2026 08:14:18 +0000
Date: Sat, 19 Dec 2026 09:13:51 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH 4/4] drm/nouveau: make open/ioctl not always wake card up.
Message-ID: <20261219090542.Ro0tHR43-lkp@intel.com>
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

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261215-nouveau-no-wake-v1-4-f498cc90a688@redhat.com>
References: <20261215-nouveau-no-wake-v1-4-f498cc90a688@redhat.com>
TO: Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>
TO: Lyude Paul <lyude.paul@maintainer.cc>
TO: Danilo Krummrich <dakr@kernel.org>
TO: David Airlie <airlied@gmail.com>
CC: dri-devel@lists.freedesktop.org
CC: nouveau@lists.freedesktop.org
CC: Dave Airlie <airlied@redhat.com>

Hi Dave,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 0c2bc7e77f8a46125d6da37a048612fe7dd4be24]

url:    https://github.com/intel-lab-lkp/linux/commits/Dave-Airlie-via-B4-Relay/drm-nouveau-fifo-add-nvkm_fifo_engine_sclass_get/20261215-161356
base:   0c2bc7e77f8a46125d6da37a048612fe7dd4be24
patch link:    https://lore.kernel.org/r/20261215-nouveau-no-wake-v1-4-f498cc90a688%40redhat.com
patch subject: [PATCH 4/4] drm/nouveau: make open/ioctl not always wake card up.
:::::: branch date: 4 days ago
:::::: commit date: 4 days ago
config: arm64-randconfig-2200-20261218 (https://download.01.org/0day-ci/archive/20261219/20261219090542.Ro0tHR43-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 11.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261219090542.Ro0tHR43-lkp@intel.com/

smatch warnings:
drivers/gpu/drm/nouveau/nouveau_abi16.c:392 nouveau_abi16_ioctl_channel_alloc() warn: variable dereferenced before check 'abi16' (see line 386)
drivers/gpu/drm/nouveau/nouveau_exec.c:362 nouveau_exec_ioctl_exec() warn: variable dereferenced before check 'abi16' (see line 355)
drivers/gpu/drm/nouveau/nouveau_gem.c:772 nouveau_gem_ioctl_pushbuf() warn: variable dereferenced before check 'abi16' (see line 759)

vim +/abi16 +392 drivers/gpu/drm/nouveau/nouveau_abi16.c

196b2b95fec447 Mel Henning      2026-02-19  379  
2a259a3d84c440 Ben Skeggs       2012-05-08  380  int
2a259a3d84c440 Ben Skeggs       2012-05-08  381  nouveau_abi16_ioctl_channel_alloc(ABI16_IOCTL_ARGS)
2a259a3d84c440 Ben Skeggs       2012-05-08  382  {
2a259a3d84c440 Ben Skeggs       2012-05-08  383  	struct drm_nouveau_channel_alloc *init = data;
ebb945a94bba2c Ben Skeggs       2012-07-20  384  	struct nouveau_drm *drm = nouveau_drm(dev);
09433f24e6e16e Ben Skeggs       2015-11-03  385  	struct nouveau_abi16 *abi16 = nouveau_abi16_get(file_priv);
20e35759c5c223 Dave Airlie      2026-12-15 @386  	struct nouveau_cli *cli = abi16->cli;
ebb945a94bba2c Ben Skeggs       2012-07-20  387  	struct nouveau_abi16_chan *chan;
d075d99ef73bbe Ben Skeggs       2024-07-26  388  	struct nvif_device *device = &cli->device;
6de125383a5cce Ben Skeggs       2022-06-01  389  	u64 engine, runm;
2a259a3d84c440 Ben Skeggs       2012-05-08  390  	int ret;
2a259a3d84c440 Ben Skeggs       2012-05-08  391  
ebb945a94bba2c Ben Skeggs       2012-07-20 @392  	if (unlikely(!abi16))
ebb945a94bba2c Ben Skeggs       2012-07-20  393  		return -ENOMEM;
bf7e438bcaff4b Marcin Slusarz   2012-11-11  394  
bf7e438bcaff4b Marcin Slusarz   2012-11-11  395  	if (!drm->channel)
bf7e438bcaff4b Marcin Slusarz   2012-11-11  396  		return nouveau_abi16_put(abi16, -ENODEV);
bf7e438bcaff4b Marcin Slusarz   2012-11-11  397  
b88baab828713c Danilo Krummrich 2023-08-04  398  	/* If uvmm wasn't initialized until now disable it completely to prevent
b88baab828713c Danilo Krummrich 2023-08-04  399  	 * userspace from mixing up UAPIs.
b88baab828713c Danilo Krummrich 2023-08-04  400  	 *
b88baab828713c Danilo Krummrich 2023-08-04  401  	 * The client lock is already acquired by nouveau_abi16_get().
b88baab828713c Danilo Krummrich 2023-08-04  402  	 */
b88baab828713c Danilo Krummrich 2023-08-04  403  	__nouveau_cli_disable_uvmm_noinit(cli);
b88baab828713c Danilo Krummrich 2023-08-04  404  
6de125383a5cce Ben Skeggs       2022-06-01  405  	engine = NV_DEVICE_HOST_RUNLIST_ENGINES_GR;
ebb945a94bba2c Ben Skeggs       2012-07-20  406  
4946980099c617 Ben Skeggs       2012-11-22  407  	/* hack to allow channel engine type specification on kepler */
967e7bde8739fe Ben Skeggs       2014-08-10  408  	if (device->info.family >= NV_DEVICE_INFO_V0_KEPLER) {
a7cf01809bf23b Ben Skeggs       2018-05-08  409  		if (init->fb_ctxdma_handle == ~0) {
a7cf01809bf23b Ben Skeggs       2018-05-08  410  			switch (init->tt_ctxdma_handle) {
460be1d527a8e2 Karol Herbst     2024-03-05  411  			case NOUVEAU_FIFO_ENGINE_GR:
460be1d527a8e2 Karol Herbst     2024-03-05  412  				engine = NV_DEVICE_HOST_RUNLIST_ENGINES_GR;
460be1d527a8e2 Karol Herbst     2024-03-05  413  				break;
460be1d527a8e2 Karol Herbst     2024-03-05  414  			case NOUVEAU_FIFO_ENGINE_VP:
460be1d527a8e2 Karol Herbst     2024-03-05  415  				engine = NV_DEVICE_HOST_RUNLIST_ENGINES_MSPDEC;
460be1d527a8e2 Karol Herbst     2024-03-05  416  				break;
460be1d527a8e2 Karol Herbst     2024-03-05  417  			case NOUVEAU_FIFO_ENGINE_PPP:
460be1d527a8e2 Karol Herbst     2024-03-05  418  				engine = NV_DEVICE_HOST_RUNLIST_ENGINES_MSPPP;
460be1d527a8e2 Karol Herbst     2024-03-05  419  				break;
460be1d527a8e2 Karol Herbst     2024-03-05  420  			case NOUVEAU_FIFO_ENGINE_BSP:
460be1d527a8e2 Karol Herbst     2024-03-05  421  				engine = NV_DEVICE_HOST_RUNLIST_ENGINES_MSVLD;
460be1d527a8e2 Karol Herbst     2024-03-05  422  				break;
460be1d527a8e2 Karol Herbst     2024-03-05  423  			case NOUVEAU_FIFO_ENGINE_CE:
460be1d527a8e2 Karol Herbst     2024-03-05  424  				engine = NV_DEVICE_HOST_RUNLIST_ENGINES_CE;
460be1d527a8e2 Karol Herbst     2024-03-05  425  				break;
15dcf7609fc04b Dave Airlie      2026-07-25  426  			case NOUVEAU_FIFO_ENGINE_NVDEC:
15dcf7609fc04b Dave Airlie      2026-07-25  427  				engine = NV_DEVICE_HOST_RUNLIST_ENGINES_NVDEC;
15dcf7609fc04b Dave Airlie      2026-07-25  428  				break;
a7cf01809bf23b Ben Skeggs       2018-05-08  429  			default:
a7cf01809bf23b Ben Skeggs       2018-05-08  430  				return nouveau_abi16_put(abi16, -ENOSYS);
a7cf01809bf23b Ben Skeggs       2018-05-08  431  			}
6de125383a5cce Ben Skeggs       2022-06-01  432  
6de125383a5cce Ben Skeggs       2022-06-01  433  			init->fb_ctxdma_handle = 0;
6de125383a5cce Ben Skeggs       2022-06-01  434  			init->tt_ctxdma_handle = 0;
6de125383a5cce Ben Skeggs       2022-06-01  435  		}
1f5ff7f52bd7a6 Ben Skeggs       2016-03-11  436  	}
4946980099c617 Ben Skeggs       2012-11-22  437  
f8fabd31fabaa3 Ben Skeggs       2021-02-08  438  	if (engine != NV_DEVICE_HOST_RUNLIST_ENGINES_CE)
6de125383a5cce Ben Skeggs       2022-06-01  439  		runm = nvif_fifo_runlist(device, engine);
a7cf01809bf23b Ben Skeggs       2018-05-08  440  	else
6de125383a5cce Ben Skeggs       2022-06-01  441  		runm = nvif_fifo_runlist_ce(device);
4946980099c617 Ben Skeggs       2012-11-22  442  
6de125383a5cce Ben Skeggs       2022-06-01  443  	if (!runm || init->fb_ctxdma_handle == ~0 || init->tt_ctxdma_handle == ~0)
4946980099c617 Ben Skeggs       2012-11-22  444  		return nouveau_abi16_put(abi16, -EINVAL);
4946980099c617 Ben Skeggs       2012-11-22  445  
20e35759c5c223 Dave Airlie      2026-12-15  446  	ret = uvmm_check_and_init(cli);
20e35759c5c223 Dave Airlie      2026-12-15  447  	if (ret)
20e35759c5c223 Dave Airlie      2026-12-15  448  		return nouveau_abi16_put(abi16, ret);
20e35759c5c223 Dave Airlie      2026-12-15  449  
ebb945a94bba2c Ben Skeggs       2012-07-20  450  	/* allocate "abi16 channel" data and make up a handle for it */
bf4afc53b77aea Linus Torvalds   2026-02-21  451  	chan = kzalloc_obj(*chan);
ebb945a94bba2c Ben Skeggs       2012-07-20  452  	if (!chan)
ebb945a94bba2c Ben Skeggs       2012-07-20  453  		return nouveau_abi16_put(abi16, -ENOMEM);
ebb945a94bba2c Ben Skeggs       2012-07-20  454  
ebb945a94bba2c Ben Skeggs       2012-07-20  455  	INIT_LIST_HEAD(&chan->notifiers);
ebb945a94bba2c Ben Skeggs       2012-07-20  456  	list_add(&chan->head, &abi16->channels);
ebb945a94bba2c Ben Skeggs       2012-07-20  457  
ebb945a94bba2c Ben Skeggs       2012-07-20  458  	/* create channel object and initialise dma and fence management */
5cca41ac70e587 Ben Skeggs       2024-07-26  459  	ret = nouveau_channel_new(cli, false, runm, init->fb_ctxdma_handle,
6de125383a5cce Ben Skeggs       2022-06-01  460  				  init->tt_ctxdma_handle, &chan->chan);
2a259a3d84c440 Ben Skeggs       2012-05-08  461  	if (ret)
ebb945a94bba2c Ben Skeggs       2012-07-20  462  		goto done;
2a259a3d84c440 Ben Skeggs       2012-05-08  463  
a1d8700d906444 Danilo Krummrich 2024-02-02  464  	/* If we're not using the VM_BIND uAPI, we don't need a scheduler.
a1d8700d906444 Danilo Krummrich 2024-02-02  465  	 *
a1d8700d906444 Danilo Krummrich 2024-02-02  466  	 * The client lock is already acquired by nouveau_abi16_get().
a1d8700d906444 Danilo Krummrich 2024-02-02  467  	 */
a1d8700d906444 Danilo Krummrich 2024-02-02  468  	if (nouveau_cli_uvmm(cli)) {
9a0c32d698c1d0 Danilo Krummrich 2024-02-02  469  		ret = nouveau_sched_create(&chan->sched, drm, drm->sched_wq,
d1fb887a08d8a2 Ben Skeggs       2024-06-19  470  					   chan->chan->chan.gpfifo.max);
b88baab828713c Danilo Krummrich 2023-08-04  471  		if (ret)
b88baab828713c Danilo Krummrich 2023-08-04  472  			goto done;
a1d8700d906444 Danilo Krummrich 2024-02-02  473  	}
b88baab828713c Danilo Krummrich 2023-08-04  474  
fcf3f91c34105c Ben Skeggs       2015-09-04  475  	init->channel = chan->chan->chid;
fcf3f91c34105c Ben Skeggs       2015-09-04  476  
967e7bde8739fe Ben Skeggs       2014-08-10  477  	if (device->info.family >= NV_DEVICE_INFO_V0_TESLA)
2a259a3d84c440 Ben Skeggs       2012-05-08  478  		init->pushbuf_domains = NOUVEAU_GEM_DOMAIN_VRAM |
2a259a3d84c440 Ben Skeggs       2012-05-08  479  					NOUVEAU_GEM_DOMAIN_GART;
ebb945a94bba2c Ben Skeggs       2012-07-20  480  	else
d3116756a710e3 Christian König  2021-04-12  481  	if (chan->chan->push.buffer->bo.resource->mem_type == TTM_PL_VRAM)
2a259a3d84c440 Ben Skeggs       2012-05-08  482  		init->pushbuf_domains = NOUVEAU_GEM_DOMAIN_VRAM;
2a259a3d84c440 Ben Skeggs       2012-05-08  483  	else
2a259a3d84c440 Ben Skeggs       2012-05-08  484  		init->pushbuf_domains = NOUVEAU_GEM_DOMAIN_GART;
2a259a3d84c440 Ben Skeggs       2012-05-08  485  
967e7bde8739fe Ben Skeggs       2014-08-10  486  	if (device->info.family < NV_DEVICE_INFO_V0_CELSIUS) {
2a259a3d84c440 Ben Skeggs       2012-05-08  487  		init->subchan[0].handle = 0x00000000;
2a259a3d84c440 Ben Skeggs       2012-05-08  488  		init->subchan[0].grclass = 0x0000;
f45f55c4bbf8a9 Ben Skeggs       2014-08-10  489  		init->subchan[1].handle = chan->chan->nvsw.handle;
ebb945a94bba2c Ben Skeggs       2012-07-20  490  		init->subchan[1].grclass = 0x506e;
2a259a3d84c440 Ben Skeggs       2012-05-08  491  		init->nr_subchan = 2;
2a259a3d84c440 Ben Skeggs       2012-05-08  492  	}
2a259a3d84c440 Ben Skeggs       2012-05-08  493  
40184ece92ebc5 Ben Skeggs       2022-06-01  494  	/* Workaround "nvc0" gallium driver using classes it doesn't allocate on
40184ece92ebc5 Ben Skeggs       2022-06-01  495  	 * Kepler and above.  NVKM no longer always sets CE_CTX_VALID as part of
40184ece92ebc5 Ben Skeggs       2022-06-01  496  	 * channel init, now we know what that stuff actually is.
40184ece92ebc5 Ben Skeggs       2022-06-01  497  	 *
40184ece92ebc5 Ben Skeggs       2022-06-01  498  	 * Doesn't matter for Kepler/Pascal, CE context stored in NV_RAMIN.
40184ece92ebc5 Ben Skeggs       2022-06-01  499  	 *
40184ece92ebc5 Ben Skeggs       2022-06-01  500  	 * Userspace was fixed prior to adding Ampere support.
40184ece92ebc5 Ben Skeggs       2022-06-01  501  	 */
40184ece92ebc5 Ben Skeggs       2022-06-01  502  	switch (device->info.family) {
40184ece92ebc5 Ben Skeggs       2022-06-01  503  	case NV_DEVICE_INFO_V0_VOLTA:
40184ece92ebc5 Ben Skeggs       2022-06-01  504  		ret = nvif_object_ctor(&chan->chan->user, "abi16CeWar", 0, VOLTA_DMA_COPY_A,
40184ece92ebc5 Ben Skeggs       2022-06-01  505  				       NULL, 0, &chan->ce);
40184ece92ebc5 Ben Skeggs       2022-06-01  506  		if (ret)
40184ece92ebc5 Ben Skeggs       2022-06-01  507  			goto done;
40184ece92ebc5 Ben Skeggs       2022-06-01  508  		break;
40184ece92ebc5 Ben Skeggs       2022-06-01  509  	case NV_DEVICE_INFO_V0_TURING:
6ccf996a0dec18 Mary Guillemard  2026-10-07  510  		if (engine == NV_DEVICE_HOST_RUNLIST_ENGINES_GR) {
15dcf7609fc04b Dave Airlie      2026-07-25  511  			ret = nvif_object_ctor(&chan->chan->user, "abi16CeWar",
15dcf7609fc04b Dave Airlie      2026-07-25  512  					       0, TURING_DMA_COPY_A, NULL, 0,
15dcf7609fc04b Dave Airlie      2026-07-25  513  					       &chan->ce);
40184ece92ebc5 Ben Skeggs       2022-06-01  514  			if (ret)
40184ece92ebc5 Ben Skeggs       2022-06-01  515  				goto done;
15dcf7609fc04b Dave Airlie      2026-07-25  516  		}
40184ece92ebc5 Ben Skeggs       2022-06-01  517  		break;
40184ece92ebc5 Ben Skeggs       2022-06-01  518  	default:
40184ece92ebc5 Ben Skeggs       2022-06-01  519  		break;
40184ece92ebc5 Ben Skeggs       2022-06-01  520  	}
40184ece92ebc5 Ben Skeggs       2022-06-01  521  
2a259a3d84c440 Ben Skeggs       2012-05-08  522  	/* Named memory object area */
fc1b0a02ad4f46 Ben Skeggs       2016-05-24  523  	ret = nouveau_gem_new(cli, PAGE_SIZE, 0, NOUVEAU_GEM_DOMAIN_GART,
ebb945a94bba2c Ben Skeggs       2012-07-20  524  			      0, 0, &chan->ntfy);
ebb945a94bba2c Ben Skeggs       2012-07-20  525  	if (ret == 0)
81b615798e9459 Christian König  2020-09-08  526  		ret = nouveau_bo_pin(chan->ntfy, NOUVEAU_GEM_DOMAIN_GART,
81b615798e9459 Christian König  2020-09-08  527  				     false);
ebb945a94bba2c Ben Skeggs       2012-07-20  528  	if (ret)
ebb945a94bba2c Ben Skeggs       2012-07-20  529  		goto done;
ebb945a94bba2c Ben Skeggs       2012-07-20  530  
967e7bde8739fe Ben Skeggs       2014-08-10  531  	if (device->info.family >= NV_DEVICE_INFO_V0_TESLA) {
bfe91afaca5925 Ben Skeggs       2019-02-19  532  		ret = nouveau_vma_new(chan->ntfy, chan->chan->vmm,
bfe91afaca5925 Ben Skeggs       2019-02-19  533  				      &chan->ntfy_vma);
ebb945a94bba2c Ben Skeggs       2012-07-20  534  		if (ret)
ebb945a94bba2c Ben Skeggs       2012-07-20  535  			goto done;
ebb945a94bba2c Ben Skeggs       2012-07-20  536  	}
ebb945a94bba2c Ben Skeggs       2012-07-20  537  
f8659be8addd73 Gerd Hoffmann    2019-08-05  538  	ret = drm_gem_handle_create(file_priv, &chan->ntfy->bo.base,
2a259a3d84c440 Ben Skeggs       2012-05-08  539  				    &init->notifier_handle);
ebb945a94bba2c Ben Skeggs       2012-07-20  540  	if (ret)
ebb945a94bba2c Ben Skeggs       2012-07-20  541  		goto done;
2a259a3d84c440 Ben Skeggs       2012-05-08  542  
4d058fab63f79e Ben Skeggs       2017-11-01  543  	ret = nvkm_mm_init(&chan->heap, 0, 0, PAGE_SIZE, 1);
ebb945a94bba2c Ben Skeggs       2012-07-20  544  done:
ebb945a94bba2c Ben Skeggs       2012-07-20  545  	if (ret)
ebb945a94bba2c Ben Skeggs       2012-07-20  546  		nouveau_abi16_chan_fini(abi16, chan);
ebb945a94bba2c Ben Skeggs       2012-07-20  547  	return nouveau_abi16_put(abi16, ret);
2a259a3d84c440 Ben Skeggs       2012-05-08  548  }
2a259a3d84c440 Ben Skeggs       2012-05-08  549  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
