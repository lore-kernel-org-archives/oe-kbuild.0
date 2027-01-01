Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798801166;
	b=gzeIpewe6OvSXx1IT42BzX6lvFnbKErJXlbZ+Wxx2MLC6bA9clwhqBDrz4mWWG0xdCKs
	 ch94Mwv5QsYv6h0xd/3+h8r+pRHjBuKx1o9V5dqpCSvf2mTQqMCZ52IQVddfrNlLp5wL3
	 +ExGG0lsS2u1cStT+gmKbI0xqbXHVJZFsDJnqSoEX/vkMkIUXrSGAs6cLNm7ojambd15O
	 vJV+Stx7jVi7d+CsWL5KupVd1KxA+z7ANhcr+/+pvU8IKVjOFGj1s4ZiV/lCInNI1WL+7
	 jJoEe3O+qvwTKTg6RCCPLkzddRQq4bnVHhSKlxHrJOmiHZ6kSjcC+px5fzKXGpv8JAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798801166;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=pTPaBk7oQWn8eerGWBsvSfeIZzHRSXWBVYUoocDFRcw=;
	b=Vbbr+QzL6ORsaCgGYxHr/vaNHSDCxfa9rqjOSvGZw/51ggcVvD/W9NHz2HmfLTJpXhNU
	 YlWnFVw+CwfzHP8Ui3yJkIsAC7wSeHChdlxrWsPHNeelUuEyutRhbuL82qdKSdy8p445x
	 WrhKH9KNlZ2AynAqPh4KKmdMPXfh/9B7fXkHNyLvnEPL5r3CmL4fhMKK9Ta9eXCnOpc/I
	 pY+9GujJReEiXFjwl8JJfbaQjg22sAkUT/gp5t5BYIMVDGwa5W2HRlEqpGrB1sXs0Hb3j
	 wb07FojSqsQCglCIlfCgTEuJFPpBx1k4nAcJ1zTq4jYWIyb+Ad+2nIKerRMf0w1/M8g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+VNOWDI;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8C1AB606A31F
	for <oe-kbuild@lists.linux.dev>; Fri,  1 Jan 2027 10:59:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8C1AB606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=x+VNOWDI
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bdbf05de88so62271095e9.2
        for <oe-kbuild@lists.linux.dev>; Fri, 01 Jan 2027 02:59:26 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798801165; x=1799405965; darn=lists.linux.dev;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pTPaBk7oQWn8eerGWBsvSfeIZzHRSXWBVYUoocDFRcw=;
        b=x+VNOWDI9isvJFI12KF4+ojz7W8ey+2MCyb2ss2bDlBGrj/H0uEPm7e5T+5RZx7UWi
         iqU/izSXeEHfNFmJhy2tyuPkdkfgDbapTe9hxLCmggk3rXzy/j98c4ck8h/8WLXu08vq
         r5y9UjszDRS/wRPpwdLhBwHSrNWfXYygy4otEop8yMUPhC/GYOjJBXXpedu84YG+TqGH
         ReQZlZS+2ST9NmMjwS4gxKDza09E/XrR91q9VZiTi/eVCTZV09aysAchh+vnTg0Rfq0t
         pFDBh7iZ+pMg17ZrXTSd2HWEtWPfDp0bY7vRH/vzfR7WEmTqf2RfyFxUieay9m9ZTgBY
         TwmQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798801165; x=1799405965;
        h=content-disposition:content-type:mime-version:message-id:subject:cc
         :to:from:date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=pTPaBk7oQWn8eerGWBsvSfeIZzHRSXWBVYUoocDFRcw=;
        b=1sUbQk3NCvJ2LtQ0qNoJR0VzHohsvw8yvtgdVUbkHneGUqzkaqXzqDjumQWxKgT6x/
         l/LMtqNRy9fMOBJ8XQLvTi6Jl8QsA91ervIe/4D24A8ryMgwSD9y0ClHMSHiQZBDECBE
         e4dV7Nfq77YdifA69+4wS5iWm9wS0IMKN2SdfhsiwKAC2Fw/1iyy4FbS1BseYg+1e8Xf
         RGMOwDPIx7hHgJWe/dgvRZOADoHlppYFgi0blnljUnBolrvAy0CsDqXGwgBNsINvpdAd
         QSLRpANJ4KFHxlo2CSZEXd+X0UhTI1mmZ8XU6xD9TwamvMBQjeqGmSFYjaPxAekkCVb1
         NlxQ==
X-Gm-Message-State: AB4q+uEbTpWaxDfvTRlkiSmlp5xXy1PfhDPOQnOhqvOgihG62sEWkwvU
	Ti1vZ6v86fBwD2HU6/MWIH8hGCGqaWANBv3P1KMGDqu70/vw5w1EVpyuZUwvYOofDnqurw==
X-Gm-Gg: AZFdTZfnPlyjc2fIdLWTR80p7rSLOdAB35UDqj+V8pVr0iG2TWu36lfZrwWfZpzXtC+
	t0fVIBk0OzWIk5yFuxCF8Xj+4xEsKYVdmGIa5Y/DaUcHH+mLJfA13AmSOLK6T9OCXyMdLV/OuOF
	bDdXsC6y1LrAr7lEBWIi6Ep7ab8bGOz1PH0jFhgb4kdMai6EzDP4Buhky7ek+STEea8GA6ZIRA3
	6r4GxsGtir+GfonXRddN8TCbOxk0U7xfAFOdCYq2q2ICvbueHn8dSRuDgqdCVKFN8MhfOdJpRE+
	47y8UJfHgJ+Mb6TFY1K/QNN3VtDt/r0qGQPGyipabIq8vTn+enwkvJN+5dIAlrniAwOIgEf00gy
	mXjx64yeuRO4VbHHhcGY7agT6FO1JkF9G14WcEp9HEbFtWhtiohtoHzfpV/uKcW+OLPMtTw2VZ7
	9dfypS2jmNhTWAQj6QPzS2C6FHqoFkW8QMG1XiNmBjbNSxG0eQCTbOlb70Bth6em89+TEcZycP+
	EmhLCvi9GSCKuC+iz/Itjl6feLh2+w5yMAo4na443r3v524IzniET29ffXUzwvnMrACGlBTZsdy
	1VY/vJcZGDbH28OqG8PxDWiJlX1rYKvWF8V/w5Jli7l+ciTXkj+AkSg5MBOoC6yTb6TCiLcLdDp
	qQ/2PXf2pqJNSCqHK9m3fH4hEyKCNxRx0bIj0Q4YZvZpDfsKnoB+CBHb/nRvPvVRFtNlVxMdaNz
	tygDCAg30wJaE=
X-Received: by 2002:a05:600c:c107:b0:4bd:c114:f278 with SMTP id 5b1f17b1804b1-4bdcf8a16f6mr375713995e9.17.1798801164787;
        Fri, 01 Jan 2027 02:59:24 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bf47c57cbdsm124476725e9.4.2027.01.01.02.59.23
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 02:59:24 -0800 (PST)
Date: Fri, 1 Jan 2027 13:59:20 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev, SJ Park <sj@kernel.org>
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev
Subject: [sj:damon-hack 230/249] mm/damon/sysfs.c:3262
 damon_report_disable_cpu_cycle_sampling() warn: inconsistent returns 'global
 &damon_report_cpu_cycle_lock'.
Message-ID: <20270101114737.mePkopcS-lkp@intel.com>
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
Message-ID: <20270101105920.GTikF40_ULS0llpAajd6eHgF8rb1qUb7Q4ZBncWEbzs@z>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/sj/linux.git damon-hack
head:   8f058a6810c28c0cfc08054f93ce4ba8691e60ba
commit: 75fb6ebcfb39a7c1f21b7e7cb3b542c201ffc500 [230/249] mm/damon: move perf event handling from core to sysfs
config: hexagon-randconfig-2200-20270101 (https://download.01.org/0day-ci/archive/20270101/20270101114737.mePkopcS-lkp@intel.com/config)
compiler: clang version 22.1.8 (https://github.com/llvm/llvm-project ca7933e47d3a3451d81e72ac174dcb5aa28b59d1)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20270101114737.mePkopcS-lkp@intel.com/

smatch warnings:
mm/damon/sysfs.c:3262 damon_report_disable_cpu_cycle_sampling() warn: inconsistent returns 'global &damon_report_cpu_cycle_lock'.

vim +3262 mm/damon/sysfs.c

75fb6ebcfb39a7c SJ Park 2026-12-27  3246  static __maybe_unused void damon_report_disable_cpu_cycle_sampling(void)
75fb6ebcfb39a7c SJ Park 2026-12-27  3247  {
75fb6ebcfb39a7c SJ Park 2026-12-27  3248  	struct perf_event *event;
75fb6ebcfb39a7c SJ Park 2026-12-27  3249  	unsigned int i;
75fb6ebcfb39a7c SJ Park 2026-12-27  3250  
75fb6ebcfb39a7c SJ Park 2026-12-27  3251  	mutex_lock(&damon_report_cpu_cycle_lock);
75fb6ebcfb39a7c SJ Park 2026-12-27  3252  	if (!damon_report_nr_cpu_cycle_perf_events)
75fb6ebcfb39a7c SJ Park 2026-12-27  3253  		return;

unlock before returning?

75fb6ebcfb39a7c SJ Park 2026-12-27  3254  	for (i = 0; i < damon_report_nr_cpu_cycle_perf_events; i++) {
75fb6ebcfb39a7c SJ Park 2026-12-27  3255  		event = damon_report_cpu_cycle_perf_events[i];
75fb6ebcfb39a7c SJ Park 2026-12-27  3256  		perf_event_disable(event);
75fb6ebcfb39a7c SJ Park 2026-12-27  3257  		perf_event_release_kernel(event);
75fb6ebcfb39a7c SJ Park 2026-12-27  3258  	}
75fb6ebcfb39a7c SJ Park 2026-12-27  3259  	kfree(damon_report_cpu_cycle_perf_events);
75fb6ebcfb39a7c SJ Park 2026-12-27  3260  	damon_report_cpu_cycle_perf_events = NULL;
75fb6ebcfb39a7c SJ Park 2026-12-27  3261  	damon_report_nr_cpu_cycle_perf_events = 0;
75fb6ebcfb39a7c SJ Park 2026-12-27 @3262  	mutex_unlock(&damon_report_cpu_cycle_lock);
75fb6ebcfb39a7c SJ Park 2026-12-27  3263  }

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

