Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798154236;
	b=pwv7I6uDrJnjfZk6QZ9dAR/mN2LKjU+6SpxtrNzpNekaM5Oe7qQ60nzSX8MrjeAV2gst
	 zIsvR/tcrKX3TZ7se4AzefexVBAr4BKL7s3mTqpr5mDOlkUKP5w15oEim4EfgAA0yBh5n
	 1f2bVo5QaM8qzCth93HQ1+wmSjlbonDVLuWf+drWhER2OnkRNqG5AEiNPBxAI6LrQmjxV
	 LK/DWknyEx6JGBTpj3vYfT3X4PCKhZEj252XsHdLd6cavyaIEzG3N6KE4cILxRKXHzJra
	 dIUdgemNckd4Hxm5L9cwEhIdEwp5nfVpl5Y9WC55pFr9Gasr9sLMorUuH0WWabaPQ0Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798154236;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=rHumQRC639LnJxefU9GXOWxnNAy8rvFeBs3I/c2CgE8=;
	b=32J3R38puVrprwKucA0CwmxDjjvxTs0Y7giktU4fK4u5gnjj8Mh7JJhIXiGS4rfY3bPr
	 hFBAOHfJfXfALjtievn53fZ+ZNmXTlE6Z7WBGrDCejVq9mlw1WpizyCip+Uv6f/GlVIwK
	 3wtxPELpHBzLXo7sdf3ePdLKnd2dtjgqE/svjaVqZUXfvk2an1LUuYCxBm87oTpSxGLGe
	 NMfFYbnF3Evu8Ych4pW9nQxS+l4LRy/xTXWjm17/Ep2/btapr0vn5woNeOckCbmh3cfPZ
	 ObSxc3fPDNvt2kc9Jmgi1OK8yTPJI4uzWizGnOS4VVotCNr80Nf3XUEMY5W8waBVTww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZKxnmfng;
	arc=none smtp.remote-ip=192.198.163.10
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745EE606A31A
	for <oe-kbuild@lists.linux.dev>; Thu, 24 Dec 2026 23:17:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 745EE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=ZKxnmfng
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798154235; x=1829690235;
  h=date:from:to:cc:subject:message-id;
  bh=rHumQRC639LnJxefU9GXOWxnNAy8rvFeBs3I/c2CgE8=;
  b=ZKxnmfngjTDkZNhNl51gyTfWBD45HebMbkbG3atHF+kVTbGA7YfKHm3V
   kRTlaJ5fEz4AJuhAc7o5QU6I0ylIWWBm9UyHvUuaSTN25lLJaJ6zpu/c9
   uCHK3HHO+U8TqaanCdO5YWFg+sXkHkzeNZS3fPLUp9XA6AvLHGpQXQtHc
   7bJR3kSoZWel5wTpSuSKKG9z/nSIvGe5W+A3rc/2y1sMNyzGMnMZ2TTC3
   p+07hjN4rHhqcM1W3hBx8upj0a5hFaa7V+Oyt/LRzchoXKwnJLY8xHHk1
   TmRI+uML4fX3GMzERp/cqsB7ApTnY+tmOGjhN+KZAsOE7WhsY4nVSk1IQ
   A==;
X-CSE-ConnectionGUID: UFIKsB8VRwaCSLxIvlBqMw==
X-CSE-MsgGUID: ueyX2F0ZR6KOlYQhYBFQLQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7140152"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7140152"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by fmvoesa104.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 15:17:15 -0800
X-CSE-ConnectionGUID: cq6a5L8XQeSEQLMjip3Xvw==
X-CSE-MsgGUID: 63UIb948SveBHyyB9Y6jjg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19525403"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 24 Dec 2026 15:17:14 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgs3b-0000000022J-0nz4;
	Thu, 24 Dec 2026 23:17:11 +0000
Date: Fri, 25 Dec 2026 00:16:57 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [axboe:io_uring-thread-handoff.7 21/24]
 io_uring/io_uring.c:3086 __do_sys_io_uring_enter() warn: inconsistent returns
 '&ctx->uring_lock'.
Message-ID: <20261225001029.PzCPIFmX-lkp@intel.com>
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
TO: Jens Axboe <axboe@kernel.dk>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git io_uring-thread-handoff.7
head:   ce55011c6f606eb4483b531d48ebd8e3f2a89be2
commit: 5a8220426757a6bdc5375b64013e44ba8e4d8f88 [21/24] io_uring: enable handing submitter identity to an io-wq worker
:::::: branch date: 8 hours ago
:::::: commit date: 8 hours ago
config: s390-randconfig-2200-20261224 (https://download.01.org/0day-ci/archive/20261225/20261225001029.PzCPIFmX-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 11.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261225001029.PzCPIFmX-lkp@intel.com/

New smatch warnings:
io_uring/io_uring.c:3086 __do_sys_io_uring_enter() warn: inconsistent returns '&ctx->uring_lock'.
io_uring/io_uring.c:3086 __do_sys_io_uring_enter() warn: inconsistent returns '&ctx->uring_lock'.

Old smatch warnings:
io_uring/io_uring.c:1830 io_file_get_normal() warn: fd re-used after fget(): 'fd'

vim +3086 io_uring/io_uring.c

2b188cc1bb857a9 fs/io_uring.c       Jens Axboe            2019-01-07  2971  
c5e9f6a96bf7379 io_uring/io_uring.c Jens Axboe            2026-04-08  2972  
c5e9f6a96bf7379 io_uring/io_uring.c Jens Axboe            2026-04-08  2973  SYSCALL_DEFINE6(io_uring_enter, unsigned int, fd, u32, to_submit,
c5e9f6a96bf7379 io_uring/io_uring.c Jens Axboe            2026-04-08  2974  		u32, min_complete, u32, flags, const void __user *, argp,
c5e9f6a96bf7379 io_uring/io_uring.c Jens Axboe            2026-04-08  2975  		size_t, argsz)
c5e9f6a96bf7379 io_uring/io_uring.c Jens Axboe            2026-04-08  2976  {
c5e9f6a96bf7379 io_uring/io_uring.c Jens Axboe            2026-04-08  2977  	struct io_ring_ctx *ctx;
1bb4b7e015ab23e io_uring/io_uring.c Caleb Sander Mateos   2026-11-29  2978  	bool tw_ran = false;
c5e9f6a96bf7379 io_uring/io_uring.c Jens Axboe            2026-04-08  2979  	struct file *file;
c5e9f6a96bf7379 io_uring/io_uring.c Jens Axboe            2026-04-08  2980  	long ret;
c5e9f6a96bf7379 io_uring/io_uring.c Jens Axboe            2026-04-08  2981  
c5e9f6a96bf7379 io_uring/io_uring.c Jens Axboe            2026-04-08  2982  	if (unlikely(flags & ~IORING_ENTER_FLAGS))
c5e9f6a96bf7379 io_uring/io_uring.c Jens Axboe            2026-04-08  2983  		return -EINVAL;
c5e9f6a96bf7379 io_uring/io_uring.c Jens Axboe            2026-04-08  2984  
c5e9f6a96bf7379 io_uring/io_uring.c Jens Axboe            2026-04-08  2985  	file = io_uring_ctx_get_file(fd, flags & IORING_ENTER_REGISTERED_RING);
c5e9f6a96bf7379 io_uring/io_uring.c Jens Axboe            2026-04-08  2986  	if (IS_ERR(file))
c5e9f6a96bf7379 io_uring/io_uring.c Jens Axboe            2026-04-08  2987  		return PTR_ERR(file);
73363c262d6a7d2 io_uring/io_uring.c Jens Axboe            2023-11-28  2988  	ctx = file->private_data;
7e84e1c7566a1df fs/io_uring.c       Stefano Garzarella    2020-08-27  2989  	ret = -EBADFD;
7a8737e1132ff07 io_uring/io_uring.c Caleb Sander Mateos   2026-01-05  2990  	/*
7a8737e1132ff07 io_uring/io_uring.c Caleb Sander Mateos   2026-01-05  2991  	 * Keep IORING_SETUP_R_DISABLED check before submitter_task load
7a8737e1132ff07 io_uring/io_uring.c Caleb Sander Mateos   2026-01-05  2992  	 * in io_uring_add_tctx_node() -> __io_uring_add_tctx_node_from_submit()
7a8737e1132ff07 io_uring/io_uring.c Caleb Sander Mateos   2026-01-05  2993  	 */
7a8737e1132ff07 io_uring/io_uring.c Caleb Sander Mateos   2026-01-05  2994  	if (unlikely(smp_load_acquire(&ctx->flags) & IORING_SETUP_R_DISABLED))
7e84e1c7566a1df fs/io_uring.c       Stefano Garzarella    2020-08-27  2995  		goto out;
7e84e1c7566a1df fs/io_uring.c       Stefano Garzarella    2020-08-27  2996  
033af2b3eb19c5e io_uring/io_uring.c Pavel Begunkov        2026-02-26  2997  	if (io_has_loop_ops(ctx)) {
033af2b3eb19c5e io_uring/io_uring.c Pavel Begunkov        2026-02-26  2998  		ret = io_run_loop(ctx);
033af2b3eb19c5e io_uring/io_uring.c Pavel Begunkov        2026-02-26  2999  		goto out;
033af2b3eb19c5e io_uring/io_uring.c Pavel Begunkov        2026-02-26  3000  	}
033af2b3eb19c5e io_uring/io_uring.c Pavel Begunkov        2026-02-26  3001  
6c271ce2f1d572f fs/io_uring.c       Jens Axboe            2019-01-10  3002  	/*
6c271ce2f1d572f fs/io_uring.c       Jens Axboe            2019-01-10  3003  	 * For SQ polling, the thread will do all submissions and completions.
6c271ce2f1d572f fs/io_uring.c       Jens Axboe            2019-01-10  3004  	 * Just return the requested submit count, and wake the thread if
6c271ce2f1d572f fs/io_uring.c       Jens Axboe            2019-01-10  3005  	 * we were asked to.
6c271ce2f1d572f fs/io_uring.c       Jens Axboe            2019-01-10  3006  	 */
b2a9eadab857309 fs/io_uring.c       Jens Axboe            2019-09-12  3007  	ret = 0;
6c271ce2f1d572f fs/io_uring.c       Jens Axboe            2019-01-10  3008  	if (ctx->flags & IORING_SETUP_SQPOLL) {
21f965221e7c426 fs/io_uring.c       Jens Axboe            2021-08-14  3009  		if (unlikely(ctx->sq_data->thread == NULL)) {
041474885e9707a fs/io_uring.c       Stefan Metzmacher     2021-03-07  3010  			ret = -EOWNERDEAD;
5f3f26f98ae484a fs/io_uring.c       Jens Axboe            2021-02-25  3011  			goto out;
21f965221e7c426 fs/io_uring.c       Jens Axboe            2021-08-14  3012  		}
6c271ce2f1d572f fs/io_uring.c       Jens Axboe            2019-01-10  3013  		if (flags & IORING_ENTER_SQ_WAKEUP)
534ca6d684f1fea fs/io_uring.c       Jens Axboe            2020-09-02  3014  			wake_up(&ctx->sq_data->wait);
88b80534f60f5dd io_uring/io_uring.c Quanfa Fu             2023-01-15  3015  		if (flags & IORING_ENTER_SQ_WAIT)
88b80534f60f5dd io_uring/io_uring.c Quanfa Fu             2023-01-15  3016  			io_sqpoll_wait_sq(ctx);
88b80534f60f5dd io_uring/io_uring.c Quanfa Fu             2023-01-15  3017  
3e813c9026720c1 fs/io_uring.c       Dylan Yudaken         2022-04-21  3018  		ret = to_submit;
b2a9eadab857309 fs/io_uring.c       Jens Axboe            2019-09-12  3019  	} else if (to_submit) {
eef51daa72f745b fs/io_uring.c       Pavel Begunkov        2021-06-14  3020  		ret = io_uring_add_tctx_node(ctx);
0f2122045b94624 fs/io_uring.c       Jens Axboe            2020-09-13  3021  		if (unlikely(ret))
0f2122045b94624 fs/io_uring.c       Jens Axboe            2020-09-13  3022  			goto out;
d487b43cd3276e4 fs/io_uring.c       Pavel Begunkov        2022-03-22  3023  
5a8220426757a6b io_uring/io_uring.c Jens Axboe            2026-08-30  3024  		io_handoff_enter(file, to_submit, min_complete, flags, argp,
5a8220426757a6b io_uring/io_uring.c Jens Axboe            2026-08-30  3025  				 argsz);
2b188cc1bb857a9 fs/io_uring.c       Jens Axboe            2019-01-07  3026  		mutex_lock(&ctx->uring_lock);
3e813c9026720c1 fs/io_uring.c       Dylan Yudaken         2022-04-21  3027  		ret = io_submit_sqes(ctx, to_submit);
5a8220426757a6b io_uring/io_uring.c Jens Axboe            2026-08-30  3028  		/* handed off, the promoted task finishes the syscall */
5a8220426757a6b io_uring/io_uring.c Jens Axboe            2026-08-30  3029  		if (unlikely(ret == -EIOCBQUEUED)) {
5a8220426757a6b io_uring/io_uring.c Jens Axboe            2026-08-30  3030  			/* uring_lock was dropped for the promoted task */
5a8220426757a6b io_uring/io_uring.c Jens Axboe            2026-08-30  3031  			__release(&ctx->uring_lock);
5a8220426757a6b io_uring/io_uring.c Jens Axboe            2026-08-30  3032  			return io_wq_handoff_worker();
5a8220426757a6b io_uring/io_uring.c Jens Axboe            2026-08-30  3033  		}
3e813c9026720c1 fs/io_uring.c       Dylan Yudaken         2022-04-21  3034  		if (ret != to_submit) {
2b188cc1bb857a9 fs/io_uring.c       Jens Axboe            2019-01-07  3035  			mutex_unlock(&ctx->uring_lock);
7c504e65206a437 fs/io_uring.c       Pavel Begunkov        2019-12-18  3036  			goto out;
2b188cc1bb857a9 fs/io_uring.c       Jens Axboe            2019-01-07  3037  		}
44f87745d5f24a3 io_uring/io_uring.c Pavel Begunkov        2022-10-06  3038  		if (flags & IORING_ENTER_GETEVENTS) {
f1a424e21c15993 io_uring/io_uring.c Jens Axboe            2026-03-14  3039  			if (ctx->int_flags & IO_RING_F_SYSCALL_IOPOLL)
d487b43cd3276e4 fs/io_uring.c       Pavel Begunkov        2022-03-22  3040  				goto iopoll_locked;
1bb4b7e015ab23e io_uring/io_uring.c Caleb Sander Mateos   2026-11-29  3041  			if (ctx->flags & IORING_SETUP_DEFER_TASKRUN) {
9fe3eaea4a3530c io_uring/io_uring.c Jens Axboe            2024-01-31  3042  				(void)io_run_local_work_locked(ctx, min_complete);
1bb4b7e015ab23e io_uring/io_uring.c Caleb Sander Mateos   2026-11-29  3043  				tw_ran = true;
1bb4b7e015ab23e io_uring/io_uring.c Caleb Sander Mateos   2026-11-29  3044  			}
44f87745d5f24a3 io_uring/io_uring.c Pavel Begunkov        2022-10-06  3045  		}
d487b43cd3276e4 fs/io_uring.c       Pavel Begunkov        2022-03-22  3046  		mutex_unlock(&ctx->uring_lock);
d487b43cd3276e4 fs/io_uring.c       Pavel Begunkov        2022-03-22  3047  	}
c0e0d6ba25f180a io_uring/io_uring.c Dylan Yudaken         2022-08-30  3048  
2b188cc1bb857a9 fs/io_uring.c       Jens Axboe            2019-01-07  3049  	if (flags & IORING_ENTER_GETEVENTS) {
3e813c9026720c1 fs/io_uring.c       Dylan Yudaken         2022-04-21  3050  		int ret2;
c0e0d6ba25f180a io_uring/io_uring.c Dylan Yudaken         2022-08-30  3051  
527140f1a49773b io_uring/io_uring.c Tristan Tamanji-Stein 2026-12-07  3052  		if (data_race(ctx->int_flags) & IO_RING_F_SYSCALL_IOPOLL) {
d487b43cd3276e4 fs/io_uring.c       Pavel Begunkov        2022-03-22  3053  			/*
d487b43cd3276e4 fs/io_uring.c       Pavel Begunkov        2022-03-22  3054  			 * We disallow the app entering submit/complete with
d487b43cd3276e4 fs/io_uring.c       Pavel Begunkov        2022-03-22  3055  			 * polling, but we still need to lock the ring to
d487b43cd3276e4 fs/io_uring.c       Pavel Begunkov        2022-03-22  3056  			 * prevent racing with polled issue that got punted to
d487b43cd3276e4 fs/io_uring.c       Pavel Begunkov        2022-03-22  3057  			 * a workqueue.
d487b43cd3276e4 fs/io_uring.c       Pavel Begunkov        2022-03-22  3058  			 */
d487b43cd3276e4 fs/io_uring.c       Pavel Begunkov        2022-03-22  3059  			mutex_lock(&ctx->uring_lock);
d487b43cd3276e4 fs/io_uring.c       Pavel Begunkov        2022-03-22  3060  iopoll_locked:
aa00f67adc2c0d6 io_uring/io_uring.c Jens Axboe            2024-10-22  3061  			ret2 = io_validate_ext_arg(ctx, flags, argp, argsz);
816619782bdc70d io_uring/io_uring.c Pavel Begunkov        2025-03-24  3062  			if (likely(!ret2))
3e813c9026720c1 fs/io_uring.c       Dylan Yudaken         2022-04-21  3063  				ret2 = io_iopoll_check(ctx, min_complete);
d487b43cd3276e4 fs/io_uring.c       Pavel Begunkov        2022-03-22  3064  			mutex_unlock(&ctx->uring_lock);
def596e9557c91d fs/io_uring.c       Jens Axboe            2019-01-09  3065  		} else {
7331d9edcf7b920 io_uring/io_uring.c Jens Axboe            2026-10-30  3066  			ret2 = io_cqring_wait(ctx, min_complete, flags, argp,
1bb4b7e015ab23e io_uring/io_uring.c Caleb Sander Mateos   2026-11-29  3067  					      argsz, tw_ran);
3e813c9026720c1 fs/io_uring.c       Dylan Yudaken         2022-04-21  3068  		}
c73ebb685fb6dfb fs/io_uring.c       Hao Xu                2020-11-03  3069  
155bc9505dbd661 fs/io_uring.c       Dylan Yudaken         2022-04-21  3070  		if (!ret) {
3e813c9026720c1 fs/io_uring.c       Dylan Yudaken         2022-04-21  3071  			ret = ret2;
2b188cc1bb857a9 fs/io_uring.c       Jens Axboe            2019-01-07  3072  
32b2244a840a90e fs/io_uring.c       Xiaoguang Wang        2020-03-11  3073  			/*
155bc9505dbd661 fs/io_uring.c       Dylan Yudaken         2022-04-21  3074  			 * EBADR indicates that one or more CQE were dropped.
155bc9505dbd661 fs/io_uring.c       Dylan Yudaken         2022-04-21  3075  			 * Once the user has been informed we can clear the bit
155bc9505dbd661 fs/io_uring.c       Dylan Yudaken         2022-04-21  3076  			 * as they are obviously ok with those drops.
32b2244a840a90e fs/io_uring.c       Xiaoguang Wang        2020-03-11  3077  			 */
155bc9505dbd661 fs/io_uring.c       Dylan Yudaken         2022-04-21  3078  			if (unlikely(ret2 == -EBADR))
155bc9505dbd661 fs/io_uring.c       Dylan Yudaken         2022-04-21  3079  				clear_bit(IO_CHECK_CQ_DROPPED_BIT,
155bc9505dbd661 fs/io_uring.c       Dylan Yudaken         2022-04-21  3080  					  &ctx->check_cq);
2b188cc1bb857a9 fs/io_uring.c       Jens Axboe            2019-01-07  3081  		}
def596e9557c91d fs/io_uring.c       Jens Axboe            2019-01-09  3082  	}
7c504e65206a437 fs/io_uring.c       Pavel Begunkov        2019-12-18  3083  out:
73363c262d6a7d2 io_uring/io_uring.c Jens Axboe            2023-11-28  3084  	if (!(flags & IORING_ENTER_REGISTERED_RING))
73363c262d6a7d2 io_uring/io_uring.c Jens Axboe            2023-11-28  3085  		fput(file);
3e813c9026720c1 fs/io_uring.c       Dylan Yudaken         2022-04-21 @3086  	return ret;
2b188cc1bb857a9 fs/io_uring.c       Jens Axboe            2019-01-07  3087  }
2b188cc1bb857a9 fs/io_uring.c       Jens Axboe            2019-01-07  3088  

:::::: The code at line 3086 was first introduced by commit
:::::: 3e813c9026720c1291ef3c91caa2e26f88e28367 io_uring: rework io_uring_enter to simplify return value

:::::: TO: Dylan Yudaken <dylany@fb.com>
:::::: CC: Jens Axboe <axboe@kernel.dk>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
