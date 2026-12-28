Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798489354;
	b=b1jTcDpQ8IX0rsDAEpjeY90vdDWIMawWHHKTBf3FR/8gzOPtEtBhfP9ezrhpCGkdM/l0
	 MvM8dmkpHjXxE3Y3W1/LT2XHt3bmWgBQkIcx0dfE8+x+/4qM0TjTB2gLt0rTZU8PkfCSC
	 ChvVT86QfdBzuok14nxDrJxEB0ze8hABw8+SzWIWguaGLPBADwAN9bpXNCmmJXK0TQv0p
	 yytMfeRvHMFi0cSfVNX6Oi2tlL8YDMGgT0NNGKhIp/4oOIt6qS9a2LmQy2XmJcH5pxH9N
	 5YIcw/kGWRoUcIA5TR1GPKO6pv+yQJLI4+fWM7I5lvaWc08vuCkAn605j7AQr6+cOyg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798489354;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=KC6J5cnyQxzQJ3OD/UymvUFv9i3oQrubEYXqrrQHVYQ=;
	b=rAtFCPL5dUItz9jmNUM9DTIK0eI1EQomUf9E6OoPXtFfatW+d9qRowD31FgX+BBLy/PI
	 y5zY1JUGCGHQR4Oxu5lg8XLt7iBZpze/1DxT1mbtvM0YBgmbCROgnSALcRNTQMWRJ4Eup
	 bwwBO7WRFRFkMD/BfnuhUZwbgV14pjKqS+sYzMhAYVL4VImUnLbPwbMfAuDt9v+q+BNPZ
	 03igyVUAIM8dxnDHlN29SlFNZxJ/RzQ/qecQ/bj3wxaJWbXpgkS1brr2W43F/uFo2vEsb
	 DMjNA1PjRDtS+D9/njVmODR/1vTcZLxyFlzF7R1iSv1Bhe6UmUI9GXK/KqyapM3/RSw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jMRNCUcZ;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0645606A31F
	for <oe-kbuild@lists.linux.dev>; Mon, 28 Dec 2026 20:22:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A0645606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jMRNCUcZ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798489354; x=1830025354;
  h=date:from:to:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=KC6J5cnyQxzQJ3OD/UymvUFv9i3oQrubEYXqrrQHVYQ=;
  b=jMRNCUcZ5EKDBPnu6eTOiLvK5v9jBXG4qWw3Pf/+PdPjGoEAd7dJ2xqp
   8RYXXPQwKKKuIpK6F9im6LFk1ROUhdEyJA0D9WqxZ0pXJw4BsOf6lTLmd
   sIursoVGeZ1Fab/mBLHlEsCkl4Vy7ZLMt0YMvLjZVrn7QGn8fMMiPQBBf
   NJlP0aN/ZyVpWIlTWRalNmYYNW5Ei79EpWj5gztvEHtxYpaLVNNfyThBm
   JqJ3GR70eE350v7Gn8gBl7YMbnXVogytUUcnJF2wxu3aJZwNdTDNwNI25
   i4BNk0uMt/C1xlXcQWflwM1gxhpNkrLQsDL9qOCzm0i1CTCJCoXe8bfND
   g==;
X-CSE-ConnectionGUID: LlNVZJpvSZaev2GbpSzqRg==
X-CSE-MsgGUID: gC0u6Z3UQXSdG+sUt9bofQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12009"; a="7315355"
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="7315355"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Dec 2026 12:22:32 -0800
X-CSE-ConnectionGUID: OeqLnHoURW+8Pxm+2I4mEA==
X-CSE-MsgGUID: 32wQZ473SneZIFWpCvURTg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,132,1794902400"; 
   d="scan'208";a="20190957"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 28 Dec 2026 12:22:31 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xiHEi-000000003qR-3AoQ
	for oe-kbuild@lists.linux.dev;
	Mon, 28 Dec 2026 20:22:28 +0000
Date: Mon, 28 Dec 2026 21:21:56 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Subject: [stefandoesinger-zx297520:myrtl8192es 32/136] checkpatch:
 ERROR:SWITCH_CASE_INDENT_LEVEL: switch and case should be at the same indent
Message-ID: <20261228211832.4odkU1xm-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable

::::::=20
:::::: Manual check reason: "checkpatch report for netdev code"
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: "Stefan D=C3=B6singer" <stefandoesinger@gmail.com>

tree:   https://gitlab.com/stefandoesinger/zx297520-kernel myrtl8192es
head:   f60b61cf4f2a5944a75f7932ca056f1579b2658c
commit: 3b959ebd0d2fef674cbdcabdf0055188c96cb75c [32/136] rtl81xxx: Hack in=
 SDIO.
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
reproduce: (https://download.01.org/0day-ci/archive/20261228/20261228211832=
.4odkU1xm-lkp@intel.com/reproduce)

# many are suggestions rather than must-fix

ERROR:SWITCH_CASE_INDENT_LEVEL: switch and case should be at the same indent
#1709: FILE: drivers/net/wireless/realtek/rtl8xxxu/core.c:5626:
+	switch (queue) {
+		case TXDESC_QUEUE_BK:
+		case TXDESC_QUEUE_BE:
+		case TXDESC_QUEUE_VI:
+		case TXDESC_QUEUE_VO:
+		case TXDESC_QUEUE_BEACON:
+		case TXDESC_QUEUE_HIGH:
+		case TXDESC_QUEUE_MGNT:
+		case TXDESC_QUEUE_CMD:

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
