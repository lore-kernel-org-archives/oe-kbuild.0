Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797261497;
	b=JaFJJ7vp5zQ1DAc9r6V02OdPsjeb/5jydIoT8OyFUB/yvDA+OqZrFNTWLCyTtPomXF6b
	 AEdB7zTVO0cBDR2Uz4bGHd6pcEWlquysvE6D8+897XtLlYNBHI6DSKWOGzwy2EWe83VYH
	 lRMwuVaTuFdPFZpMI7M9D6oMBP/dJ1FZLQ2lSR5pVwYAZF1/IQBz/eP7cLcvkSPofHPfa
	 spDmGtgKb1PtX7rc0sYVxeVtb7v0bF/bk9wZYaegEOSeytzhxSGssvwb+FScd77NVzHed
	 nTJ08EHmLMeu1+4j3LCjdvM8tO4G4Yx6t6GFRiRe9IEAuvOGou3jxKuk0ZYI/rQx9yg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797261497;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=6uF3KEJ9vOcwcCmbKqKKi5GENTqFTLI9OlwXtL3jZmI=;
	b=ymK/1OUMm1kebTeI37DuyIINusOEcLKuG3wjUya5xOXdNh28lPNKj7SCP4coghV0OFnR
	 45T9tHxhb6KBlTmROBysNeynne7JtrRPvYbs0VgnQ4dBYTzGBZdZZzMOhPC9R7U0Wkhkl
	 gB8uAjSxUcNBZOqEnKEtNAkHyKGCkLZ/ceBBhyYnLm30xac4AG6Bb2bIf7EH8znG3bs7p
	 LhDAelGFt/hfqk4XEciXgmARE4lo2qJ0g4OxbFvdEJ/QXAm+qWJMemdVV4JUTZqO2rxaj
	 PKPxNNY6J5Qihfb5JXonEAj4cSQnT54p5wDPtrT2270Wgt/+we3/bq0LiSsLEWsBBHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKXfZPfI;
	arc=none smtp.remote-ip=209.85.128.49
Received: from mail-wm1-f49.google.com (mail-wm1-f49.google.com [209.85.128.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2878A606A32F
	for <oe-kbuild@lists.linux.dev>; Mon, 14 Dec 2026 15:18:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2878A606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=yKXfZPfI
Received: by mail-wm1-f49.google.com with SMTP id 5b1f17b1804b1-4bc2532ec42so29660115e9.1
        for <oe-kbuild@lists.linux.dev>; Mon, 14 Dec 2026 07:18:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797261495; x=1797866295; darn=lists.linux.dev;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=6uF3KEJ9vOcwcCmbKqKKi5GENTqFTLI9OlwXtL3jZmI=;
        b=yKXfZPfI+eePHDRYi5stT/nD3V/5S6pAAgKmq9dti7ghkr8fdEWobvQjxGhrlX7UNS
         umg5bd5VbjDpeGTZHh3CqLm5e1bNxqfmXdRRnGj58yFjOs0tgyHuUWh3CuFW1fKHiift
         FgYccAJbVzvjgT5GnjeHnXiQwsluxfYeJvm3l0PdFFyGtOkO8dkDUSWZnxJ6mi5gU1jq
         GRszvhPzbbXaD2RmoYNbdtfLjUx9Oazt7AZCFXkfqG03tyeEkL29oJZO68xqeteZ9403
         bTxy1kW6Cq5jM43X++djZyEIiNu2EG5KKyZhLVl0+L2wtCakz8DlVXxaioYtxMCEd0kV
         XcPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797261495; x=1797866295;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6uF3KEJ9vOcwcCmbKqKKi5GENTqFTLI9OlwXtL3jZmI=;
        b=UCnHWqJ1qIFcwobRrK7qGg+U5H/0mNLoafs4OkF6JQxjfFMWOdt10t+8m6Gbafe3yu
         WNBSL8brB8rIpPQkmkjAiAO3zIKxLtt0a4Pkbw7gp+1bdeI2U8nSy8LGN0g913IO80do
         HjDbWrwaTbZAniMOdZYAY+QOVpnSQN8zfObFSz8xqA8DrOYCatfrazSm+9uye3AIjsgy
         ITxlct9LFjjiKi7IHjcvltZhLVNUG69flA5NlW7FF8P4WKetcH0q1nRF0GX1xUNar+Bh
         9zRdhq9Y7jEBWGJjgXD6r7eVlvbw43Wp3LoQwBuZoe5v/B7pyYEfkjm9E/+4gy0MxV88
         nN6w==
X-Gm-Message-State: APuU4Z8bQ2U9NW//94hYj9RQB1IOpwhknG/043XjfdM4rFIs7Eeycumz
	cyyFLYyZIYBC8SeZgqiKIaX7vrwTcq/YYjR9Usu0rVcYn6a9PtHdAakjSv5SPOaDyq4f5tJH
X-Gm-Gg: AZFdTZfnC9ReEUx5FwkyM92BlFh7vn3uR1Pm3uzWad2Fcn8ffo2kIRV5JX4tgWXfVAP
	ujRD3ygZUab1W1wQR3lyBmntsb98ix5J87YBKtFjkYy370yMmDzuHlxdV9IN8HYq/BLX6yaypgV
	J509d32dzXpTNN3TLMvsFoNJOI65AQ+h00kv/bMWZFjkyhwlTSDcWqu+z9awYEyJIKzf9vxtEdQ
	jZWm2VU7vSa4IHkqnwms21lYBryws5Z3okCgUbHN6FsdssjbikUqGV9sFHR/XegMqL344If3hkF
	HarEGPTx3jBX4yBjh4LYigAUwm8NMwn0B4V5JGrl6skq76UrVu+5rKzndqtw75Q17STOwpmNmTl
	THesgGmQdkQvkxLkbjrVibCOOIj7AdgEEBrRwnKehRVy3afJaPfrJ6B1hFyIsZtB46SYOG4SIEH
	Onyl/TZO0lXS6uGu28Fm5NSztwH0BaQ4m7qTbcLfntWmt0118sKy8Uk/tDq3trpkiO6bKMk8pRh
	OhlsDPKjj063k6V6rY8DJlwMBvpnqsfMGqROUqM65VF0M6NEFZn9MBrkn2m53yvEDg5BcW8r4nT
	8ArLX4l2w5AK3IfE3SGdKm/fllHTfmV/z/EVh8OOfudZs5bX16ko+mGmH1YE8XSJoV7v6R/n6Zx
	p/PFLbF9rcueDglIqYGgLrj7V1YxpWe/m3b/vf284MXtTZB0HjUQViooaNS16CECmqqWNbUIw4q
	wgx0h5RHKT6Pa3l4E=
X-Received: by 2002:a05:600c:a46:b0:4bd:8348:62b2 with SMTP id 5b1f17b1804b1-4bd834864cdmr50756525e9.29.1797261495365;
        Mon, 14 Dec 2026 07:18:15 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:2be5:31ba:2a22:f6a6])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc28b2dfe1sm204730695e9.4.2026.12.14.07.18.13
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 07:18:13 -0800 (PST)
Date: Mon, 14 Dec 2026 18:18:09 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev,
	"Srivatsa S. Bhat (Microsoft)" <srivatsa@csail.mit.edu>
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev
Subject: [srivatsabhat:prototype/cascaded-cpu-bring-up 9/30]
 kernel/trace/ring_buffer.c:8111 rb_cpu_prepare_pages() error: we previously
 assumed 'b' could be null (see line 8108)
Message-ID: <20261214155307.sdvCX844-lkp@intel.com>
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
Message-ID: <20261214151809.vW0qvUU7qV6JK3C-axKZ6Bl9ALImau-mszuZgIBgEdo@z>

tree:   https://github.com/srivatsabhat/linux.git prototype/cascaded-cpu-bring-up
head:   ddf7af18ae4cda41c156df50f07dc6de202823cf
commit: 9ca8e957e2b1e28c285c1e87a598ec7f7a86a469 [9/30] cpu/hotplug: stage target-private resources before boot callbacks
config: x86_64-randconfig-2200-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214155307.sdvCX844-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261214155307.sdvCX844-lkp@intel.com/

smatch warnings:
kernel/trace/ring_buffer.c:8111 rb_cpu_prepare_pages() error: we previously assumed 'b' could be null (see line 8108)

vim +/b +8111 kernel/trace/ring_buffer.c

9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8100) static unsigned long rb_cpu_prepare_pages(struct trace_buffer *buffer, bool prefetch)
554f786e284a6ce Steven Rostedt               2009-03-11  8101  {
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8102) 	unsigned long nr_pages = 0;
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8103) 	int cpu;
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8104) 
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8105) 	for_each_buffer_cpu(buffer, cpu) {
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8106) 		struct ring_buffer_per_cpu *b = READ_ONCE(buffer->buffers[cpu]);
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8107) 
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29 @8108) 		if (prefetch && (!b || b->nr_pages < 2 || rb_is_static(b)))

I assume that b can't actually be NULL?

9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8109) 			return 0;
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8110) 		if (!nr_pages)
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29 @8111) 			nr_pages = b->nr_pages;
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8112) 		if (nr_pages != b->nr_pages)
                                                                                        ^
Otherwise prefetch could be false and b is NULL.

9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8113) 			return prefetch ? 0 : 2;
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8114) 	}
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8115) 	return nr_pages;
9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8116) }

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

