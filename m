Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796297458;
	b=on6xlfTvwZTuDjGRv0V4PuNSOouVLOmBF//Q9ZKVrgc+oWvbF76aeroQV1dQ40iW8hKv
	 mGUDtGri8u6Zb2a85ncCi5BI4JZsmOnlwGGYLy95FycCOwov9b+JBCKlACDl7Y51YH2oO
	 PVQ8Ue2YlzLJD0Yr4O3Xxh8R6tkFyGb9dwibQCgnNZZ5f8sGi0GRsquLSkczhXKLoGibJ
	 DaFARCCrEoJ7yx4UXIm5J785tpwRIBn0x+w647LlrdH47MV8sHaIt0JYk36+bWxvA5529
	 zRkUzbjEz+CfTvUoNiyEHgKGibWAZVyMLAZk5l/N2rDI6/3BKOGREa2800+tEOgiN5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796297458;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=OVotsQlEDJcGzDfsZ/T+w3/ib/Qu58RhKMDL/kvpJVw=;
	b=Xn+R7+0XM57vVYD1v7Pf3k2NrGai9a8OrVVC77X0qhxNsfShGtuEPqPb+VmjHCHnvh40
	 dt9kkDO2e4z1tybsu6dfZo5yx/iwKijrZ/8/dKeynhqKKta8S3+8rUP3wBL2+9EfwF309
	 cGKke5syZmX0kvQBu5/DDbq3pyaQKKauV6ZMY/79ddQUqVouAH+5QCBBwESDNpvXdR57O
	 AndLo55wSQKfamGFkEKSc09dabqKXpfQLpsZM0dlijVWtFLBa20yjxlY7uLYa+bKirbgn
	 Iezy0mF3mktogrACevEh55IgK5oejooRtCejjAZxRkzdQLGLSMvvH9Zv2gNEm025FDA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eFBcIkh1;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 90310606A32F
	for <oe-kbuild@lists.linux.dev>; Thu,  3 Dec 2026 11:30:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 90310606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eFBcIkh1
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb70074ab2so147955365e9.0
        for <oe-kbuild@lists.linux.dev>; Thu, 03 Dec 2026 03:30:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796297457; x=1796902257; darn=lists.linux.dev;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OVotsQlEDJcGzDfsZ/T+w3/ib/Qu58RhKMDL/kvpJVw=;
        b=eFBcIkh1Et56ScSECVHRnR1qGnmEtt6rhrnxzAMa+goLNFmHbun+AFCjR7VNMxD/FG
         xZGL2vheZmqpf4gDhS1E2Gfq6+Z9xQRQ/uemgB5WRWE1xipC/P1kX+VB60jBpeIIR/rg
         l/mviiT/UchpyVOX8Aqam0YnY+H7l011o1ep3Zv5GxYBlFLwgiD4iImlfLOaIveaWnBO
         DK62lt9h/Kh6rkeRMwF/G//6fQvN8c4xZ+xSkgAs0skNsxSPCKPAO9W8DsvQaeLDi+VK
         LGoxOaNn6XvgwJliHGY2i5u6Ojpblrbnorp6K0UmSO1LmUgEPouMx7QobWLSgYcuRrV0
         Bt6g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796297457; x=1796902257;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OVotsQlEDJcGzDfsZ/T+w3/ib/Qu58RhKMDL/kvpJVw=;
        b=y94KpYlxbYpKBEXyKgYriuZ8IouCngD2NJjtTgm5Bo/NmSWiMWIWyGs506J0wUpEgG
         vUnfLZdcTSbcBmYIkKSn3/0J+By0RmwQ7UGtrKLU9Q6OjGkVv2zUS7iFxbvBaWzzSA7D
         7FDw9iQ7lUds6+RveZLbeXkZTj5NiuwkQEQWSMqidfc3QhrzojOdNqb3uDrzGNMlXinm
         sfa85ekMnWdBXuoOvhAhYws1g/MtNum0tb2joxN6VS1hp7UfgchZFjDXDTVL/387DtnU
         gBMaUq5tUX3ct2gAXMXrV7Crxjj5/U8co3fTZxaST9jchptsW/MU/EMk2JBLA3llZD2S
         kNtQ==
X-Gm-Message-State: APuU4Z92fKUiMNDJ5QDwLOsuAd9xI5jQm8yHKNNCaJwJSX7Qk38vzxYw
	HzTDvtScvckdFwU2JM4gFq67MpoKKaVSPXGoIxFZqPmZEdtq9mN/S5Qkz10m4Yfy7fF7Yg==
X-Gm-Gg: AZFdTZdj5L2AJZvjjjw1Mitlg4fmqZRL28UZZ0TQ8ATagPPuCGg9y+UYqL2wb0aUgl9
	dq3ogLuBt3tGR6sFu1oYSRIW+9GRdTUAB7SrIE37tJCD1mtCLBQYIoE8jlKG/W8GUDaUvgGdbgv
	uPzwiO5hRKeBqFY1NlEDenPdm/oZl0pw5B+M194f7IjTNNFpd6dys+gkG0MBJX7ldniwSc0zmbJ
	oYKlJLi3kykmQtCQKnS53Wa46vyWZU2UiuwgBQbP32Yrbd+6d+fCALXvKZcJNBh/GqqkF2KMBR8
	mYtx3OGsP55R1RJ7+Qft3F7TH5luAEHB5YUCNiUHnva1cZ3uNR+q3vL00HdmNlIpbhL/a6DzIqd
	TRZzzUcMX042EFY3JfRTcevHRsVK6O7rmCS1cq+d3wJibzXixKXWxlJmmK5AlmqIqhihr7+d/bo
	8B/7c+8qYj0BsJAiH6o8i2nZCmo6JRD5sXQ4cOxZEAosHf3yUxYhm+r034EsM4dTz1gT/mhWOpG
	0vuL8Dw7GA7OLqq454R4tiqTVlVm5Y/CX+Ph4GOJhKZ0zxOdrql5fi6otSx0cyeHK0MjnmuBNLk
	vNaYlBP95glAdcjkZmExpeARXArc7rFBuN21Taag/tQoc4/gI0U40iGaWvL3dycXQNlWaL6+wgC
	Ag0vx461by2a2EiWrrY76nJG15Ql2XjQYgLVcedT1zfEuutjMWwN+wQNb1bqzwzYWsQ==
X-Received: by 2002:a05:600c:5395:b0:4a3:5a98:c279 with SMTP id 5b1f17b1804b1-4bb8880e599mr836952745e9.8.1796297456733;
        Thu, 03 Dec 2026 03:30:56 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bbc184d8dcsm286600015e9.1.2026.12.03.03.30.55
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 03 Dec 2026 03:30:56 -0800 (PST)
Date: Thu, 3 Dec 2026 14:30:52 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev, Tejas Upadhyay <tejas.upadhyay@intel.com>
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev,
	intel-xe@lists.freedesktop.org,
	Arvind Yadav <arvind.yadav@intel.com>
Subject: [drm-xe:drm-xe-next 2/3] drivers/gpu/drm/xe/xe_debugfs.c:124
 inject_mempage_offline_trigger() warn: curly braces intended?
Message-ID: <20261203121636.kCEpxQcM-lkp@intel.com>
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
Message-ID: <20261203113052.meN7uLJGihwWrEDzgnyniKqGIVn2J0JRQTTHvaFSwQc@z>

tree:   https://gitlab.freedesktop.org/drm/xe/kernel.git drm-xe-next
head:   9aebc8e322508d912451d9904b124bad09fa8dae
commit: b2d368d1b266e6a4d0e0b400106847e8b4100c1f [2/3] drm/xe/vram: don't let firmware-confirmed permanent bad pages decay back in
config: csky-randconfig-2200-20261203 (https://download.01.org/0day-ci/archive/20261203/20261203121636.kCEpxQcM-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261203121636.kCEpxQcM-lkp@intel.com/

smatch warnings:
drivers/gpu/drm/xe/xe_debugfs.c:124 inject_mempage_offline_trigger() warn: curly braces intended?

vim +124 drivers/gpu/drm/xe/xe_debugfs.c

6ef3eb10aea4260 Tejas Upadhyay 2026-09-03   99  static ssize_t inject_mempage_offline_trigger(struct file *f,
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  100  					      const char __user *ubuf,
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  101  					      size_t size, loff_t *pos)
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  102  {
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  103  	struct xe_device *xe = file_inode(f)->i_private;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  104  	struct xe_tile *tile = xe_device_get_root_tile(xe);
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  105  	struct xe_vram_region *vr = tile->mem.vram;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  106  	u64 pfn;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  107  	int ret;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  108  
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  109  	if (!vr)
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  110  		return -ENODEV;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  111  
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  112  	ret = kstrtou64_from_user(ubuf, size, 0, &pfn);
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  113  	if (ret)
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  114  		return ret;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  115  
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  116  	if (!xe_fault_mempage_offline())
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  117  		return size;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  118  
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  119  	xe_warn(xe, "Page offlining test interface accessed. Notice: Offlined or reserved memory pages cannot be reclaimed dynamically. A driver rebind (unbind and bind loop) is required post-test to clean up.\n");
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  120  	if (pfn == 0)
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  121  		return xe_ttm_vram_inject_fault(xe) ?: size;
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  122  
6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  123  	/* User provided PFN - convert to DPA and inject */
b2d368d1b266e6a Tejas Upadhyay 2026-12-02 @124  		return xe_ttm_vram_handle_addr_fault(xe, pfn << PAGE_SHIFT, false) ?: size;

Delete the extra tab.

6ef3eb10aea4260 Tejas Upadhyay 2026-09-03  125  }

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

