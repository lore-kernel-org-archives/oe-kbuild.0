Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797318093;
	b=fQcOcWE4cUKrqBjVUxa/eOhCzwPw3zGEYHcoebMiVnpRSr+ITvIU4FEnp23k1aZiuv3d
	 xKClc0yCJeIiKdTsGe4SHQdatcp8OEn6t0Crs/nyZT+rXYtCgtTpPyYpit45BUrUZlZKn
	 mlIMHiv8N7OJ2uj551YrEXqE0hLqGrcjwX9njjmQR2ZnyaJORX9W6zJOIMFa8wYjC8NyD
	 geioBUB4Mu7yPHjMbX1rIgpDOKLlyFPpLgIj3Wg06FyKhFNNWA6k4XSYsM9uhLCnJH05l
	 EsAKXHC90IUUQQzYg0uQIZjLj1TrJAe3r8Qe6xKdfGGhT3DDWNnOOG8bCIX1gF+xTlw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797318093;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=1BkIsFx6PsDO4JakvwmLfzlkFZNVsXNSVS+wSgxlCvE=;
	b=KqZsD8LMTMK4TyyUWOXrQr25NGMbJNtlZqaVL8qHElTz9gZVaHP0z4QALox8BeW9Tfzx
	 RjazINywkQlAbU1knbgPl9DyYHvM9aAnULRn1R+aqW2AHxdwhM2f1pZAU15HxTkfTbVft
	 V6m1EvBbmot+LYMPX4FQq1atWUYmv5PaR8lDRQZygXN/o961ErjKhyr74mPE5uDgobiCi
	 3nNvO5SV9nLQFYCOvJ2cmHgEOKICt7cugAZPcvS3CprN8uA0tbg5yZDY9JrRSjJn88uUs
	 SZMfohRXlToAya7FtkMHlD0XNitlozoQt9iAX6dfCCLc5q4CM1sBaF0uUpRDFx4slXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wj1mBH3G;
	arc=none smtp.remote-ip=209.85.221.49
Received: from mail-wr1-f49.google.com (mail-wr1-f49.google.com [209.85.221.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BE73606A693
	for <oe-kbuild@lists.linux.dev>; Tue, 15 Dec 2026 07:01:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BE73606A693
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wj1mBH3G
Received: by mail-wr1-f49.google.com with SMTP id ffacd0b85a97d-4a358881793so210332f8f.0
        for <oe-kbuild@lists.linux.dev>; Mon, 14 Dec 2026 23:01:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797318091; x=1797922891; darn=lists.linux.dev;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=1BkIsFx6PsDO4JakvwmLfzlkFZNVsXNSVS+wSgxlCvE=;
        b=Wj1mBH3Gy2Muftd0fBQ+7MSb84a/3rZzBuVEfbxDgRkp4WLWVprlJPObwMfhbLmoFU
         GLIubKaeZdrRXKmRHQofQn9eah4UQFbWJFAOR+dFdhxvkem/28+52KR6dmS7OQF6lFQw
         60pMUdE/Kg4k1UO94zB8c7R/OeseAr3sJQds1Dw21ueImMwmRM+USRicmPZa2sqWaCQd
         bldDUgh8H03y9rRixOBqRIy6IL+X8ErRYpi2vW9m71F301g8ASe6XJQ4XXOUStltkxYQ
         TnZ7gFfGRDBh12Z4nSa8rLiPoon6favLwhywzNNja/W5sORdL9OLufmEKvhgzdrQtQ7x
         Llog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797318091; x=1797922891;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1BkIsFx6PsDO4JakvwmLfzlkFZNVsXNSVS+wSgxlCvE=;
        b=2tpKHDnqdeFEZqD8HR5pgVLBvhdADAu9qXSusVkSTFGGr5LdJMqc7Lia84gSZ521jZ
         1NlMO36veR/Wn5ucF/QftQt4IrXYpuop/pVAs2HoL+RPaEuL4Fcevt1kr6cR123etrkZ
         ILKfUFaD28czILW9cHIDJGUGXQxI1tmzBApMcUvL5iBpv/F2LRELmmBbNTlWW0o1Q5ma
         /h3rpQx5oWLOrJ9Q7JkvgSst9GcjDaazbrsrf/Djl6fR4pU0v5xMa7pPNHu3dG8QYTj+
         EM9L07EVxmwtEWFkkx2sjYx37hHWCM4nrel/QVGpZNX2ol+lvvdwGgh4KL8uzSDu54hi
         xi6w==
X-Gm-Message-State: APuU4Z+UaoZcHe4kEtZCpzig/Z0yXLd0KfKMvYJp/CFStWMTHlj9AKk8
	lfbdoQOAnuy136N8FtOrN/lmBGAVB2p6CAT0CJvURdr0CLbgdEJbEtLtRmluIjnSy+D/1uD4
X-Gm-Gg: AZFdTZfq8IUhU+iPqLC/dTnkyjyQRVWOU2A1YW7vINZ1NOD7vgK3HgAQTO9pX1PIITa
	koh9t5KmEfFpM6x3p5WTXYpsu8rlXFrVo/bkL8Qu3WpQqVZ/QIDnEMV0VOJZKd4My0iJU3qb0LC
	LTSTDQ3R910h2aCmG+tDF+NG27QpAzaKD8TC1QhkJBBxbQ6DGJRurGDK7Uz0pHGUSKlOhNXacrG
	vhSOKRb6pyEevXKC7e9Prp9ETNTRseycjhkSIYtytOFZuWA6YokZsHck6npImpnVzjfFdKFeGok
	flV5vFM2E9ueKSuwgX53DJAajYvRYau7reZNu8bQcqQwVtmkFn278nuiAiQ2lRseImFeOFyA2G1
	YNqoXM4o2NmBupzUKKYFRWi2I8VgbclA3K38FZlDAAJ3l67Okrfye23dfbpXHVXK3R5+E/BxFE3
	i/C0Wl8GdYSD6yGTRJ04q/ar324XJUIsfnzwmhK3QzKy9DEkcsL7IaUFtJdUy7sYrFGOmvsEaUs
	Yf1IVxT/eUJ3QpyipnFvS6IRf7YD6pQMgqbvIk5wws/Vbo0FOXFD1ria5MY4y1l1+cxuUONR7s6
	1q2yfaZgjAlVwGL/+TmKIL6O3q37t6gct/q3DwBZlo72WcuOsqmygGn0PA6bV69mboRWzkE44ju
	tYyEzw7uaxSriiAtOEj6lOwRr0d9yVnCyrj9Q4HTJEvy6u2Ab9D6lQ3ESNRyQUCe0Rbv7tDw6xa
	w0hgD79Z1hVXtkfQ==
X-Received: by 2002:a05:600c:64c8:b0:4bb:e25c:ea10 with SMTP id 5b1f17b1804b1-4bd8c5072f8mr14711515e9.32.1797318091100;
        Mon, 14 Dec 2026 23:01:31 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e95e429b22sm1535588f8f.13.2026.12.14.23.01.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 23:01:30 -0800 (PST)
Date: Tue, 15 Dec 2026 10:01:26 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev, PJ Waskiewicz <ppwaskie@kernel.org>
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev
Subject: [ppwaskie-cxl:cxl-type2-hotplug 7/9] drivers/cxl/core/region.c:4594
 cxl_provider_detach_region() error: 'host' dereferencing possible ERR_PTR()
Message-ID: <20261215072853.MiOIOlL9-lkp@intel.com>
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
Message-ID: <20261215070126.bV-ksg7861GrUVyKt_qJXRVIaJgQwDwqNYE_Npj2b04@z>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/ppwaskie/cxl.git cxl-type2-hotplug
head:   312757190ed3aaa3e75537311e06113da9deaa26
commit: ef5bb6f762bac8be183d8cc65e1f469d04db1da3 [7/9] cxl/region: Release provider mappings after decommit
config: arm64-randconfig-2200-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215072853.MiOIOlL9-lkp@intel.com/config)
compiler: clang version 21.1.6 (https://github.com/llvm/llvm-project a832a5222e489298337fbb5876f8dcaf072c5cca)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261215072853.MiOIOlL9-lkp@intel.com/

New smatch warnings:
drivers/cxl/core/region.c:4594 cxl_provider_detach_region() error: 'host' dereferencing possible ERR_PTR()

vim +/host +4594 drivers/cxl/core/region.c

ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4577  static int cxl_provider_detach_region(struct cxl_region *cxlr,
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4578  				      struct cxl_endpoint_decoder *cxled)
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4579  {
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4580  	struct cxl_decoder *host;
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4581  	struct cxl_region *detach;
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4582  	int rc;
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4583  
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4584  	lockdep_assert_held_write(&cxl_rwsem.region);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4585  	lockdep_assert_held_write(&cxl_rwsem.dpa);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4586  	rc = cxl_provider_validate_path(cxlr, cxled);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4587  	if (rc)
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4588  		return rc;
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4589  	set_bit(CXL_REGION_F_NEEDS_RESET, &cxlr->flags);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4590  	rc = cxl_region_invalidate_memregion(cxlr);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4591  	if (rc)
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4592  		return rc;
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4593  	host = cxl_provider_host_decoder(cxlr, cxled);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07 @4594  	rc = host->reset_prepare(host);
                                                     ^^^^^^^^^^^^^^^^^^^
Apparently cxl_provider_host_decoder() can return error pointers?

ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4595  	if (rc)
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4596  		return rc;
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4597  	rc = cxled->cxld.reset_prepare(&cxled->cxld);
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4598  	if (rc)
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4599  		return rc;
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4600  
ef5bb6f762bac8 PJ Waskiewicz 2026-12-07  4601  	clear_bit(CXL_REGION_F_AUTO, &cxlr->flags);

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

