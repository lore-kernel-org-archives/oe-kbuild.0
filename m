Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795933342;
	b=NTobUYlPy+FksD2UpBX55S3S/eR9tXFN+m0dFqqmZf7L8L/xRru1xvR8GvgiOguDWuF5
	 magUqZdUQ1Af7rbs1TWsiF5AiWlq8AEDa8Rv/QUYc5Kb0P5o3EOTDyvYMy850ipHfv1D3
	 14mWw/vw4/JYHGkx6S2E5Sp34HzbNd1+bc6Q3I6c+vJeBal72/cU2kSTfMaBanVvO9Lbx
	 /GgmsKgchlRSoSWds/o5eAKT1PRcgzd7UGO8/rSDu+c7FBeb0iFfVVHFd77lHJs9IK0Ib
	 4CmqDq+yD147Jn7CUR0zi0p33d+kMEtdKKcdjtgwibmdMEKzzQNXcuLdiKlNgsAESpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795933342;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=2fsGbszfUZdrD7cjyRAj2jdtVsiU+01uhZJeli5Bsbg=;
	b=p2K2v8+ZDKiSzEeDM5T40kywXyG7Imjv6jyWVgseK0jpLbe3V5GMR4YBUPwHKPcjW2zR
	 tPvAb/lm3jCdYYHUR7avW0BUMStJRn4Peic3wClhVD/93ksevjGGPgAYkKDBu2+0YtML/
	 ttrcd9zU0y1bNBQ4zHaCElec829/Egy0P3HktQhaHY9Ajp7UcOfTpyaSPJEcWMpD4WGK2
	 aUCTcSNKzBI9bgOZ5ux36w2QTBuiDZ6PZiqOgBCY68GdG4j7bkzPKC59+OYLlGWWHL8Iw
	 kdf2PF+WJgvOQfnL9E5GliZz1qGL7qLIunCiS9ibr3IQMPSmZZjOnrMs02QcP+8dXbA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b="eI6Px/it";
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E947E606A31C
	for <oe-kbuild@lists.linux.dev>; Sun, 29 Nov 2026 06:22:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E947E606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=eI6Px/it
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795933341; x=1827469341;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=BIDzFuG8Axz4zgZYZZK34FDJEShEicGo0QnzP2Wct4s=;
  b=eI6Px/itoqvxNhd0bAXoN/Pytr2qtK/3xabbLlLADEKWGatAxVcdpRZd
   q/6BMCJFZ1JBno6ZvI2wxm71GS+M3kngabipE+8iBBysQqdlwe2YoVUul
   GFZ+oFEqPvEaotDcAtvVrl6kiQ1/D2kUYS6uOXVJ8z8rhZTwGsChmfW8H
   22Jv9XIdJLzBk2XFrTEparU/afjTpBq7w+jHnk/PHOZleZJSNPwYt+91m
   iROwcQPZ6pDKMiSskH7Nb4afSPmVPPh+2PAYGgU69QPBJ9t3F9hGviRhJ
   RafO94S6gnKwbut2nzADkoLElc/9co/SGSq38Ol/0fnQKj3S5HJpWtfD/
   Q==;
X-CSE-ConnectionGUID: wbFMpaX7SnOmMgfiFRBX6A==
X-CSE-MsgGUID: Z7nKIqm1RBmTP/jlDqLChQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11980"; a="4663187"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4663187"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 28 Nov 2026 22:22:20 -0800
X-CSE-ConnectionGUID: V+0ZnvMSRp6w36q9WxwXSA==
X-CSE-MsgGUID: IAuFImIYTieZDwLtA+/uQA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="12586726"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by orviesa003.jf.intel.com with ESMTP; 28 Nov 2026 22:22:19 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXYIj-00000001YV7-0bxH;
	Sun, 29 Nov 2026 06:22:17 +0000
Date: Sun, 29 Nov 2026 14:21:46 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: ERROR: modpost: drivers/tty/serial/esp32_uart.ko: symbol
 '_printk_deferred' undefined!
Message-ID: <20261129141746.CX2YcMUg-lkp@intel.com>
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
:::::: Manual check reason: "bisect to a FBC not belonging to original linu=
x-review patches: branch: linux-review/UPDATE-20261127-155623/V-tor-Hugo-Si=
lva/riscv-Prepare-ESP32-P4-early-CLIC-trap-vectors/20261125-233002, commit:=
 f11a9f255c7d58566cd333bb699f27806b86d596"
::::::=20

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: "V=C3=ADtor Hugo Silva" <vitorhg20080@gmail.com>
CC: 0day robot <lkp@intel.com>

tree:   https://github.com/intel-lab-lkp/linux/commits/UPDATE-20261127-1556=
23/V-tor-Hugo-Silva/riscv-Prepare-ESP32-P4-early-CLIC-trap-vectors/20261125=
-233002
head:   75c88adb2f0ae21ec079d1d7e9fcfbf6c9bca035
commit: f11a9f255c7d58566cd333bb699f27806b86d596 serial: esp32: Add support=
 for the ESP32-P4 UART
date:   2 days ago
:::::: branch date: 14 hours ago
:::::: commit date: 2 days ago
config: i386-allmodconfig (https://download.01.org/0day-ci/archive/20261129=
/20261129141746.CX2YcMUg-lkp@intel.com/config)
compiler: gcc-14 (Debian 14.2.0-19) 14.2.0
reproduce (this is a W=3D1 build): (https://download.01.org/0day-ci/archive=
/20261129/20261129141746.CX2YcMUg-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new versio=
n of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261129141746.CX2YcMUg-lkp@intel.com/

All errors (new ones prefixed by >>, old ones prefixed by <<):

>> ERROR: modpost: drivers/tty/serial/esp32_uart.ko: symbol '_printk_deferr=
ed' undefined!

--=20
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
