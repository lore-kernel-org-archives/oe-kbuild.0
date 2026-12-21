Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.21
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797845414;
	b=gf1OVTLskE/vqWiYc0LBMcM0aBlyuvh4OcjJYZFMJE4pgF+KOiJmd6wRBCs9asYl1lDM
	 DniPWMR9p39LL017Xk8Iwht1J5UHqolNJmkcf3DgV33Eo3AKBeEJQIb41GyUTTu8sWmjB
	 L4SNbiNheCe6InsAulU6fSxpPbHklW0q7Bp0l3p77H7nGjMBD6EAk6VortcLrS7xqDZiW
	 joQNaC1P7/PLiAligjtX577UZF/cRdX4831r8gZ4+qWHt1NytB/ohd0cIDfCMW/dfRApG
	 5wQA5n16aeWKQsJRlPs7StoRpU4UeYrGWVEw2mDUMkIBrPBvPVy24n3YX6r+uOmqFsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797845414;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=7asesBvTnWD372CcRALiMlufwfkKS7UIGmSW3r0+fm0=;
	b=cWx4ghTNymgWjwVICDZ/gnosS+kUTO/K9MpyXTmEO9jUPAaM/oBHE+5/f2wsML5lnxhr
	 32/KOA37pExEmEHEHLlNSysA4xfTIqpsG/4W6sjJShJW4cucJEWhPGr6A1yvjj718/ZT1
	 1yTANfxBObejvsFD+2FD8xwhtcnBwy3Z6H0qaCzxLz7RCLcn9qqtlj++pwkujeLikvsu/
	 NoTe96ME9kkY7Z3NUEhaHertNZ7jEklYwU205onq1Opps2PECTW67FlLjNnLkiORry8nj
	 287oRa1OepBHu+/P+NPnd0sPcZEoO/6i5d8azEMYIUpC6X7kBCuDSKwzvyBUMJM8UBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mhGeBDpm;
	arc=none smtp.remote-ip=198.175.65.21
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.21])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0EEA606A337
	for <oe-kbuild@lists.linux.dev>; Mon, 21 Dec 2026 09:30:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0EEA606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mhGeBDpm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797845414; x=1829381414;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=7asesBvTnWD372CcRALiMlufwfkKS7UIGmSW3r0+fm0=;
  b=mhGeBDpm4yFwyt+jWaEn5tn9+STFpG6JUTudou9CpsZLuYlyRIkXv5MT
   bf/sKgUiiozGPNAMcwrYGwWZgFCoiJkNfjeiYWOp0VCpgokMBcu5wROk9
   ikQ3xOtCUapDkdhGx9vhPzSuafz7fWl9wfwnnyWwEjTl3BhKuPfdqZgPD
   yhBxRzu+rLcb28YAjS6ewNxrHj8AG2B9rseenjHJAjyVpvG8MsSTD2ghS
   rwyQR9BgM57n5pgq3oDmIoSBLM5M+DRDQHyG39VQ3qxIJRzP4DLVVDbTo
   V6xMj534ic6mJxEsDayyjKA6M0sZLd5VAHbswXwczbE7KCqlMnzX4kr1o
   g==;
X-CSE-ConnectionGUID: aEeDWdWCTtOlGMNaPhVRDw==
X-CSE-MsgGUID: 13IQnnCLSjiDYK9XbSUzBA==
X-IronPort-AV: E=McAfee;i="6800,10657,12002"; a="7059278"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7059278"
Received: from orviesa001.jf.intel.com ([10.64.159.141])
  by orvoesa113.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 01:30:12 -0800
X-CSE-ConnectionGUID: i6wGmlanTCOpjAHDQHIAPw==
X-CSE-MsgGUID: FCkomLBqSOOXAqgNpn19ug==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="18909559"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa001.jf.intel.com with ESMTP; 21 Dec 2026 01:30:11 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfZia-000000000Mp-1Gym;
	Mon, 21 Dec 2026 09:30:08 +0000
Date: Mon, 21 Dec 2026 10:29:33 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH v18 10/15] serial: 8250_omap: quiesce DMA IRQ handling
 before shutdown
Message-ID: <20261221102616.zPDhGdEB-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261218-submit-serial-8250-dma-cancel-v1-v18-10-02f62c3f636f@gmail.com>
References: <20261218-submit-serial-8250-dma-cancel-v1-v18-10-02f62c3f636f@gmail.com>
TO: James Hilliard <james.hilliard1@gmail.com>
TO: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
TO: Jiri Slaby <jirislaby@kernel.org>
TO: Raul E Rangel <rrangel@chromium.org>
TO: "Ilpo Järvinen" <ilpo.jarvinen@linux.intel.com>
TO: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
TO: Heikki Krogerus <heikki.krogerus@linux.intel.com>
TO: Tony Lindgren <tony@atomide.com>
TO: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
TO: Richard Genoud <richard.genoud@bootlin.com>
TO: Nicolas Ferre <nicolas.ferre@microchip.com>
TO: Alexandre Belloni <alexandre.belloni@bootlin.com>
TO: Claudiu Beznea <claudiu.beznea@tuxon.dev>
TO: Jacky Huang <ychuang3@nuvoton.com>
TO: "Shan-Chun Hung" <schung@nuvoton.com>
TO: "Pali Rohár" <pali@kernel.org>
TO: Frank Li <Frank.Li@nxp.com>
TO: Sascha Hauer <s.hauer@pengutronix.de>
TO: Pengutronix Kernel Team <kernel@pengutronix.de>
TO: Fabio Estevam <festevam@gmail.com>
TO: "Maciej W. Rozycki" <macro@orcam.me.uk>
TO: Timur Tabi <timur@kernel.org>
TO: Matthias Brugger <matthias.bgg@gmail.com>
TO: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
TO: John Keeping <jkeeping@inmusicbrands.com>
TO: "Matwey V. Kornilov" <matwey@sai.msu.ru>
TO: Lino Sanfilippo <l.sanfilippo@kunbus.com>
TO: Patrice Chotard <patrice.chotard@foss.st.com>
TO: Vignesh Raghavendra <vigneshr@ti.com>
TO: Peter Ujfalusi <peter.ujfalusi@ti.com>
TO: Florian Fainelli <florian.fainelli@broadcom.com>

Hi James,

kernel test robot noticed the following build warnings:

[auto build test WARNING on tty/tty-testing]
[also build test WARNING on tty/tty-next]
[cannot apply to tty/tty-linus usb/usb-testing usb/usb-next usb/usb-linus vkoul-dmaengine/next linus/master v7.4 next-20261218]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/James-Hilliard/dmaengine-mediatek-report-unread-UART-RX-bytes-before-the-interrupt/20261218-213251
base:   https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-testing
patch link:    https://lore.kernel.org/r/20261218-submit-serial-8250-dma-cancel-v1-v18-10-02f62c3f636f%40gmail.com
patch subject: [PATCH v18 10/15] serial: 8250_omap: quiesce DMA IRQ handling before shutdown
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: arm64-randconfig-2200-20261221 (https://download.01.org/0day-ci/archive/20261221/20261221102616.zPDhGdEB-lkp@intel.com/config)
compiler: aarch64-linux-gcc (GCC) 12.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261221102616.zPDhGdEB-lkp@intel.com/

smatch warnings:
drivers/tty/serial/8250/8250_omap.c:1381 omap_8250_dma_handle_irq() warn: inconsistent returns '&port->lock'.

vim +1381 drivers/tty/serial/8250/8250_omap.c

c26389f998a865 Vignesh Raghavendra       2020-03-19  1328  
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1329  /*
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1330   * This is mostly serial8250_handle_irq(). We have a slightly different DMA
0927c649230a96 Yu Jiaoliang              2024-09-29  1331   * hook for RX/TX and need different logic for them in the ISR. Therefore we
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1332   * use the default routine in the non-DMA case and this one for with DMA.
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1333   */
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1334  static int omap_8250_dma_handle_irq(struct uart_port *port)
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1335  {
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1336  	struct uart_8250_port *up = up_to_u8250p(port);
20ca8be9ad2e05 Jiri Slaby (SUSE          2025-06-11  1337) 	struct omap8250_priv *priv = port->private_data;
f8ba5680a56be6 Ilpo Järvinen             2022-06-24  1338  	u16 status;
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1339  	u8 iir;
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1340  
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1341  	iir = serial_port_in(port, UART_IIR);
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1342  	if (iir & UART_IIR_NO_INT) {
c6689dfd877991 Vignesh Raghavendra       2020-03-19  1343  		return IRQ_HANDLED;
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1344  	}
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1345  
e4a137586d7618 Thomas Gleixner           2023-09-14  1346  	uart_port_lock(port);
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1347  
eba770cdc2558a James Hilliard            2026-12-18  1348  	if (up->dma->shutting_down) {
eba770cdc2558a James Hilliard            2026-12-18  1349  		uart_port_unlock(port);
eba770cdc2558a James Hilliard            2026-12-18  1350  		return IRQ_HANDLED;
eba770cdc2558a James Hilliard            2026-12-18  1351  	}
eba770cdc2558a James Hilliard            2026-12-18  1352  
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1353  	status = serial_port_in(port, UART_LSR);
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1354  
c6bb057418876c Ronald Wahl               2023-11-01  1355  	if ((iir & 0x3f) != UART_IIR_THRI) {
c26389f998a865 Vignesh Raghavendra       2020-03-19  1356  		if (priv->habit & UART_HAS_EFR2)
c26389f998a865 Vignesh Raghavendra       2020-03-19  1357  			am654_8250_handle_rx_dma(up, iir, status);
c26389f998a865 Vignesh Raghavendra       2020-03-19  1358  		else
c26389f998a865 Vignesh Raghavendra       2020-03-19  1359  			status = omap_8250_handle_rx_dma(up, iir, status);
c6bb057418876c Ronald Wahl               2023-11-01  1360  	}
c26389f998a865 Vignesh Raghavendra       2020-03-19  1361  
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1362  	serial8250_modem_status(up);
6e4713b495bf26 James Hilliard            2026-12-18  1363  	/* RS-485 can leave THRI enabled until the shifter is empty. */
6e4713b495bf26 James Hilliard            2026-12-18  1364  	if ((status & UART_LSR_THRE) && (up->ier & UART_IER_THRI)) {
20ca8be9ad2e05 Jiri Slaby (SUSE          2025-06-11  1365) 		if (uart_tx_stopped(port) ||
20ca8be9ad2e05 Jiri Slaby (SUSE          2025-06-11  1366) 		    kfifo_is_empty(&port->state->port.xmit_fifo)) {
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1367  			up->dma->tx_err = 0;
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1368  			serial8250_tx_chars(up);
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1369  		} else  {
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1370  			/*
0927c649230a96 Yu Jiaoliang              2024-09-29  1371  			 * try again due to an earlier failure which
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1372  			 * might have been resolved by now.
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1373  			 */
a86f50ed35a885 Peter Hurley              2016-04-09  1374  			if (omap_8250_tx_dma(up))
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1375  				serial8250_tx_chars(up);
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1376  		}
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1377  	}
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1378  
75f4e830fa9c47 Johan Hovold              2021-04-16  1379  	uart_unlock_and_check_sysrq(port);
75f4e830fa9c47 Johan Hovold              2021-04-16  1380  
77285243a68fec Sebastian Andrzej Siewior 2014-09-29 @1381  	return 1;
77285243a68fec Sebastian Andrzej Siewior 2014-09-29  1382  }
0a0661ddb8fc92 Sebastian Andrzej Siewior 2014-09-29  1383  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
