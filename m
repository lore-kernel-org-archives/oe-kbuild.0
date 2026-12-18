Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797602023;
	b=mOoWBm3GfdAmQTvZk8OdZIgLB2E+nB4AHb0J4v3DTq/DKjzK7+RXbz5Z7EqYHOYhRsbS
	 EtVJaxFP6QwOJKV1z6MtWYpf3UQC/9RNTWTOAEEUHUSCDG6JK8wRex7L22RwzHuJWet5U
	 4dMWOj2AkGANP/+1U7srx8u1IJRNet0TxaKWJ/NYt5Irev6kfJHRfkhc48crQXZCZiMbS
	 FhSIJwsFSXt5aru7Aui2DCYg520fnKYm658mkXI4QuDP72Xs29OnGXNGQCJOvmI9Yc5ch
	 qH2M8HnaXLMdT6HZFf4RtCVN/G+p7eSKP81fXktihJgV57sZ91UbdfESsJNjRxdNkSw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797602023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=bL1I/hKzB8/NvrEXURvjhv1GKN7aR6dSdW8QMuP/8sY=;
	b=g9cR1EIS+VBcQJJKgJe8LtKwnxhDJStiEYh9RtOxrqvNLVNX4Z74ypVmF/8PClQ+gZSq
	 xuDAmdnLCiToDT5jhxw/9ZghAiAMBB6g/A64+f4Ywre6fdL8E6DmDWeoHvNHNefp/WMtU
	 Gp/uziwg2cUBfPxauuEEDhyuhF3gDosdD6809MLzcrYqv/aE1grd/Ux23OwuegPzwRk2A
	 UQ+Z0GBgAXMcZxAQ+OkLXbYxgti/eCh3zXLg94XmU5Gy8X9URFeLaAAVCo7KrS7B6aNuX
	 NuUfwF5LF1meRwq1OhAqMne0Dd27+sQmXDSq4fxEshogKxRlFHhbfUBzGDsEE7Fm3jg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XsOgbM8K;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04560606A336
	for <oe-kbuild@lists.linux.dev>; Fri, 18 Dec 2026 13:53:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04560606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=XsOgbM8K
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bd92ae9808so15707295e9.0
        for <oe-kbuild@lists.linux.dev>; Fri, 18 Dec 2026 05:53:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797602021; x=1798206821; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :message-id:subject:cc:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bL1I/hKzB8/NvrEXURvjhv1GKN7aR6dSdW8QMuP/8sY=;
        b=XsOgbM8Kt5B/8m2YIwVYEzWgYtNEBu5nLy8xj0l52Agn2We6dJx4Ww3S6bnwo7uTeK
         pUwXJig23AuIspWFq2r4ryYupzlu28wWDhZgGrZ4dj8GpOhWMOAI3EF+IXC0sr5HjNfE
         1Optp+m9JlarG0vROEkcvTszOpIVlQs1v8L6rhduYub4rmbaavrJrDKVAh5UK56eDfje
         6zEi8dCc0dxdYhbgxoehe9P9oN9iCAgWKRSghqjNuHJ8r0h4CqJiIeNdBzKiG+8kbCcU
         VphA4ITUb3d6ap6d7Qz0IFeyAri6okG+bD6EO4hZFpO55zyoBZf+bogtBQGvCWI3eeQf
         2Q2Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797602021; x=1798206821;
        h=in-reply-to:content-disposition:content-type:mime-version
         :message-id:subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=bL1I/hKzB8/NvrEXURvjhv1GKN7aR6dSdW8QMuP/8sY=;
        b=M/rnrgRSKU5BLmuvJHc8oMYePH2JFBWDYK3AzPBwM/AchsRWBvps7Cnmc9/XSJw+r8
         dwtCxkALYiRZOVRR8jGhugGSEb9yTjvSG+Nt1zyNVBPeHQ4zoLmXvYL9XaOtuMHZ+FQN
         LCaTH1aoe0XIddVSdwJcXz3dqMHu9I7L8C9gcNjJc721T9WVaX4+rsRBjfY8YEDQrbEL
         Q9h6MuMlEQMideA/H2bDLyv1TVNbW3ocQBVaY+Z5HIt/vZNiGK2K2ewu/74Aa1rlFNSp
         CoSGCWZ5oOLAzhHMXtOgJfyA3NmDOu+cyKwlOjgSAzQSt5AyUbw50UGW528iZm7GpW3+
         ppNA==
X-Gm-Message-State: AB4q+uEAixCoXGOfdNLGNw3RLCJd7X/JSbzi9BlIM6dUY+yQhpZKNJWu
	ey0m3fHYbsJu6gtQTrUhbtDOc8cgeQaMpZGOVKtd8cUEpsv5TDweaIrq1KwgyKT6UQvTVg==
X-Gm-Gg: AZFdTZdPbpRup4U7Emli0UXqeIpkS2M/Sl+MsUPF0eC7GQ/x3VFkchC4FZiduwLkrKL
	bKLOuNcat7UBBq3MBxVPSZDC2VzKuyFVfe8H0IuTvbiDt24axNoFzmMrGFyXSvdUS6PKvZCN0hs
	DdTuJCxJIlboZsTUiYqq6xEf/k4bILPzXC9Mr2gNsRkN+txyDonMXbJTViS9FioKxF6v7yp39tV
	dxe2ZaIJsQyKYedQIVQvoqB9Bqh26c3XHTWZZAuJcqf1hfcQfMPwzezNySflEOTIUzrsb0tmtsQ
	GNC9paBNSyMOtpHtgXEt67JYLBB6jW361pt6EpUmY/I1UdBFRv47rTxOWdFT2tkQsq0P72mmU+T
	j9xOE9UTezi72yrvf2fAPzH6vQC19/buP9K6bhz4Qvhiuspu0k79uvxs6OHhpT7GFr43Pukj4/6
	JVjAEYzulnfZw3rDvti81t+NLmrs1hPvsP5+AC7DixzaKZ1Fv8FTu2TsueltVaHO8ShjCU++NH5
	gjue/woBHlAuuTY1kTH5hDEV+o5vRS+Wax6p4bBRQlrguplLKhPogo9bceebdNz4X1KypXWlYdb
	5wz27+qn2i4xJbbJBhTQblmTQswaZ9PNmMyvuiwfiC/dSYf9pglIG8O73s87m7zqkVYmDy7aGoD
	J/7rqDINhXROe+Axk+PoqWRzEH34DbvJuE274LwDFPEkR7wfY204gtYwNr1Q++84fTt/jeT7bUd
	cM3S8RkhJH2b+wiA==
X-Received: by 2002:a05:600c:46cc:b0:4bc:3ac9:31f1 with SMTP id 5b1f17b1804b1-4bd9e139c9amr102549555e9.33.1797602021241;
        Fri, 18 Dec 2026 05:53:41 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea58396485sm20089114f8f.8.2026.12.18.05.53.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 05:53:40 -0800 (PST)
Date: Fri, 18 Dec 2026 16:53:36 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev,
	Dave Airlie via B4 Relay <devnull+airlied.redhat.com@kernel.org>,
	Lyude Paul <lyude.paul@maintainer.cc>,
	Danilo Krummrich <dakr@kernel.org>,
	David Airlie <airlied@gmail.com>
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev,
	dri-devel@lists.freedesktop.org, nouveau@lists.freedesktop.org,
	Dave Airlie <airlied@redhat.com>
Subject: Re: [PATCH 4/4] drm/nouveau: make open/ioctl not always wake card up.
Message-ID: <20261218142141.agMDx3i9-lkp@intel.com>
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
In-Reply-To: <20261215-nouveau-no-wake-v1-4-f498cc90a688@redhat.com>
Message-ID: <20261218135336.DiQJhSY5hokKFW9fP7aVS9uYf5w8MAvP2NioiP2-VCo@z>

Hi Dave,

kernel test robot noticed the following build warnings:

url:    https://github.com/intel-lab-lkp/linux/commits/Dave-Airlie-via-B4-Relay/drm-nouveau-fifo-add-nvkm_fifo_engine_sclass_get/20261215-161356
base:   0c2bc7e77f8a46125d6da37a048612fe7dd4be24
patch link:    https://lore.kernel.org/r/20261215-nouveau-no-wake-v1-4-f498cc90a688%40redhat.com
patch subject: [PATCH 4/4] drm/nouveau: make open/ioctl not always wake card up.
config: arm64-randconfig-2200-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218142141.agMDx3i9-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 11.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261218142141.agMDx3i9-lkp@intel.com/

smatch warnings:
drivers/gpu/drm/nouveau/nouveau_abi16.c:392 nouveau_abi16_ioctl_channel_alloc() warn: variable dereferenced before check 'abi16' (see line 386)
drivers/gpu/drm/nouveau/nouveau_exec.c:362 nouveau_exec_ioctl_exec() warn: variable dereferenced before check 'abi16' (see line 355)
drivers/gpu/drm/nouveau/nouveau_gem.c:772 nouveau_gem_ioctl_pushbuf() warn: variable dereferenced before check 'abi16' (see line 759)

vim +/abi16 +392 drivers/gpu/drm/nouveau/nouveau_abi16.c

2a259a3d84c440 Ben Skeggs       2012-05-08  380  int
2a259a3d84c440 Ben Skeggs       2012-05-08  381  nouveau_abi16_ioctl_channel_alloc(ABI16_IOCTL_ARGS)
2a259a3d84c440 Ben Skeggs       2012-05-08  382  {
2a259a3d84c440 Ben Skeggs       2012-05-08  383  	struct drm_nouveau_channel_alloc *init = data;
ebb945a94bba2c Ben Skeggs       2012-07-20  384  	struct nouveau_drm *drm = nouveau_drm(dev);
09433f24e6e16e Ben Skeggs       2015-11-03  385  	struct nouveau_abi16 *abi16 = nouveau_abi16_get(file_priv);
20e35759c5c223 Dave Airlie      2026-12-15 @386  	struct nouveau_cli *cli = abi16->cli;
                                                                                  ^^^^^^^^^^^
Patch adds a dereference

ebb945a94bba2c Ben Skeggs       2012-07-20  387  	struct nouveau_abi16_chan *chan;
d075d99ef73bbe Ben Skeggs       2024-07-26  388  	struct nvif_device *device = &cli->device;
6de125383a5cce Ben Skeggs       2022-06-01  389  	u64 engine, runm;
2a259a3d84c440 Ben Skeggs       2012-05-08  390  	int ret;
2a259a3d84c440 Ben Skeggs       2012-05-08  391  
ebb945a94bba2c Ben Skeggs       2012-07-20 @392  	if (unlikely(!abi16))

The ancient code checked for NULL.

ebb945a94bba2c Ben Skeggs       2012-07-20  393  		return -ENOMEM;
bf7e438bcaff4b Marcin Slusarz   2012-11-11  394  
bf7e438bcaff4b Marcin Slusarz   2012-11-11  395  	if (!drm->channel)
bf7e438bcaff4b Marcin Slusarz   2012-11-11  396  		return nouveau_abi16_put(abi16, -ENODEV);
bf7e438bcaff4b Marcin Slusarz   2012-11-11  397  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

