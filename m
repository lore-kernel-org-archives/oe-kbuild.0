Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798159880;
	b=2+7zJotyBtyI5QFiUFIg0KWS9XR21revg25RthKtmpsqvHSrhMtOs3bwgMSBgzf7TXJs
	 EWQ47FmngkNa2ocAS/IJugv2PExJ/4N8PQAe6o3NfwRN+ksQX7y4eFyghN0QQdQ3tVDDD
	 zVvQbnfcsQULAQdE/eq/uFmhTinofnVdq0RqASZumcEjcDwdChXpAk2SFvqYF/jZLdoqI
	 mYZN1sykktX/vmRbbcUIuUfxmxXLe7YhJSWNz10CKRlI6O3+5tSA7EFmQpvngIMSnnbDG
	 ldW7of7f5MmuWHvdVh2wC7dT7gEGTxnbCLUMrqzWhNrE509S9KB2BtLWuYnGson36zg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798159880;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=PxRZ30e6yluNyoWywCofgBD0ra/qMJOqLzfPnmzxDts=;
	b=3dYDsueZ4egtKwqadDV3i9AUwhSIkNT24GeKb0x11xTyq/AGLFOIhN360N6XBVPMaKDM
	 cEkyppUZidM3I51kabGK37QIkwe2cKbZFkaurcvY8UR5U4iCGlo0LcjV1RZB2dbzrBHPa
	 yxHhIFnn0qx9y+8L/yPgbxNdTulTAlQimHKJYpeHU9EsDmD+nb30h8Yfn8XiUV4/TJkrp
	 bq+h+KFu5HlclE7LlMkQFRFZWxvIjvf08kKCxTAqWq+hGVu3VM0msC9Ab/8Nbxx3Qw1f+
	 9ifiN5kQw/9RFYWrMLsqo+i6KmsPk5ZpY4u37vjnegMm7c0gDJqfL3H89y1A4LJQlUA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=baz3kqSH;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 77EAD606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 25 Dec 2026 00:51:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 77EAD606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=baz3kqSH
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798159879; x=1829695879;
  h=date:from:to:cc:subject:message-id;
  bh=PxRZ30e6yluNyoWywCofgBD0ra/qMJOqLzfPnmzxDts=;
  b=baz3kqSHxne2IziCvQi/T7g5ohk3plPAyqh2iTj63XFsRckE23+lllh9
   BFuGueaBo7DUbYeRvVBqD0p1FPEt7OxeSg4LFGbl2Mu66YP8YQA1O7+h1
   Uh7BusWIujVAJb22NwcHduYLKaf/hpgS5xd6c4mCIUUd1Um2n/95OZaVa
   LqXvjrDOkdTVU25pOP26K1h/7QozqKbbjEHFGlzIV42fUTqpEjjhlzEPQ
   BgJTgcc6vAvLBGam6Ij36Maxn5Qv087YFpg69qL7vIEEIul+vJohVC53X
   cQcbXaTrxIxeSTrB2l4rd3G1tkP9oHmadXT+NZFj2iMS7F8AMx/uuDPsy
   Q==;
X-CSE-ConnectionGUID: 705z14LWRuqH8Ustbz5OvA==
X-CSE-MsgGUID: TH2/gADBTTGjRqoDJRI0Ow==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7274510"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7274510"
Received: from fmviesa004.fm.intel.com ([10.60.135.144])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 16:51:19 -0800
X-CSE-ConnectionGUID: Fqw/fEIRSOabxmrKs5eTMg==
X-CSE-MsgGUID: TIsGL70oTpGR+eeXnvXN8g==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="19654965"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa004.fm.intel.com with ESMTP; 24 Dec 2026 16:51:18 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgtWd-0000000025v-3pTF;
	Fri, 25 Dec 2026 00:51:15 +0000
Date: Fri, 25 Dec 2026 01:50:44 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: [axboe:io_uring-thread-handoff.7 21/24]
 io_uring/handoff.c:292:9-10: WARNING opportunity for min()
Message-ID: <20261225014340.lmLe8pgg-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Jens Axboe <axboe@kernel.dk>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/axboe/linux.git io_uring-thread-handoff.7
head:   ce55011c6f606eb4483b531d48ebd8e3f2a89be2
commit: 5a8220426757a6bdc5375b64013e44ba8e4d8f88 [21/24] io_uring: enable handing submitter identity to an io-wq worker
:::::: branch date: 9 hours ago
:::::: commit date: 9 hours ago
config: x86_64-randconfig-2105-20261224 (https://download.01.org/0day-ci/archive/20261225/20261225014340.lmLe8pgg-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261225014340.lmLe8pgg-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> io_uring/handoff.c:292:9-10: WARNING opportunity for min()

vim +292 io_uring/handoff.c

5a8220426757a6b Jens Axboe 2026-08-30  245  
5a8220426757a6b Jens Axboe 2026-08-30  246  /* runs on the promoted task, finishes io_uring_enter() for the submitter */
5a8220426757a6b Jens Axboe 2026-08-30  247  static long io_handoff_resume(void)
5a8220426757a6b Jens Axboe 2026-08-30  248  {
5a8220426757a6b Jens Axboe 2026-08-30  249  	struct io_handoff *ho = &current->io_uring->handoff;
5a8220426757a6b Jens Axboe 2026-08-30  250  	struct io_ring_ctx *ctx = ho->file->private_data;
5a8220426757a6b Jens Axboe 2026-08-30  251  	struct task_struct *src = ho->src;
5a8220426757a6b Jens Axboe 2026-08-30  252  	long ret;
5a8220426757a6b Jens Axboe 2026-08-30  253  
5a8220426757a6b Jens Axboe 2026-08-30  254  	/* become the submitter, @src is a plain worker after that */
5a8220426757a6b Jens Axboe 2026-08-30  255  	ret = thread_handoff_finish(src, &ho->stats);
5a8220426757a6b Jens Axboe 2026-08-30  256  	io_wq_handoff_finished(src);
5a8220426757a6b Jens Axboe 2026-08-30  257  	put_task_struct_many(src, ho->src_refs);
5a8220426757a6b Jens Axboe 2026-08-30  258  	if (unlikely(ret)) {
5a8220426757a6b Jens Axboe 2026-08-30  259  		/*
5a8220426757a6b Jens Axboe 2026-08-30  260  		 * No task can return to userspace as the submitter now. Kill
5a8220426757a6b Jens Axboe 2026-08-30  261  		 * the process, unless exit or exec is doing that to us already.
5a8220426757a6b Jens Axboe 2026-08-30  262  		 */
5a8220426757a6b Jens Axboe 2026-08-30  263  		if (!fatal_signal_pending(current))
5a8220426757a6b Jens Axboe 2026-08-30  264  			force_sig(SIGKILL);
5a8220426757a6b Jens Axboe 2026-08-30  265  		goto out;
5a8220426757a6b Jens Axboe 2026-08-30  266  	}
5a8220426757a6b Jens Axboe 2026-08-30  267  
5a8220426757a6b Jens Axboe 2026-08-30  268  	/* flush what the blocked batch left behind, then submit the rest */
5a8220426757a6b Jens Axboe 2026-08-30  269  	io_run_task_work();
5a8220426757a6b Jens Axboe 2026-08-30  270  	mutex_lock(&ctx->uring_lock);
5a8220426757a6b Jens Axboe 2026-08-30  271  	io_submit_flush_completions(ctx);
5a8220426757a6b Jens Axboe 2026-08-30  272  	if (ho->consumed < ho->to_submit) {
5a8220426757a6b Jens Axboe 2026-08-30  273  		ret = io_submit_sqes(ctx, ho->to_submit - ho->consumed);
5a8220426757a6b Jens Axboe 2026-08-30  274  		if (ret > 0)
5a8220426757a6b Jens Axboe 2026-08-30  275  			ho->consumed += ret;
5a8220426757a6b Jens Axboe 2026-08-30  276  	}
5a8220426757a6b Jens Axboe 2026-08-30  277  	/* the identity came with the mask the blocking issue ran under */
5a8220426757a6b Jens Axboe 2026-08-30  278  	io_handoff_submit_end();
5a8220426757a6b Jens Axboe 2026-08-30  279  	mutex_unlock(&ctx->uring_lock);
5a8220426757a6b Jens Axboe 2026-08-30  280  
5a8220426757a6b Jens Axboe 2026-08-30  281  	/* like io_uring_enter(), what the wait returns isn't passed on */
5a8220426757a6b Jens Axboe 2026-08-30  282  	ret = ho->consumed;
5a8220426757a6b Jens Axboe 2026-08-30  283  	if (ret == ho->to_submit && (ho->flags & IORING_ENTER_GETEVENTS))
5a8220426757a6b Jens Axboe 2026-08-30  284  		io_cqring_wait(ctx, ho->min_complete, ho->flags, ho->argp,
5a8220426757a6b Jens Axboe 2026-08-30  285  			       ho->argsz, false);
5a8220426757a6b Jens Axboe 2026-08-30  286  out:
5a8220426757a6b Jens Axboe 2026-08-30  287  	ho->src = NULL;
5a8220426757a6b Jens Axboe 2026-08-30  288  	if (!(ho->flags & IORING_ENTER_REGISTERED_RING))
5a8220426757a6b Jens Axboe 2026-08-30  289  		fput(ho->file);
5a8220426757a6b Jens Axboe 2026-08-30  290  
5a8220426757a6b Jens Axboe 2026-08-30  291  	syscall_set_return_value(current, task_pt_regs(current),
5a8220426757a6b Jens Axboe 2026-08-30 @292  				 ret < 0 ? ret : 0, ret);

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
