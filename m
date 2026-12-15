Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.10
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797359415;
	b=V8IO7MH4eAUBpVvadyYD8gwqsEPBu6Ge9H3GfjK7qq11628Ok4mJjY6thkIzqXJut4BW
	 n4WlREnCj49270E3RKsSESeiYkDcE4my8vn93MdoowpsjX11Ycam4hCfj9w2lMzhZfdvs
	 21nhU4mb0W3g0whphwokKifAoWKjX6OExNtpqTuzrwbfAgwhJQgkxvgEJqOw+Tr0aEI3a
	 KJGYIZ59aK+FJn2pZJaY3TzKSL6CekxTXG5xEz5ni4w7Qncgw7tq5LSyEiwHlhUc1rwkh
	 Sh8tJg7nvsAkpE/iXWX7VFim6nfcLhH0kU1/hxB5hHjUPmasFt9APphVEosYDMUxsWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797359415;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=eerNNiiE07j/nw9/1DenZYvDNiWpah/el99mN+w+J1g=;
	b=QFIBKVP3DmxalsuP2h6HBW05Af1Ah0SOQvOREmZEkGUQeBszM248MjKTf5wttqINZOVJ
	 0Ita6T0CekBFPXPaTbHClmfZDlP5NYrcIVpU2tf++c35Be/EGENAqkddu+0yhj9TrS8Oi
	 R6fSwIairTOooyQTkWlJ6404u8Gu15Y1A3Tyh1ZfF1bfRTFIYRixjA2KFPlzLU6xZvymf
	 vD4T1luBy4CRyaaOSnkjfJo24eQT/hoPYB5ToUI6CLFyTGfwaKEZJLb+Qc9B525c3+OKD
	 JlBcRfVDFst3+SRDqTPsu/OkaqYm+35VAHrpw/nfUpZ6D5CVE40N+i0tt/3cW3uioMg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YovieXqU;
	arc=none smtp.remote-ip=198.175.65.10
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.10])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3067606A31D
	for <oe-kbuild@lists.linux.dev>; Tue, 15 Dec 2026 18:30:14 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3067606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=YovieXqU
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797359415; x=1828895415;
  h=date:from:to:cc:subject:message-id;
  bh=eerNNiiE07j/nw9/1DenZYvDNiWpah/el99mN+w+J1g=;
  b=YovieXqUKrHPMLn6tDGaQyt3nyQjnlHRzKnyG9JVn46QEMEW+WOmflCT
   vxshCnL+H4jYcTo+2TCa16O9O8J7aWyuQ0d7TJ4WJaSxO1TNKkB+8dw4N
   1F+HR0UcTXGaHxiaLCrFAJ5e1QD00WQpucQ5vuGIQyqfmkcEwL8HmnnuZ
   JxOUy9kw2ZpqY10muJAyCKcIqmhXPSWcft2SfFdvSCAs8a8XhdL1TmmT3
   Ml060GD+sb+epopoJUbo2oWdxmV1RqRKsrpLVEbvZ19390nDP6hY6HvwH
   JA0mUqKVlXyocdKXQzQyR7EngM/8p3Z7b3uZn04WbinzXy0gu2aj/dLUE
   A==;
X-CSE-ConnectionGUID: 3eDFOENgRyavOD+48dnwGg==
X-CSE-MsgGUID: DvQ56xnAThKEnqjTeEQH6w==
X-IronPort-AV: E=McAfee;i="6800,10657,11997"; a="6378726"
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="6378726"
Received: from orviesa006.jf.intel.com ([10.64.159.146])
  by orvoesa102.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 15 Dec 2026 10:30:13 -0800
X-CSE-ConnectionGUID: sblC6BNoTP+YKbykH08Icg==
X-CSE-MsgGUID: OVFX9st7TxaY2AdE1y0bXQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,103,1794902400"; 
   d="scan'208";a="17041417"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa006.jf.intel.com with ESMTP; 15 Dec 2026 10:30:10 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdXHq-000000003NR-0lds;
	Tue, 15 Dec 2026 18:30:06 +0000
Date: Tue, 15 Dec 2026 19:29:27 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Julia Lawall <julia.lawall@inria.fr>
Subject: drivers/scsi/mpi3mr/mpi3mr_app.c:3277:8-16: WARNING: please
 use sysfs_emit or sysfs_emit_at
Message-ID: <20261215191827.v7ecBCs1-lkp@intel.com>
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
CC: linux-kernel@vger.kernel.org
TO: Ranjan Kumar <ranjan.kumar@broadcom.com>
CC: "Martin K. Petersen" <martin.petersen@oracle.com>
CC: Salomon Dushimirimana <salomondush@google.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/torvalds/linux.git master
head:   9e74372f2d5d53703018ea93805f0f3315399193
commit: ec54b348f274fdd2bd32bbe74de6d62ae1a10a18 scsi: mpi3mr: Record and report controller firmware faults
date:   11 months ago
:::::: branch date: 2 hours ago
:::::: commit date: 11 months ago
config: sparc64-randconfig-r2107-20261215 (https://download.01.org/0day-ci/archive/20261215/20261215191827.v7ecBCs1-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 16.2.0

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Fixes: ec54b348f274 ("scsi: mpi3mr: Record and report controller firmware faults")
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Julia Lawall <julia.lawall@inria.fr>
| Closes: https://lore.kernel.org/r/20261215191827.v7ecBCs1-lkp@intel.com/

cocci warnings: (new ones prefixed by >>)
>> drivers/scsi/mpi3mr/mpi3mr_app.c:3277:8-16: WARNING: please use sysfs_emit or sysfs_emit_at

vim +3277 drivers/scsi/mpi3mr/mpi3mr_app.c

986d6bad2103fb2 Sumit Saxena 2022-04-29  3257  
ec54b348f274fdd Ranjan Kumar 2026-01-16  3258  /**
ec54b348f274fdd Ranjan Kumar 2026-01-16  3259   * fwfault_count_show() - SysFS callback to show firmware fault count
ec54b348f274fdd Ranjan Kumar 2026-01-16  3260   * @dev: class device
ec54b348f274fdd Ranjan Kumar 2026-01-16  3261   * @attr: Device attribute
ec54b348f274fdd Ranjan Kumar 2026-01-16  3262   * @buf: Buffer to copy data into
ec54b348f274fdd Ranjan Kumar 2026-01-16  3263   *
ec54b348f274fdd Ranjan Kumar 2026-01-16  3264   * Displays the total number of firmware faults detected by the driver
ec54b348f274fdd Ranjan Kumar 2026-01-16  3265   * since the controller was initialized.
ec54b348f274fdd Ranjan Kumar 2026-01-16  3266   *
ec54b348f274fdd Ranjan Kumar 2026-01-16  3267   * Return: Number of bytes written to @buf
ec54b348f274fdd Ranjan Kumar 2026-01-16  3268   */
ec54b348f274fdd Ranjan Kumar 2026-01-16  3269  
ec54b348f274fdd Ranjan Kumar 2026-01-16  3270  static ssize_t
ec54b348f274fdd Ranjan Kumar 2026-01-16  3271  fwfault_count_show(struct device *dev, struct device_attribute *attr,
ec54b348f274fdd Ranjan Kumar 2026-01-16  3272  	char *buf)
ec54b348f274fdd Ranjan Kumar 2026-01-16  3273  {
ec54b348f274fdd Ranjan Kumar 2026-01-16  3274  	struct Scsi_Host *shost = class_to_shost(dev);
ec54b348f274fdd Ranjan Kumar 2026-01-16  3275  	struct mpi3mr_ioc *mrioc = shost_priv(shost);
ec54b348f274fdd Ranjan Kumar 2026-01-16  3276  
ec54b348f274fdd Ranjan Kumar 2026-01-16 @3277  	return snprintf(buf, PAGE_SIZE, "%llu\n", mrioc->fwfault_counter);
ec54b348f274fdd Ranjan Kumar 2026-01-16  3278  }
ec54b348f274fdd Ranjan Kumar 2026-01-16  3279  static DEVICE_ATTR_RO(fwfault_count);
ec54b348f274fdd Ranjan Kumar 2026-01-16  3280  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
