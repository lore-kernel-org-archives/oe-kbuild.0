Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798878489;
	b=Lb1AFx+hlwnX6U1mDUNuzjYWQlxYmNOcx7Fn9oFWOiMIguf267Tb28Qu4NYun6VTE9+l
	 H9hSo+Vf5a4HqBNAdeMkaItHptNDPv2k14GYZd+kU1Ep5gcf5StjCvYbX+QuG/Y4c9egN
	 Zu+kYLyQvo0yDz9wHtlzrkyorpD8oa2jeRs/xQioTLGih159X0YTkeL+0Y71lY4+wUc8w
	 sbbt34OEtozjD58Bbub/V5D5yv0rz+3Gm2YJVN4XDdYCYEC0X4JeUoIxZHjUVZJZzqqS9
	 TPcR4o2TbPbuBR5Ar+65hUNNze4KC3JZ44+dPNRwKRGrNnBDcJudOaupKYcp7Lhl0jQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798878489;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=EcLJrOkHXRUIXwUypYc2cY5zt3FbpVmxRFOffnoPIbI=;
	b=Qi4fieptNTUuvVjmEPycUZck0DpTcra+oD6pn6U7dC+KcgRIFfaaTvxET9og3RZ6O5Ib
	 P8iMluuj4OJU0M7pj2yHsEp0MWHIDBsi0B+KIBU0AxfLu2hX3pcWdDeBPhLtpKYhGVume
	 K8EFE0klhLfs+PQ62KV0eNv1wSAAa6inhF9od6watKtp32dApMR//NKcN5BHQBVCdDNQw
	 0TBdTBu5WzGc7siXJDdwstYPAbuI4hSwCUIoVojbOXwiL02+zV2dfP030py08a/HrqL1H
	 8r5fTwd6IymtzBWiJw82upaEBGVwWauquxDKsg0/wP4hfPsnQBUlN/M5wFrpnFbrmjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gUYjUz6+;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 19D44606A31F
	for <oe-kbuild@lists.linux.dev>; Sat,  2 Jan 2027 08:28:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 19D44606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=gUYjUz6+
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798878488; x=1830414488;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=EcLJrOkHXRUIXwUypYc2cY5zt3FbpVmxRFOffnoPIbI=;
  b=gUYjUz6+qXU08XdmNS9bpV6KzKI1VN3Y4c5VM3hKLP/MXTPdE6wLthm6
   aIHzrRanzjK7i3Db+Xooq2ogRtictyO981dc90/GgFiv9dxKO1UOuGbxp
   ZhKQ7ttLKScnl0MHL6J6z/nRVEHRm6VjcCNQwsvJb2EF9MamAQuM8SG1E
   eegc/5jvx3RVi4mmNSLNrNXRAFZvgS37gtsZ2E90+6STCxqWf8X5CUlMH
   czGYnSH8eut832f7cIH/b0mjWcQ53UO1xSn+SDc4Tuvh4cOI/d/gJVOnc
   3yN97X1omyhhWBY1LhnEuRRms4F7kDAct9ulKNcipT7sQHof+55CYe2Nj
   w==;
X-CSE-ConnectionGUID: eogZColoSZ68NHQFYceFaQ==
X-CSE-MsgGUID: pcRbvcOVRZmEQ9i9p+TbkA==
X-IronPort-AV: E=McAfee;i="6800,10657,12012"; a="7840852"
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="7840852"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Jan 2027 00:28:08 -0800
X-CSE-ConnectionGUID: HHHAs4dlTBmAFqv5LF4rwg==
X-CSE-MsgGUID: g0f0RWfySPeb+uunnOELIw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,142,1794902400"; 
   d="scan'208";a="21039959"
Received: from igk-lkp-server01.igk.intel.com (HELO 1c8c54a0c63c) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 02 Jan 2027 00:28:06 -0800
Received: from kbuild by 1c8c54a0c63c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xjuT6-000000001CV-0v0e;
	Sat, 02 Jan 2027 08:28:04 +0000
Date: Sat, 2 Jan 2027 09:28:03 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: Re: [PATCH v9 6/6] usb: gadget: udc: crg: Add core driver and build
 integration
Message-ID: <20270102091932.2kZEUqEq-lkp@intel.com>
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

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261224-axiado-ax3000-usb-device-controller-v9-6-7f45ec1ce2eb@axiado.com>
References: <20261224-axiado-ax3000-usb-device-controller-v9-6-7f45ec1ce2eb@axiado.com>
TO: Petar Stepanovic <pstepanovic@axiado.com>
TO: Prasad Bolisetty <pbolisetty@axiado.com>
TO: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
TO: Rob Herring <robh@kernel.org>
TO: Krzysztof Kozlowski <krzk@kernel.org>
TO: Conor Dooley <conor+dt@kernel.org>
TO: "Tzu-Hao Wei" <twei@axiado.com>
TO: Karthikeyan Mitran <kmitran@axiado.com>
TO: Philipp Zabel <p.zabel@pengutronix.de>
TO: Neill Kapron <nkapron@google.com>
CC: linux-usb@vger.kernel.org
CC: devicetree@vger.kernel.org
CC: linux-arm-kernel@lists.infradead.org
CC: linux-kernel@vger.kernel.org
CC: openbmc@lists.ozlabs.org
CC: Petar Stepanovic <pstepanovic@axiado.com>
CC: Krutik Shah <krutikshah@axiado.com>
CC: Naveen Kumar Rajgiri Bassappa <rbnaveenkumar@axiado.com>

Hi Petar,

kernel test robot noticed the following build warnings:

[auto build test WARNING on b3dfbde62cf1981c4638939c159dfd087b7a72e9]

url:    https://github.com/intel-lab-lkp/linux/commits/Petar-Stepanovic/dt-bindings-usb-gadget-udc-add-Axiado-AX3000-and-AX3005-UDC/20261224-062346
base:   b3dfbde62cf1981c4638939c159dfd087b7a72e9
patch link:    https://lore.kernel.org/r/20261224-axiado-ax3000-usb-device-controller-v9-6-7f45ec1ce2eb%40axiado.com
patch subject: [PATCH v9 6/6] usb: gadget: udc: crg: Add core driver and build integration
:::::: branch date: 9 days ago
:::::: commit date: 9 days ago
config: powerpc-randconfig-r2100-20261231 (https://download.01.org/0day-ci/archive/20270102/20270102091932.2kZEUqEq-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 6fb355030bceb5b8d6740700b9202e2f3864d9a0)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20270102091932.2kZEUqEq-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/usb/gadget/udc/crg/crg-udc-ring.c:268:3-9: preceding lock on line 299
>> drivers/usb/gadget/udc/crg/crg-udc-ring.c:271:3-9: preceding lock on line 299
>> drivers/usb/gadget/udc/crg/crg-udc-ring.c:303:4-10: preceding lock on line 299

vim +268 drivers/usb/gadget/udc/crg/crg-udc-ring.c

d12b3cc31726a9 Petar Stepanovic 2026-12-24  229  
d12b3cc31726a9 Petar Stepanovic 2026-12-24  230  int crg_udc_process_event_ring(struct crg_gadget_dev *crg_udc, int index,
d12b3cc31726a9 Petar Stepanovic 2026-12-24  231  			       unsigned long *flags)
d12b3cc31726a9 Petar Stepanovic 2026-12-24  232  {
d12b3cc31726a9 Petar Stepanovic 2026-12-24  233  	struct crg_event_trb *event;
d12b3cc31726a9 Petar Stepanovic 2026-12-24  234  	struct crg_udc_event *udc_event;
d12b3cc31726a9 Petar Stepanovic 2026-12-24  235  	struct crg_uicr __iomem *uicr = crg_udc->uicr[index];
d12b3cc31726a9 Petar Stepanovic 2026-12-24  236  	u32 val;
d12b3cc31726a9 Petar Stepanovic 2026-12-24  237  	int ret;
d12b3cc31726a9 Petar Stepanovic 2026-12-24  238  	u32 generation;
d12b3cc31726a9 Petar Stepanovic 2026-12-24  239  	unsigned int processed = 0;
d12b3cc31726a9 Petar Stepanovic 2026-12-24  240  
d12b3cc31726a9 Petar Stepanovic 2026-12-24  241  	if (!uicr)
d12b3cc31726a9 Petar Stepanovic 2026-12-24  242  		return -ENODEV;
d12b3cc31726a9 Petar Stepanovic 2026-12-24  243  
d12b3cc31726a9 Petar Stepanovic 2026-12-24  244  	/* Do not touch the interrupter while the controller is resetting. */
d12b3cc31726a9 Petar Stepanovic 2026-12-24  245  	if (unlikely(crg_udc->resetting))
d12b3cc31726a9 Petar Stepanovic 2026-12-24  246  		return 0;
d12b3cc31726a9 Petar Stepanovic 2026-12-24  247  
d12b3cc31726a9 Petar Stepanovic 2026-12-24  248  	val = readl(&uicr->iman);
d12b3cc31726a9 Petar Stepanovic 2026-12-24  249  	val |= CRG_U3DC_IMAN_INT_PEND;
d12b3cc31726a9 Petar Stepanovic 2026-12-24  250  	writel(val, &uicr->iman);
d12b3cc31726a9 Petar Stepanovic 2026-12-24  251  
d12b3cc31726a9 Petar Stepanovic 2026-12-24  252  	udc_event = &crg_udc->udc_event[index];
d12b3cc31726a9 Petar Stepanovic 2026-12-24  253  	generation = udc_event->generation;
d12b3cc31726a9 Petar Stepanovic 2026-12-24  254  	/* Suspend drains this IRQ before it halts the controller. */
d12b3cc31726a9 Petar Stepanovic 2026-12-24  255  	while (udc_event->evt_dq_pt && !crg_udc->suspended) {
d12b3cc31726a9 Petar Stepanovic 2026-12-24  256  		event = udc_event->evt_dq_pt;
d12b3cc31726a9 Petar Stepanovic 2026-12-24  257  
d12b3cc31726a9 Petar Stepanovic 2026-12-24  258  		if (!crg_udc_event_owned(event, udc_event->ccs))
d12b3cc31726a9 Petar Stepanovic 2026-12-24  259  			break;
d12b3cc31726a9 Petar Stepanovic 2026-12-24  260  		/* Read the payload only after observing device ownership. */
d12b3cc31726a9 Petar Stepanovic 2026-12-24  261  		dma_rmb();
d12b3cc31726a9 Petar Stepanovic 2026-12-24  262  
d12b3cc31726a9 Petar Stepanovic 2026-12-24  263  		ret = crg_udc_handle_event(crg_udc, event, flags);
d12b3cc31726a9 Petar Stepanovic 2026-12-24  264  		/* The giveback callback may release the lock and reset the ring. */
d12b3cc31726a9 Petar Stepanovic 2026-12-24  265  		if (unlikely(generation != udc_event->generation ||
d12b3cc31726a9 Petar Stepanovic 2026-12-24  266  			     crg_udc->resetting || crg_udc->suspended ||
d12b3cc31726a9 Petar Stepanovic 2026-12-24  267  			     crg_udc->shutting_down || crg_udc->gadget_stopping))
d12b3cc31726a9 Petar Stepanovic 2026-12-24 @268  			return 0;
d12b3cc31726a9 Petar Stepanovic 2026-12-24  269  		if (ret == -ECONNRESET) {
d12b3cc31726a9 Petar Stepanovic 2026-12-24  270  			/* The disconnect path rebuilt and reprogrammed the ring. */
d12b3cc31726a9 Petar Stepanovic 2026-12-24  271  			return 0;
d12b3cc31726a9 Petar Stepanovic 2026-12-24  272  		}
d12b3cc31726a9 Petar Stepanovic 2026-12-24  273  		if (ret < 0)
d12b3cc31726a9 Petar Stepanovic 2026-12-24  274  			dev_dbg(crg_udc->dev, "failed to process event: %d\n",
d12b3cc31726a9 Petar Stepanovic 2026-12-24  275  				ret);
d12b3cc31726a9 Petar Stepanovic 2026-12-24  276  
d12b3cc31726a9 Petar Stepanovic 2026-12-24  277  		/* Consume malformed events so they cannot pin the ring head. */
d12b3cc31726a9 Petar Stepanovic 2026-12-24  278  		if (event == udc_event->evt_seg0_last_trb) {
d12b3cc31726a9 Petar Stepanovic 2026-12-24  279  			udc_event->ccs ^= 1;
d12b3cc31726a9 Petar Stepanovic 2026-12-24  280  			udc_event->evt_dq_pt = udc_event->event_ring.cpu_addr;
d12b3cc31726a9 Petar Stepanovic 2026-12-24  281  		} else {
d12b3cc31726a9 Petar Stepanovic 2026-12-24  282  			udc_event->evt_dq_pt++;
d12b3cc31726a9 Petar Stepanovic 2026-12-24  283  		}
d12b3cc31726a9 Petar Stepanovic 2026-12-24  284  		udc_event->dequeued++;
d12b3cc31726a9 Petar Stepanovic 2026-12-24  285  
d12b3cc31726a9 Petar Stepanovic 2026-12-24  286  		/*
d12b3cc31726a9 Petar Stepanovic 2026-12-24  287  		 * udc_event state is only re-read from crg_udc, never cached
d12b3cc31726a9 Petar Stepanovic 2026-12-24  288  		 * across this drop, so releasing and reacquiring the lock
d12b3cc31726a9 Petar Stepanovic 2026-12-24  289  		 * here is safe and lets other udc_lock users, and this CPU's
d12b3cc31726a9 Petar Stepanovic 2026-12-24  290  		 * other interrupts, make progress during a busy event ring.
d12b3cc31726a9 Petar Stepanovic 2026-12-24  291  		 */
d12b3cc31726a9 Petar Stepanovic 2026-12-24  292  		if (++processed % CRG_EVENT_RING_BATCH == 0) {
d12b3cc31726a9 Petar Stepanovic 2026-12-24  293  			crg_udc_update_erdp(crg_udc, index, 0);
d12b3cc31726a9 Petar Stepanovic 2026-12-24  294  			/* A busy ring may never be empty despite passing a reuse point. */
d12b3cc31726a9 Petar Stepanovic 2026-12-24  295  			if (crg_udc->deferred_trb_retries)
d12b3cc31726a9 Petar Stepanovic 2026-12-24  296  				crg_udc_retry_deferred_trbs(crg_udc);
d12b3cc31726a9 Petar Stepanovic 2026-12-24  297  			spin_unlock_irqrestore(&crg_udc->udc_lock, *flags);
d12b3cc31726a9 Petar Stepanovic 2026-12-24  298  			cond_resched();
d12b3cc31726a9 Petar Stepanovic 2026-12-24 @299  			spin_lock_irqsave(&crg_udc->udc_lock, *flags);
d12b3cc31726a9 Petar Stepanovic 2026-12-24  300  			if (unlikely(generation != udc_event->generation ||
d12b3cc31726a9 Petar Stepanovic 2026-12-24  301  				     crg_udc->resetting || crg_udc->suspended ||
d12b3cc31726a9 Petar Stepanovic 2026-12-24  302  				     crg_udc->shutting_down || crg_udc->gadget_stopping))
d12b3cc31726a9 Petar Stepanovic 2026-12-24  303  				return 0;
d12b3cc31726a9 Petar Stepanovic 2026-12-24  304  		}
d12b3cc31726a9 Petar Stepanovic 2026-12-24  305  	}
d12b3cc31726a9 Petar Stepanovic 2026-12-24  306  
d12b3cc31726a9 Petar Stepanovic 2026-12-24  307  	return crg_udc_update_erdp(crg_udc, index, CRG_U3DC_ERDPLO_EHB);
d12b3cc31726a9 Petar Stepanovic 2026-12-24  308  }
d12b3cc31726a9 Petar Stepanovic 2026-12-24  309  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
