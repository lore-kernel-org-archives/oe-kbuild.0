Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798212471;
	b=liod+Y3vaF98jVQSvYNYSvRbHHDpvRno5OrpL+W+eus+5p1ujy7Yr98K5kPLg7nkpeM6
	 kWIAJYx1KC09TF+0msXpqsjlXH3cv3rV6R4hdOHi2Fup0mPmFyzVlheIlLtXKuL6H1GXb
	 WonsYyNEaTrTC7V4V4o4D+icheqKOAdaKN+e44/ceCS7rSdRjkXvUy8PurIOvUMs9Y6OJ
	 DuwVlmMes2LSC92psJCaBNfUhtY4V6TK+Bt1fP4/XiOUeiswFBXFqt4+r2dvs5G4NSFUl
	 v+btu7GQbM8Vq998fdvaJAclto0bL0irRfjdhPqck7UN5ab9n47E2x3Ls4aW/iTrUtQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798212471;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=tu+7d4k2LcygXnt9xF7MDCiTqvCfOQMcNej2obuZ2bo=;
	b=WRufGGBPzSyymsuQN04KJQVhUfd6dmGeotXpOEdbzR7hBQakHZqKKy4ydsL7/8QnJPMo
	 x7PcLuxDqa2+H6z8Ob2n7boPcc7CEOruoTJAKTQdmN2a4wC17WnZkKxftlJpUo4hHwYEb
	 Jz2phO2fiKepSXlHIUYfaLqtBg3/aLledlN9EKPL8/Yw3MHmkrf34cgd3Zs5InyLjZ9Qi
	 HdlDEGmewiSBouoA+mCpR2X/4G06fckBrK+u3+OV6fxC9/Fq9PH7n+FxHTIg2UW6GUnW4
	 DXM8KpPxVcN+rw2d2Pyb4TKSfisONMs2FhCW0FCnvTAEYSSXaB4QSKFLFL6+BdscT0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EeuTZmgd;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E9248606A31F
	for <oe-kbuild@lists.linux.dev>; Fri, 25 Dec 2026 15:27:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E9248606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=EeuTZmgd
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798212471; x=1829748471;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=5eS2jfRR5Dy79BnU+RhcdsRBBCWUJLnU/qipXMAhYAo=;
  b=EeuTZmgdqbIQYPBlmayYy0Kty1veSW76IiDpmI6ruBPZCIOYJvlz5Al1
   62H0cuq6pikoSGjqC9LlajICB95CtUGJqBf8K/L7ZnGI76zkOpx2cJ8WO
   ZBFxRAC5BtXvReOyV9GvujDu2s1Tzcz3JKCPp6M9/NGiyJ686w528qh/M
   /PwwcebNgUOI20KWhKUuIWzlaHWpQtPIB13Z0GOREh2WRY/Gj1hsQLrzQ
   DCI5T3EKQfNwZ9VfErnbWMN68/WhG/PCAtDufboj9AXD2l3Q7dbAa76zj
   X2zQtq03TqqFOzuNf//oTgOVMJRamBbV7X8xCmE1tZJDujgKWtRd7T0l2
   g==;
X-CSE-ConnectionGUID: YHwyvA5YS/+oRYZr3H8I/A==
X-CSE-MsgGUID: 82ONj/MjSxKU1WasaCiHIg==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="274741"
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="274741"
Received: from fmviesa011.fm.intel.com ([10.60.135.151])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 25 Dec 2026 07:27:50 -0800
X-CSE-ConnectionGUID: A4apcRu/Qym53UrqsA3/cQ==
X-CSE-MsgGUID: EoMtdex+Qm2LUQre9KuRZQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,126,1794902400"; 
   d="scan'208";a="21471390"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa011.fm.intel.com with ESMTP; 25 Dec 2026 07:27:50 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xh7Cs-000000002SR-3Kwd;
	Fri, 25 Dec 2026 15:27:46 +0000
Date: Fri, 25 Dec 2026 16:26:51 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH v9 6/6] usb: gadget: udc: crg: Add core driver and build
 integration
Message-ID: <20261225161957.WCgrMkWX-lkp@intel.com>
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

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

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
:::::: branch date: 25 hours ago
:::::: commit date: 25 hours ago
config: alpha-randconfig-2200-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225161957.WCgrMkWX-lkp@intel.com/config)
compiler: alpha-linux-gcc (GCC) 11.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261225161957.WCgrMkWX-lkp@intel.com/

smatch warnings:
drivers/usb/gadget/udc/crg/crg-udc-ep0.c:221 crg_udc_abort_ep0_for_setup() warn: missing unwind goto?
drivers/usb/gadget/udc/crg/crg-udc-ep0.c:503 crg_udc_prepare_for_setup() warn: missing unwind goto?
drivers/usb/gadget/udc/crg/crg-udc-core.c:653 crg_udc_shutdown() warn: mixing irqsave and irq
drivers/usb/gadget/udc/crg/crg-udc-core.c:716 crg_udc_suspend() warn: mixing irqsave and irq

vim +221 drivers/usb/gadget/udc/crg/crg-udc-ep0.c

9d18bc5df4d8600 Petar Stepanovic 2026-12-24  152  
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  153  /*
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  154   * Abort the current EP0 control transfer when a new SETUP packet arrives.
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  155   *
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  156   * A SETUP packet is allowed to abort any in-progress control transfer. Do
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  157   * not defer the new SETUP until the old transfer completes: doing so leaves
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  158   * the old request on the EP0 software queue and subsequent gadget requests
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  159   * are rejected as "queue not empty".
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  160   *
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  161   * The controller's EP0 ring is reinitialized at the ring start, making all
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  162   * TRBs belonging to the aborted control transfer stale. The new SETUP is
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  163   * then handled immediately with a fresh setup tag.
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  164   */
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  165  int crg_udc_abort_ep0_for_setup(struct crg_gadget_dev *crg_udc)
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  166  {
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  167  	struct crg_udc_ep *udc_ep0 = &crg_udc->udc_ep[0];
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  168  	struct crg_uccr __iomem *uccr = crg_udc->uccr;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  169  	dma_addr_t dqptaddr;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  170  	u32 generation;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  171  	u32 tmp;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  172  	int ret;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  173  
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  174  	/* A disconnect has stopped RUN. Reconnection rebuilds EP0 first. */
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  175  	if (!crg_udc_session_ready(crg_udc))
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  176  		return -ESHUTDOWN;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  177  	if (crg_udc_ep0_port_change_pending(crg_udc))
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  178  		return -ECONNRESET;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  179  
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  180  	/*
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  181  	 * A new SETUP is allowed to abort the current control transfer.
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  182  	 * Keep EP0 in ABORTING for the complete stop/nuke/reinitialize
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  183  	 * sequence. crg_udc_req_done() drops udc_lock while invoking the gadget
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  184  	 * callback, so the callback may re-enter the UDC during the nuke.
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  185  	 */
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  186  	udc_ep0->generation++;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  187  	crg_udc->setup_status = WAIT_FOR_SETUP;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  188  	crg_udc->ep0_state = EP0_STATE_ABORTING;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  189  
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  190  	/*
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  191  	 * Stop EP0 before touching the transfer ring. The controller may still
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  192  	 * own the old TRBs even when no EP0 request is running from the gadget's
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  193  	 * point of view. Do not clear the DMA-visible ring until the hardware
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  194  	 * reports that EP0 is no longer running.
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  195  	 */
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  196  	ret = crg_udc_issue_command(crg_udc, CRG_CMD_STOP_EP, BIT(0), 0);
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  197  	if (ret) {
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  198  		dev_err(crg_udc->dev,
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  199  			"failed to stop EP0 for SETUP abort: %d\n", ret);
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  200  		goto recover;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  201  	}
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  202  
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  203  	ret = readl_poll_timeout_atomic(&uccr->ep_running, tmp, !(tmp & BIT(0)),
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  204  					10, 10000);
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  205  	if (ret) {
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  206  		dev_err(crg_udc->dev, "timeout stopping EP0 for SETUP abort\n");
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  207  		goto recover;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  208  	}
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  209  
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  210  	udc_ep0->ep_state = EP_STATE_STOPPED;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  211  	/* Complete requests belonging to the aborted control transfer. */
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  212  	generation = udc_ep0->generation;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  213  	crg_udc_ep_nuke(udc_ep0, -ECONNRESET);
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  214  	/*
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  215  	 * Giveback drops udc_lock. A port change can be recorded before
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  216  	 * the endpoint generation changes.
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  217  	 */
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  218  	if (!crg_udc_gadget_ready(crg_udc) ||
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  219  	    generation != udc_ep0->generation ||
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  220  	    crg_udc_ep0_port_change_pending(crg_udc))
9d18bc5df4d8600 Petar Stepanovic 2026-12-24 @221  		return -ECONNRESET;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  222  
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  223  	if (!udc_ep0->first_trb || !udc_ep0->tran_ring_info.cpu_addr) {
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  224  		ret = -ENODEV;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  225  		goto recover;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  226  	}
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  227  
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  228  	/*
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  229  	 * The controller has stopped consuming EP0 TRBs. It is now safe to
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  230  	 * discard the old transfer descriptors and restart the ring from its
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  231  	 * beginning. No ring memory is freed here.
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  232  	 */
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  233  	memset(udc_ep0->first_trb, 0, udc_ep0->tran_ring_info.len);
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  234  	udc_ep0->enq_pt = udc_ep0->first_trb;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  235  	udc_ep0->deq_pt = udc_ep0->first_trb;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  236  	udc_ep0->pcs = 1;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  237  	udc_ep0->tran_ring_full = false;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  238  	crg_udc_setup_link_trb(udc_ep0->last_trb,
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  239  			       udc_ep0->tran_ring_info.dma_addr);
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  240  
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  241  	/* Make the new ring contents visible before handing the ring to HW. */
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  242  	dma_wmb();
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  243  
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  244  	dqptaddr = crg_udc_tran_trb_virt_to_dma(udc_ep0, udc_ep0->first_trb);
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  245  	if (dma_mapping_error(crg_udc->dev, dqptaddr)) {
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  246  		ret = -EIO;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  247  		goto recover;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  248  	}
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  249  
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  250  	ret = crg_udc_init_ep0_cmd(udc_ep0, dqptaddr);
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  251  	if (ret) {
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  252  		dev_err(crg_udc->dev,
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  253  			"failed to reinitialize EP0 for SETUP: %d\n", ret);
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  254  		goto recover;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  255  	}
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  256  
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  257  	udc_ep0->ep_state = EP_STATE_RUNNING;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  258  	crg_udc->ep0_state = EP0_STATE_IDLE;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  259  	return 0;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  260  
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  261  recover:
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  262  	crg_udc->ep0_state = EP0_STATE_ERROR;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  263  	crg_udc_schedule_endpoint_recovery(crg_udc);
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  264  	return ret;
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  265  }
9d18bc5df4d8600 Petar Stepanovic 2026-12-24  266  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
