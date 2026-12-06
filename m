Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796556478;
	b=dq4xcOU22rAW/B20t7T+Ui4KqLyzqYdndd24OnEQ8Jtg/qTzxKPuHE3z4TbYrA68xG2L
	 Lhf9kLzh5L+TCLTXxcZQ0h0XglovTdPNxl4auwTj3XqTg3N8M67PPYBZqygKdQ3L04YlD
	 XiU9Uwdc/m2MPhcL0kkus4FZAzSgXghxJ61pNjfujnytcKSYyglJ2s56OBDHMNTWWAFYM
	 KCQctTzgeHSrS1rrmMzyX1MGrJjO16M65Ya8EPJFX5rO4tXLYt5wvvV48eqtqBIEmwrqc
	 h1A6wTqg+1YIB2oNqVojB8+ApDPZskXak4K4We64JU6qOon35FCmE5Q57BSDkrCHGsw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796556478;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=pKt+Cy293QAvkZAcvD6tnA+qb2Zm0rpRm5Wdu4Xtyp4=;
	b=3c6WKyOAmvlMJ/KEpcb6W0c2WPvFDoYQxENR1JsPRDBrL0bKvY7o5iutr4HEGlQb2owm
	 v4pPmMYaqiRz8F3nfK1aqxmtHzjcjULa22vO2h/55Yul/ICSuHCikO/U3ycGZ7Ktf4p/K
	 zvPhhOcixMZN7/cOjZAP2D6TjohFTV9pp2fAg+nIzDQUxQoEanJFAk58O/Zly+UWYXlT9
	 C7Asdtb3LZuGuaVqiVLorNJb45zxrKiZkTRqglfgd++YC+FxW6pJuZRmK7keDbKLGbKbT
	 k6MeiDrBibVMgmJbnOCDFq1NYWyARLbIkwWgUvhVnMajcv8f5kTDC9rdyXrwXizUSxA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cAdvZH1G;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C31BA606A6A5
	for <oe-kbuild@lists.linux.dev>; Sun,  6 Dec 2026 11:27:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C31BA606A6A5
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=cAdvZH1G
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796556478; x=1828092478;
  h=date:from:to:cc:subject:message-id;
  bh=pKt+Cy293QAvkZAcvD6tnA+qb2Zm0rpRm5Wdu4Xtyp4=;
  b=cAdvZH1G7UnaEknOk/DUSvDdsKxOYFkFR7lewJiEzy8Zdf/uqQ0rjLzd
   A9b8LCyyn7jRkseGmKirz9t5ya2bQurS6KE+/Fc8mQdL1t+7F5kEJAeaT
   TpzA86J+TlE03r6hRdTB007nJTFQsm3NkNzoVVSN2OMi2LfD5CVbG+9Ny
   wRVZSUO8A1y8KAJhwITNPEY+cew+seUotIsPVo0kpyiTj3U7DT2RPoR3Q
   DEpaB2W2yNS5jvZ4pABmlBsM1a6CJ8/Sl5rRtfYkER72wqUJVCJRfUWxM
   HwdEH3TNH5pQ+pSS2bFvsIq1+bO07lVPJoUZkoJb4uUpF1I80NDNK9424
   g==;
X-CSE-ConnectionGUID: SLUQeRP1RqqVncOaV94QDA==
X-CSE-MsgGUID: dAHtvOtUQqG59Z4qmEv6Fg==
X-IronPort-AV: E=McAfee;i="6800,10657,11988"; a="5384252"
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="5384252"
Received: from orviesa007.jf.intel.com ([10.64.159.147])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 06 Dec 2026 03:27:54 -0800
X-CSE-ConnectionGUID: /Stn0A9TQS+tx705e0bISw==
X-CSE-MsgGUID: yfPDQXYUQPipBnMv+9nTxg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,81,1794902400"; 
   d="scan'208";a="14498758"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa007.jf.intel.com with ESMTP; 06 Dec 2026 03:27:53 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaAPH-000000004tm-0EEN;
	Sun, 06 Dec 2026 11:27:51 +0000
Date: Sun, 06 Dec 2026 12:27:39 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [tty:tty-testing 25/55] drivers/tty/vt/vt.c:2273 csi_RQM()
 warn: format string contains unusual character '\x1b'
Message-ID: <20261204133546.sGU5VGIL-lkp@intel.com>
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
CC: linux-serial@vger.kernel.org
TO: Nicolas Pitre <npitre@baylibre.com>
CC: "Greg Kroah-Hartman" <gregkh@linuxfoundation.org>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/gregkh/tty.git tty-testing
head:   db526cdf196e184b39089ac5e7418d2bcf2e7868
commit: 36e6c13a7809a6d5893ead70d3de249f3b9a8270 [25/55] vt: add DECRQM support to report mode states
:::::: branch date: 4 hours ago
:::::: commit date: 4 hours ago
config: hexagon-randconfig-2200-20261204 (https://download.01.org/0day-ci/archive/20261204/20261204133546.sGU5VGIL-lkp@intel.com/config)
compiler: clang version 17.0.6 (https://github.com/llvm/llvm-project 6009708b4367171ccdbf4b5905cb6a803753fe18)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261204133546.sGU5VGIL-lkp@intel.com/

New smatch warnings:
drivers/tty/vt/vt.c:2273 csi_RQM() warn: format string contains unusual character '\x1b'

Old smatch warnings:
drivers/tty/vt/vt.c:1988 cursor_report() warn: format string contains unusual character '\x1b'
drivers/tty/vt/vt.c:2014 mouse_report() warn: format string contains unusual character '\x1b'

vim +2273 drivers/tty/vt/vt.c

36e6c13a7809a6 Nicolas Pitre 2026-10-19  2260  
36e6c13a7809a6 Nicolas Pitre 2026-10-19  2261  /*
36e6c13a7809a6 Nicolas Pitre 2026-10-19  2262   * DECRQM: request mode, "CSI Ps $ p" for ANSI modes and "CSI ? Ps $ p" for
36e6c13a7809a6 Nicolas Pitre 2026-10-19  2263   * DEC private modes. Reply with DECRPM: "CSI [?] Ps ; Pm $ y".
36e6c13a7809a6 Nicolas Pitre 2026-10-19  2264   */
36e6c13a7809a6 Nicolas Pitre 2026-10-19  2265  /* console_lock is held */
36e6c13a7809a6 Nicolas Pitre 2026-10-19  2266  static void csi_RQM(struct tty_struct *tty, struct vc_data *vc)
36e6c13a7809a6 Nicolas Pitre 2026-10-19  2267  {
36e6c13a7809a6 Nicolas Pitre 2026-10-19  2268  	unsigned int mode = vc->vc_par[0];
36e6c13a7809a6 Nicolas Pitre 2026-10-19  2269  	bool dec = vc->vc_priv == EPdec;
36e6c13a7809a6 Nicolas Pitre 2026-10-19  2270  	char buf[32];
36e6c13a7809a6 Nicolas Pitre 2026-10-19  2271  	int len;
36e6c13a7809a6 Nicolas Pitre 2026-10-19  2272  
36e6c13a7809a6 Nicolas Pitre 2026-10-19 @2273  	len = snprintf(buf, sizeof(buf), "\033[%s%u;%d$y", dec ? "?" : "",
36e6c13a7809a6 Nicolas Pitre 2026-10-19  2274  		       mode, dec ? csi_DEC_mode(vc, mode) : csi_ANSI_mode(vc, mode));
36e6c13a7809a6 Nicolas Pitre 2026-10-19  2275  	respond_string(buf, len, tty->port);
36e6c13a7809a6 Nicolas Pitre 2026-10-19  2276  }
36e6c13a7809a6 Nicolas Pitre 2026-10-19  2277  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
