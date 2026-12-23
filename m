Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798061261;
	b=0qDyYvnEtrMiAi4+OOvZTJqGdcE7N/fytnrJrEpgkWF8VSfv13JEw0SB2TA7sQYrRbaE
	 +ZUtUlXwqK4diEwB/iOyn/aczFG6u1HadrEDqcsH7Y2tsNYqvkVLu9s7hKqJuL+rBBJwm
	 SbYP/hl/YNuXK59j1dP/STohrJfUkfu2kKdgApymemethQ6mxJzsA5g+RWPAVX0qGkHnX
	 SIJW3wUHzOov7NZR8+qlso1OYVKP18lm4MLx6ZZ5G4+dR46sBJqMNUXbOT0b9yQTVBq4C
	 WCnMiiX/F5icPSgP5CWBXWNzy9UAiew/i1rNO27xDanou9lTe2yMOKJZLCBxfG8KpOQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798061261;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=g563s21wK4Qm9Nk1w4aWlcUcbC7O1G8QLm9uW+CNhkU=;
	b=lRuTYDe3EkTi4/O+EZm8bO69OxvbfUm0TvAldj+gsf+I4JIrTjDIqhribYYq/KU3euSR
	 JKFIJRdTTzD8aaYjnVZg/hi8Jlg/OZJ/yj5I2DrxE8jJofppRmrjpVODcIdeeX7ZkpmjH
	 1IUwlySs7YaVKZRCP4hVjqiCJItZ/Pt/EG7W8YpTyTNQNROb0W5aq6dxK5iagoMEKXQUJ
	 1tA02/DLXJXZuCvi2wc3TrMT3eFMC8GbI56dgiqev/+5Fbhu5orgB/r4hspAmgPy/N18Y
	 LGMNwjY1+JU8Ky+ZVrRVS/a9LvH1Hw6+tTNtIC+kg8ZZ3lQndI0pZh4HpE3BBkFn31Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XLMgnAhm;
	arc=none smtp.remote-ip=192.198.163.4
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.4])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3728C606A333
	for <oe-kbuild@lists.linux.dev>; Wed, 23 Dec 2026 21:27:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3728C606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=XLMgnAhm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798061261; x=1829597261;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=n09fSmgJ5CWBxTE48z1S9U79v2KHbn6/W1Ufm9rqJNc=;
  b=XLMgnAhmdo0tWUIO1HJ5USAjjGaxDVWpv8BqbXA2trDu/ZZ6y8MMIAPn
   iJpZIQbTqiwit691tU5OiX3XpYVDj6SekT+u4pv0n1vN/xjBKQAOSj6DO
   NWIodCE7+HqPqKG8RRFM8n5y6PEOBW6ALIqUvjo7w28rSWH/1cWODdh2q
   LcFjKZjmMoNqYjhg1hWl6O0CiaIZYXA/Llmu/u7iC/KIc3DsfTUhr/MNl
   17SyyQtqMBTVrIKzrY7mh84P6zM8xvPO55DXgtOF8PLAzOi6TKV/SOTwC
   +v99WUM9W49e6wYCWiyXLHamCDJdXyFnTEbBKeFh1Zj3zME+4GeE8DOZl
   Q==;
X-CSE-ConnectionGUID: gYevLzHSR7mhiCmyenjBTA==
X-CSE-MsgGUID: p0BXyXu3R1yZTnFMeDRPxw==
X-IronPort-AV: E=McAfee;i="6800,10657,12005"; a="1934210"
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="1934210"
Received: from fmviesa008.fm.intel.com ([10.60.135.148])
  by fmvoesa114.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 23 Dec 2026 13:27:40 -0800
X-CSE-ConnectionGUID: zcRjaJZLTXSTKbWz0NQE4Q==
X-CSE-MsgGUID: +H5ekc9PTOGLxEPdxgRgGg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,123,1794902400"; 
   d="scan'208";a="19324642"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa008.fm.intel.com with ESMTP; 23 Dec 2026 13:27:38 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgTs0-000000001Tv-2Tsz;
	Wed, 23 Dec 2026 21:27:36 +0000
Date: Wed, 23 Dec 2026 22:27:07 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH v19 26/26] serial: 8250: defer DMA cleanup if a channel
 fails to stop
Message-ID: <20261223222230.1x2YgDSM-lkp@intel.com>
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
In-Reply-To: <20261222-submit-serial-8250-dma-cancel-v1-v19-26-40097e38d7bc@gmail.com>
References: <20261222-submit-serial-8250-dma-cancel-v1-v19-26-40097e38d7bc@gmail.com>
TO: James Hilliard <james.hilliard1@gmail.com>
TO: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>
TO: Jiri Slaby <jirislaby@kernel.org>
CC: linux-serial@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: James Hilliard <james.hilliard1@gmail.com>
CC: Raul E Rangel <rrangel@chromium.org>
CC: "Ilpo Järvinen" <ilpo.jarvinen@linux.intel.com>
CC: Andy Shevchenko <andriy.shevchenko@linux.intel.com>
CC: Matthias Brugger <matthias.bgg@gmail.com>
CC: AngeloGioacchino Del Regno <angelogioacchino.delregno@collabora.com>
CC: linux-arm-kernel@lists.infradead.org
CC: linux-mediatek@lists.infradead.org
CC: Tony Lindgren <tony@atomide.com>
CC: Sebastian Andrzej Siewior <bigeasy@linutronix.de>
CC: Heikki Krogerus <heikki.krogerus@linux.intel.com>

Hi James,

kernel test robot noticed the following build warnings:

[auto build test WARNING on c8b3ebc879ac946457c9c316eec02c249f79c07d]

url:    https://github.com/intel-lab-lkp/linux/commits/James-Hilliard/serial-8250-prevent-DMA-callbacks-from-restarting-a-closing-port/20261222-203143
base:   c8b3ebc879ac946457c9c316eec02c249f79c07d
patch link:    https://lore.kernel.org/r/20261222-submit-serial-8250-dma-cancel-v1-v19-26-40097e38d7bc%40gmail.com
patch subject: [PATCH v19 26/26] serial: 8250: defer DMA cleanup if a channel fails to stop
:::::: branch date: 18 hours ago
:::::: commit date: 18 hours ago
config: m68k-randconfig-2200-20261223 (https://download.01.org/0day-ci/archive/20261223/20261223222230.1x2YgDSM-lkp@intel.com/config)
compiler: m68k-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261223222230.1x2YgDSM-lkp@intel.com/

smatch warnings:
drivers/tty/serial/8250/8250_port.c:2855 serial8250_do_shutdown() error: we previously assumed 'up->dma' could be null (see line 2809)

vim +2855 drivers/tty/serial/8250/8250_port.c

dfdc58b21dd39cf James Hilliard    2026-12-22  2794  
b6830f6df8914fa Peter Hurley      2015-06-27  2795  void serial8250_do_shutdown(struct uart_port *port)
b6830f6df8914fa Peter Hurley      2015-06-27  2796  {
b6830f6df8914fa Peter Hurley      2015-06-27  2797  	struct uart_8250_port *up = up_to_u8250p(port);
f132703c1af61b5 James Hilliard    2026-12-22  2798  	bool keep_rx = serial8250_keep_rx(port);
dfdc58b21dd39cf James Hilliard    2026-12-22  2799  	bool dma_released;
59a33d83bbe6d73 Ilpo Järvinen     2026-02-03  2800  	u32 lcr;
b6830f6df8914fa Peter Hurley      2015-06-27  2801  
b6830f6df8914fa Peter Hurley      2015-06-27  2802  	serial8250_rpm_get(up);
b6830f6df8914fa Peter Hurley      2015-06-27  2803  	/*
b6830f6df8914fa Peter Hurley      2015-06-27  2804  	 * Disable interrupts from this port
d0b309a5d3f4648 John Ogness       2023-05-25  2805  	 *
d0b309a5d3f4648 John Ogness       2023-05-25  2806  	 * Synchronize UART_IER access against the console.
b6830f6df8914fa Peter Hurley      2015-06-27  2807  	 */
b339809edda1593 Jiri Slaby (SUSE  2025-08-14  2808) 	scoped_guard(uart_port_lock_irqsave, port) {
f132703c1af61b5 James Hilliard    2026-12-22 @2809  		if (up->dma) {
8a1c528c23c06ab James Hilliard    2026-12-22  2810  			if (up->dma->rx_running && !up->dma->rx_pause_pending &&
8a1c528c23c06ab James Hilliard    2026-12-22  2811  			    up->dma->finish_rx_dma)
8a1c528c23c06ab James Hilliard    2026-12-22  2812  				up->dma->finish_rx_dma(up);
f132703c1af61b5 James Hilliard    2026-12-22  2813  			up->dma->shutting_down = true;
f132703c1af61b5 James Hilliard    2026-12-22  2814  		}
b6830f6df8914fa Peter Hurley      2015-06-27  2815  		up->ier = 0;
b6830f6df8914fa Peter Hurley      2015-06-27  2816  		serial_port_out(port, UART_IER, 0);
b339809edda1593 Jiri Slaby (SUSE  2025-08-14  2817) 	}
611e0d83a837243 Peter Hurley      2016-01-10  2818  
611e0d83a837243 Peter Hurley      2016-01-10  2819  	synchronize_irq(port->irq);
b6830f6df8914fa Peter Hurley      2015-06-27  2820  
dfdc58b21dd39cf James Hilliard    2026-12-22  2821  	/* A failed stop leaves the FIFO and data registers owned by DMA. */
dfdc58b21dd39cf James Hilliard    2026-12-22  2822  	dma_released = serial8250_release_dma(up, keep_rx);
0eb5a338ba0a50d James Hilliard    2026-12-22  2823  	serial8250_em485_finish_shutdown(up);
0eb5a338ba0a50d James Hilliard    2026-12-22  2824  
b339809edda1593 Jiri Slaby (SUSE  2025-08-14  2825) 	scoped_guard(uart_port_lock_irqsave, port) {
dfdc58b21dd39cf James Hilliard    2026-12-22  2826  		up->lcr &= ~UART_LCR_SBC;
dfdc58b21dd39cf James Hilliard    2026-12-22  2827  		if (dma_released) {
b6830f6df8914fa Peter Hurley      2015-06-27  2828  			if (port->flags & UPF_FOURPORT) {
b6830f6df8914fa Peter Hurley      2015-06-27  2829  				/* reset interrupts on the AST Fourport board */
b6830f6df8914fa Peter Hurley      2015-06-27  2830  				inb((port->iobase & 0xfe0) | 0x1f);
b6830f6df8914fa Peter Hurley      2015-06-27  2831  				port->mctrl |= TIOCM_OUT1;
dfdc58b21dd39cf James Hilliard    2026-12-22  2832  			} else {
b6830f6df8914fa Peter Hurley      2015-06-27  2833  				port->mctrl &= ~TIOCM_OUT2;
dfdc58b21dd39cf James Hilliard    2026-12-22  2834  			}
b6830f6df8914fa Peter Hurley      2015-06-27  2835  
b6830f6df8914fa Peter Hurley      2015-06-27  2836  			serial8250_set_mctrl(port, port->mctrl);
59a33d83bbe6d73 Ilpo Järvinen     2026-02-03  2837  
dfdc58b21dd39cf James Hilliard    2026-12-22  2838  			/* Even an LCR write can trigger FIFO recovery on DW. */
59a33d83bbe6d73 Ilpo Järvinen     2026-02-03  2839  			lcr = serial_port_in(port, UART_LCR);
dfdc58b21dd39cf James Hilliard    2026-12-22  2840  			serial_port_out(port, UART_LCR, lcr & ~UART_LCR_SBC);
b6830f6df8914fa Peter Hurley      2015-06-27  2841  			serial8250_clear_fifos(up);
dfdc58b21dd39cf James Hilliard    2026-12-22  2842  			serial_port_in(port, UART_RX);
dfdc58b21dd39cf James Hilliard    2026-12-22  2843  		} else {
b6830f6df8914fa Peter Hurley      2015-06-27  2844  			/*
dfdc58b21dd39cf James Hilliard    2026-12-22  2845  			 * Only change the break bit. Even when the stop failed,
dfdc58b21dd39cf James Hilliard    2026-12-22  2846  			 * the hardware must not keep sending break after close.
dfdc58b21dd39cf James Hilliard    2026-12-22  2847  			 * Do not reset FIFOs or read data registers owned by DMA.
b6830f6df8914fa Peter Hurley      2015-06-27  2848  			 */
dfdc58b21dd39cf James Hilliard    2026-12-22  2849  			lcr = serial_port_in(port, UART_LCR);
dfdc58b21dd39cf James Hilliard    2026-12-22  2850  			if (lcr & UART_LCR_SBC)
dfdc58b21dd39cf James Hilliard    2026-12-22  2851  				serial_port_out(port, UART_LCR,
dfdc58b21dd39cf James Hilliard    2026-12-22  2852  						lcr & ~UART_LCR_SBC);
dfdc58b21dd39cf James Hilliard    2026-12-22  2853  		}
dfdc58b21dd39cf James Hilliard    2026-12-22  2854  	}
dfdc58b21dd39cf James Hilliard    2026-12-22 @2855  	if (!dma_released && up->dma->break_clear_failed)
dfdc58b21dd39cf James Hilliard    2026-12-22  2856  		serial8250_retry_break_clear(up);
e0a368ae79531ff Ilpo Järvinen     2026-02-03  2857  	/*
e0a368ae79531ff Ilpo Järvinen     2026-02-03  2858  	 * LCR writes on DW UART can trigger late (unmaskable) IRQs.
e0a368ae79531ff Ilpo Järvinen     2026-02-03  2859  	 * Handle them before releasing the handler.
e0a368ae79531ff Ilpo Järvinen     2026-02-03  2860  	 */
e0a368ae79531ff Ilpo Järvinen     2026-02-03  2861  	synchronize_irq(port->irq);
e0a368ae79531ff Ilpo Järvinen     2026-02-03  2862  
b6830f6df8914fa Peter Hurley      2015-06-27  2863  	serial8250_rpm_put(up);
b6830f6df8914fa Peter Hurley      2015-06-27  2864  
b6830f6df8914fa Peter Hurley      2015-06-27  2865  	up->ops->release_irq(up);
b6830f6df8914fa Peter Hurley      2015-06-27  2866  }
b6830f6df8914fa Peter Hurley      2015-06-27  2867  EXPORT_SYMBOL_GPL(serial8250_do_shutdown);
b6830f6df8914fa Peter Hurley      2015-06-27  2868  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
