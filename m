Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.11
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795956319;
	b=vBCOKMzA8QlSIME/5ZFCZqhANg1ZxJNRMMCO2+5kotPpKuAO8czRxAL43Dcp1iNoajTV
	 jun4SoWnuP8f8SkOaVir9XwSGdtxbYTURReJkTajVOiBmkfxpkIFP+35sne4pYh1FKr9T
	 7/ui+dSIKfMKYLXYOimum6ax4cj0QHosuRWA4Lid4GkpPoWFenX+/MJ27Qr/ORxCSPJ2t
	 w+dIxH0IHc9LGH2KyxWEJWgUUb6qnkD8iklLsoz9K7b8u9H+biaCNKrO7v4JeRZFcbzvz
	 MOyrVc0rhWA0hupgZRINaJouTD93e3vk+g6I3VNtZhKl716ICdwxtn/sBsasRs68TXA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795956319;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=H7Ot7nb8kNgZV4Bpkb3O0y7XNY3KvVo9yR/4Og9Xvac=;
	b=2ixqEWVi3YuCVM9nQZvxJnDUTDow2htJW+Zt9is/XVqKyeE2NiKKbOQK/BlXTL0/KNAQ
	 r3P41c6EtmwCsTybsXHWuApi2zbSG+Y4z2zK4xgaRgBGTgH0eeClweGaMaK0dex4EO5b8
	 9jlopqlfU2BtjTbdCj6dhMbZWxLQ3LFLLyo2cyOMCa91NvKaHE8pfaA0YQrbg2bJ1rTJl
	 DnEZmS7NEkx2Iba0ESuY/2OYV7HRM4Et5knr34v+4ZIgM7fuKbEhnpNdWhUviw+Wqepi7
	 OxcYB5H02XxUeDWMmvXa2RaZvgNnbWNL5Vy3HHrYkukBylYNLuzms415FL37LjeSVPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JzSbsaFJ;
	arc=none smtp.remote-ip=198.175.65.11
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.11])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7BAC7606A323
	for <oe-kbuild@lists.linux.dev>; Sun, 29 Nov 2026 12:45:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7BAC7606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=JzSbsaFJ
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1795956319; x=1827492319;
  h=date:from:to:cc:subject:message-id;
  bh=O4/Li3cnlfGUFKs861nTpclN3Rc8//XLNwua1stI/WM=;
  b=JzSbsaFJo3gWjCQ6UfRZrzXeUqEhx3Afio+GAGPVMtRiCfj7UJDjXcRL
   eRYKR0BkVTQMW9JyJCC+ze5tPecAUt3tUAyChGuyYUkJhnAiTdZh4FRER
   r3RRM0qHaNCd3pI88+9olG+RmXWOj5fx2FFnSrwFKTHkDnhYQUt/5x1+p
   SXNAElaKcm+jlfJuG1khjvt8KoXiFcjVHzY4qt9c2Ul2S2lAXglMZronH
   3bHgvQoarGK/l5D+kOsSEduVySaAfA1fCXYHm2l//z6OwcMihhZZHOIzK
   q4j0nhe4PETzk63b452ssYFOmbj9AJyzIJvLjDPR+KfMxe5p/hNef8W7c
   g==;
X-CSE-ConnectionGUID: oyQH1r/0QSmHbXSWB7gxXw==
X-CSE-MsgGUID: ZiFfU4JfRCSIPw49spwstQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11981"; a="4683990"
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="4683990"
Received: from fmviesa006.fm.intel.com ([10.60.135.146])
  by orvoesa103.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 29 Nov 2026 04:45:18 -0800
X-CSE-ConnectionGUID: UioayyOcROCT0MTeNzMlCA==
X-CSE-MsgGUID: SkJPkPGISm++lUJhM+uJYA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,240,1787036400"; 
   d="scan'208";a="13081104"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by fmviesa006.fm.intel.com with ESMTP; 29 Nov 2026 04:45:17 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xXeHK-0000000013u-43l4;
	Sun, 29 Nov 2026 12:45:14 +0000
Date: Sun, 29 Nov 2026 13:44:22 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [kkdwivedi:xrp-ext 117/185] s390-linux-ld:
 drivers/nvme/host/pci.o:(__jump_table+0x18): undefined reference to
 `bpf_stats_enabled_key'
Message-ID: <20261129134340.HZN0bgVA-lkp@intel.com>
User-Agent: s-nail v14.9.25
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list

:::::: 
:::::: Manual check reason: "too many reports for this commit"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Kumar Kartikeya Dwivedi <memxor@gmail.com>

tree:   https://github.com/kkdwivedi/linux xrp-ext
head:   8f4a18d558eae3d5fb4828eb8f85d1e7b4fa53e2
commit: f6f83905a287ba9fc1dbfb1ff529a6b6ea15afd2 [117/185] nvme-pci: Resubmit an XRP read from its completion
:::::: branch date: 12 hours ago
:::::: commit date: 2 days ago
config: s390-randconfig-2005-20261129 (https://download.01.org/0day-ci/archive/20261129/20261129134340.HZN0bgVA-lkp@intel.com/config)
compiler: s390-linux-gcc (GCC) 15.3.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261129/20261129134340.HZN0bgVA-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261129134340.HZN0bgVA-lkp@intel.com/

All errors (new ones prefixed by >>):

>> s390-linux-ld: drivers/nvme/host/pci.o:(__jump_table+0x18): undefined reference to `bpf_stats_enabled_key'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
