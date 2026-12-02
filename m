Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796227529;
	b=YBcqKrnkYDeJh6Pge7hsrDOuEtackcxMMSgrYeencrfrBiaLwSXRGgSoMIImrJY5vYvc
	 brouGymzk+Mr8ninBMNh4wXMnj/DG/sQ+sRccWzHWIk434Rhq2CHfY5XOJnVe1EUuM3Pl
	 8DOajiZq9uFeCjRDTMhWc5m0/Fdg+cHEdRTNwTaH9f8bBickOcueGiKcQmQS4HILqjyQS
	 I6H4JniAm2d8lyr4RY2Nf1f6SheZegS4C/eMKA3erUZSo8xvlbXhSLB5FVAqk8q+6AvMr
	 Sacjsn7jfHY+JmYm4oZtZxCMJAas10oG4KmFFgQKNFbS7PnQF3fjHmrA4VAtUdDSI8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796227529;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=6YfLxHd72XnCKSVI2PFLf+IYbIvQ13Ic+jjCdXlIePo=;
	b=pc6IPQnKsR/8KlxmbQt74b28/AemSR7sUw0RtVO6oYvl6thwkaosZvzxaaYj365LLC/6
	 +0Z64592S9Sg/G3qU+vWhrWlOZsKwJORAbJ8A1Xz0fMpyBIokvkoVmuErbwtv425156ye
	 9Iyejk8CdEtYeEs4a7B4IaXUvbEEEBInflfftJ8n5reupBFvBEdR/bvCeS/wCAFZqHE+w
	 HTGt73ZRxVHL+rLk3qs7koX6p6qzcdjbsYp+8YAvDRis3gFWmG7nh0SbHKSmBcXm6PEl9
	 PE0ChxfNHwjAVp68gB46lpSuTPfKcai7uy26nejQAwN2bnuxQNdrMXSyEG6fnsYdrQA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AQ818Qyc;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 02E15606A323
	for <oe-kbuild@lists.linux.dev>; Wed,  2 Dec 2026 16:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 02E15606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=AQ818Qyc
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796227528; x=1827763528;
  h=date:from:to:cc:subject:message-id;
  bh=6YfLxHd72XnCKSVI2PFLf+IYbIvQ13Ic+jjCdXlIePo=;
  b=AQ818QycWOG5IcW+YJ4ZwdM/OdPOh44zZW2Xm+GTe815Rl8b7/GZAl6v
   JeXLkLiGLj+HB7NQXzvGuhOAiXDLevMYHmd6aKVkaE3ikurU6UY9EqAFh
   ALUhK46klWslyMoMxvSrbn0b41ymA7RPk+RWA/rXE6Gfn3wXJyx3i0DBy
   NJRXqg/0Ud1nSR3dBIbjdd/RKKzfM2k7gGaNO6dUtMkhLwP5Rr1zaWi+8
   9IFT0gadecZLWmkKTCHX7dlEv/EnMyjz131c1IuV6NPizmi8sB+R7gACC
   qVXQUZwCY9o0OMGSemYgKovHgneUOZHAEC/VGsVmYa9oC3MKwbuc90/Hy
   A==;
X-CSE-ConnectionGUID: dJxeYF0rTKKaKYw/aRxWSw==
X-CSE-MsgGUID: KDc8jS3STEC4bRV5OiHSSQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11984"; a="5161069"
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="5161069"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 02 Dec 2026 08:05:22 -0800
X-CSE-ConnectionGUID: w2h6fuSISEywbkoiEZRNEg==
X-CSE-MsgGUID: MaiilrCVTniUOJ7MNqS6fw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,247,1787036400"; 
   d="scan'208";a="13514436"
Received: from igk-lkp-server01.igk.intel.com (HELO 146cf1e082f1) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 02 Dec 2026 08:05:20 -0800
Received: from kbuild by 146cf1e082f1 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYmpS-0000000033o-10e2;
	Wed, 02 Dec 2026 16:05:10 +0000
Date: Wed, 02 Dec 2026 17:04:56 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: drivers/gpib/hp_82335/hp82335.c:213:31: sparse: warning:
 Initializer entry defined twice
Message-ID: <20261202165524.0pAJkodI-lkp@intel.com>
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
:::::: Manual check reason: "low confidence static check warning: drivers/gpib/hp_82335/hp82335.c:213:31: sparse: warning: Initializer entry defined twice"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
CC: linux-kernel@vger.kernel.org
TO: Dave Penkler <dpenkler@gmail.com>

Hi Dave,

First bad commit (maybe != root cause):

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   693c2e04e3f1d4c59af236e1211b7b8cb165a790
commit: e6ab504633e4c06e35377ecf3c8cbc304de79858 staging: gpib: Destage gpib
date:   1 year ago
:::::: branch date: 23 hours ago
:::::: commit date: 1 year ago
config: i386-randconfig-r2307-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202165524.0pAJkodI-lkp@intel.com/config)
compiler: gcc-13 (Debian 13.3.0-16) 13.3.0
sparse: v0.6.5-rc1-94-g0d159c10
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202165524.0pAJkodI-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: e6ab504633e4 ("staging: gpib: Destage gpib")
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202165524.0pAJkodI-lkp@intel.com/

sparse warnings: (new ones prefixed by >>)
>> drivers/gpib/hp_82335/hp82335.c:213:31: sparse: warning: Initializer entry defined twice
   drivers/gpib/hp_82335/hp82335.c:213:31: sparse:   also defined here

vim +213 drivers/gpib/hp_82335/hp82335.c

76319a9d234f6e drivers/staging/gpib/hp_82335/hp82335.c Dave Penkler  2024-09-18  210  
1691b2e3f20a97 drivers/staging/gpib/hp_82335/hp82335.c Michael Rubin 2025-03-19  211  static int hp82335_allocate_private(struct gpib_board *board)
76319a9d234f6e drivers/staging/gpib/hp_82335/hp82335.c Dave Penkler  2024-09-18  212  {
c47adc2dfc2da2 drivers/staging/gpib/hp_82335/hp82335.c Rohit Chavan  2024-10-16 @213  	board->private_data = kzalloc(sizeof(struct hp82335_priv), GFP_KERNEL);
76319a9d234f6e drivers/staging/gpib/hp_82335/hp82335.c Dave Penkler  2024-09-18  214  	if (!board->private_data)
76319a9d234f6e drivers/staging/gpib/hp_82335/hp82335.c Dave Penkler  2024-09-18  215  		return -1;
76319a9d234f6e drivers/staging/gpib/hp_82335/hp82335.c Dave Penkler  2024-09-18  216  	return 0;
76319a9d234f6e drivers/staging/gpib/hp_82335/hp82335.c Dave Penkler  2024-09-18  217  }
76319a9d234f6e drivers/staging/gpib/hp_82335/hp82335.c Dave Penkler  2024-09-18  218  

:::::: The code at line 213 was first introduced by commit
:::::: c47adc2dfc2da2b028d60c990ea2fa656bc56c49 staging: gpib: Replace kmalloc/memset with kzalloc.

:::::: TO: Rohit Chavan <roheetchavan@gmail.com>
:::::: CC: Greg Kroah-Hartman <gregkh@linuxfoundation.org>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
