Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=128.30.2.78
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797323649;
	b=uyYq0hwupLTM8T6+FjJYGI5rMxTeM8gaMVCrD+BlMdo85GXTySrtCI78iwK7Nw94G622
	 Zz8m7wuRaJEBhmTDcs3hkzflF3q9iYwgexB2wPKiZrWllF1spHoyHI3UmAtjsVRcQOE24
	 sK0NZgRACbEU6o+VOI+u23NqN/nffjhie2RctlQUNg6VJ1aoY8fNbdxv3ue5BSiKYl2tF
	 uXhvk4KqBr9a5YT1CJWXNPz9XZSB2Xk8F7QCY+rb8rQQRqLzuGjKTYFw0JUW8oS4GL2Gg
	 m+GculRmZg3rTmO62nm8Pcn+nKaYnyUjZjBSutoZEwEsAxs+r4DDos2zIUwBqqQEqKA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797323649;
	h=DMARC-Filter:DKIM-Signature:Received:Date:From:To:Cc:Subject:
	 Message-ID:References:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=9wAEX+duJyGUdhLg2l2UUr44dyu/YyQL5WFD0qS+Hy0=;
	b=pVYjxIY7e0LIxAng/wFQQHTqhwxrhhVxx6gX4z6/7BsqpVyycIeMMdzTuBMJwDn6lwSw
	 JEY5z8+6BTS13EAkZl0tBEjXItxiXz+1dppRmViT+Mx/y1pLmbjCNjwUvkjVgMvS5wJgJ
	 fFz760POa2ilqnFNS3WQW5QVCQANDw1d60/9AMkMbf2NYZxc/wO3mw97fmN8VVsRBGzgz
	 5VevdUwrH9FcyxaNLzLmy/oUPGojUkBM5mrLy4q7uFVKlrA0pFPixAr4EHBdYdlGGyVVk
	 55ZHakEin0VcfGJoA83IpgnHUy8DnaWvp+RkuVZ5gvdRsR2Yb/Ic5A+lqS/QR/XWoBw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=csail.mit.edu;
	spf=pass smtp.mailfrom=csail.mit.edu;
	dkim=pass header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=hbajwGqP;
	arc=none smtp.remote-ip=128.30.2.78
Received: from outgoing2021.csail.mit.edu (outgoing2021.csail.mit.edu [128.30.2.78])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D8C5606A31D;
	Tue, 15 Dec 2026 08:34:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D8C5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=csail.mit.edu
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=outgoing.csail.mit.edu header.i=@outgoing.csail.mit.edu header.a=rsa-sha256 header.s=test20231205 header.b=hbajwGqP
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; c=relaxed/relaxed;
	d=outgoing.csail.mit.edu; s=test20231205; h=In-Reply-To:Content-Type:
	MIME-Version:References:Message-ID:Subject:Cc:To:From:Date:Sender:Reply-To:
	Content-Transfer-Encoding:Content-ID:Content-Description:Resent-Date:
	Resent-From:Resent-Sender:Resent-To:Resent-Cc:Resent-Message-ID:List-Id:
	List-Help:List-Unsubscribe:List-Subscribe:List-Post:List-Owner:List-Archive;
	bh=9wAEX+duJyGUdhLg2l2UUr44dyu/YyQL5WFD0qS+Hy0=; t=1797323648; x=1798187648; 
	b=hbajwGqP/xF2io8ewreBeh7IEhRFPqOSgEwpASZbmgerAhbOwuzCgMDmVoIPD1tcGFyAIgb6T+X
	u4Imup8QKr0ww6T7iYSbeO18Rr0CLLWpxMSNluBIh7NlF+tbepfcIjj3iMSOEa5rz+a8LpdVsRB6v
	9+7jqLdTGyIVzYTbUmxy83WiBqBmumJg+B9HboSSpWdyTnKLhcASfl/i3KvLExSRM/8xV2P2WnnWr
	jWIJGtoa/utF9EtSkD9t0NnSug3HqwILBzPLQxrsLQFlndBkFciLKD9bqCkVa86EloUZFEpS3F67z
	wXxcgMYU+r7idTVvwFqVoALWz8i9JGzC/a4A==;
Received: from [167.220.238.95] (helo=csail.mit.edu)
	by outgoing2021.csail.mit.edu with esmtpsa  (TLS1.3) tls TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <srivatsa@csail.mit.edu>)
	id 1xdNz5-008lQX-19;
	Tue, 15 Dec 2026 03:34:07 -0500
Date: Tue, 15 Dec 2026 14:04:02 +0530
From: "Srivatsa S. Bhat" <srivatsa@csail.mit.edu>
To: Dan Carpenter <error27@gmail.com>
Cc: oe-kbuild@lists.linux.dev, lkp@intel.com, oe-kbuild-all@lists.linux.dev
Subject: Re: [srivatsabhat:prototype/cascaded-cpu-bring-up 9/30]
 kernel/trace/ring_buffer.c:8111 rb_cpu_prepare_pages() error: we previously
 assumed 'b' could be null (see line 8108)
Message-ID: <ayD7eqnnnZrPqVbM@csail.mit.edu>
References: <20261214155307.sdvCX844-lkp@intel.com>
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
In-Reply-To: <20261214155307.sdvCX844-lkp@intel.com>

On Mon, Dec 14, 2026 at 06:18:09PM +0300, Dan Carpenter wrote:
> tree:   https://github.com/srivatsabhat/linux.git prototype/cascaded-cpu-bring-up
> head:   ddf7af18ae4cda41c156df50f07dc6de202823cf
> commit: 9ca8e957e2b1e28c285c1e87a598ec7f7a86a469 [9/30] cpu/hotplug: stage target-private resources before boot callbacks
> config: x86_64-randconfig-2200-20261214 (https://download.01.org/0day-ci/archive/20261214/20261214155307.sdvCX844-lkp@intel.com/config)
> compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
> smatch: v0.5.0-9187-g5189e3fb
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Reported-by: Dan Carpenter <error27@gmail.com>
> | Closes: https://lore.kernel.org/r/20261214155307.sdvCX844-lkp@intel.com/
> 

Thank you for the bug report, Dan! I have pushed changes to the same branch to
address all of the issues noted so far. I'll keep an eye out for any new ones.

Thank you!

Regards,
Srivatsa

> smatch warnings:
> kernel/trace/ring_buffer.c:8111 rb_cpu_prepare_pages() error: we previously assumed 'b' could be null (see line 8108)
> 
> vim +/b +8111 kernel/trace/ring_buffer.c
> 
> 9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8100) static unsigned long rb_cpu_prepare_pages(struct trace_buffer *buffer, bool prefetch)
> 554f786e284a6ce Steven Rostedt               2009-03-11  8101  {
> 9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8102) 	unsigned long nr_pages = 0;
> 9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8103) 	int cpu;
> 9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8104) 
> 9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8105) 	for_each_buffer_cpu(buffer, cpu) {
> 9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8106) 		struct ring_buffer_per_cpu *b = READ_ONCE(buffer->buffers[cpu]);
> 9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8107) 
> 9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29 @8108) 		if (prefetch && (!b || b->nr_pages < 2 || rb_is_static(b)))
> 
> I assume that b can't actually be NULL?
> 
> 9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8109) 			return 0;
> 9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8110) 		if (!nr_pages)
> 9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29 @8111) 			nr_pages = b->nr_pages;
> 9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8112) 		if (nr_pages != b->nr_pages)
>                                                                                         ^
> Otherwise prefetch could be false and b is NULL.
> 
> 9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8113) 			return prefetch ? 0 : 2;
> 9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8114) 	}
> 9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8115) 	return nr_pages;
> 9ca8e957e2b1e28 Srivatsa S. Bhat (Microsoft  2026-11-29  8116) }
> 
> -- 
> 0-DAY CI Kernel Test Service
> https://github.com/intel/lkp-tests/wiki
> 
