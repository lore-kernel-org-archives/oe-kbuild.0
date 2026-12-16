Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.6
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797455062;
	b=OJydnNwKM76fSWahbyuX5Sa4eo3XZx8DdA5b3YFxlnU1ICgtNFw3ZUd6B9jLORMEUJz1
	 Ui1vDzsTLxEZK4UK1JUVLKla/oRtPvdYOGZBFFRm7FFHm3j27MgRVCdsn+vrvKSo/YYx0
	 YpJxzydAc3M3Cw/CzSfFkw3hy0Apx8LjOSPw2RE+lTAl7libXj6AUFO64hYgbGbjAd481
	 MBLxjEIIrw86SH5dTbnlPI2hv3XuFvN+mPLLoZORcKA68EQyjLZj5XVzZPYqTFqFGeaa7
	 a1G05Ilm5Oca4o15vL1piptb9vhwXBWR5HgdLRK1CL8t1CLqptapumoPwiRlcjB8MyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797455062;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=TeAZAzzZGPAyRTzEzkDbXwI6yMw3G2l72NYMgaW780c=;
	b=YEYgG4m4Uh+JoK4qVdYiFyH1zWRCa9SJu0j28dTuxcdg8EAxRhEorthuYFFrafsvws/R
	 JKRMjZmbvZr7XIwB81YuJZg8oorsCOhHtPZJIVPauYfNoopxnxzDgj+rTmFLt10+99rcT
	 p/JMVbXvCa9vbh2ZbmK70vBsL9xrMUsvOHSRTuMOudjwhuFHeqAYNjqzud9L+kdBkxKdH
	 B8Gn9Y9nDcK/cNva4UPf/sQNq0D6RII0vQ4aFMDclZuVVjpcXO6j5XkH9idf1bUS8Hypg
	 X78eyh9exyrqCrT9FQEEzZtpGAltA+1m5CKgPicYm3Q4K7YtyIAulYNHo0jMUzs/xtg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f6omCmmI;
	arc=none smtp.remote-ip=192.198.163.6
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.6])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E81EF60A260D
	for <oe-kbuild@lists.linux.dev>; Wed, 16 Dec 2026 21:04:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E81EF60A260D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=f6omCmmI
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797455062; x=1828991062;
  h=date:from:to:cc:subject:message-id;
  bh=KeO+F4u15J539CMaDKZMHTNCKjOr5e7in1kylKh+WQY=;
  b=f6omCmmIdyCoQpfUMFSZQgInLNn3KRxqnQSRMpvifwmgvPqq7N3zNRk1
   3iSdM3d2/WP4XlKO/gW15KkMva6IIzzjoT0vIv/slcRplZumL3GxslEtQ
   UzGlDnjnSPcWibo3yxcwopZuJ0/9AcMeGa7D7Hu+gXH+6Pn6WunKvkKDU
   9sKATjVICKbZuRMeJ1SNtl0Ypa+L+ZPp8FySVkAOo12I6blspEXz0ezkz
   iPxgExHEXHwglclBjiBieYMckgfcg7yzIk7pw6eRpbYrDBKMYFv/85E0A
   JU8OZ9MrsBQ9xEhTEqp4NxFWfF3rqjZqUwQ746GfscsIATW39MOcJv6R9
   w==;
X-CSE-ConnectionGUID: 6UaUuk6nQE+J8LaROb5nRg==
X-CSE-MsgGUID: D2zT/fDDS3e+rWx78J156w==
X-IronPort-AV: E=McAfee;i="6800,10657,11998"; a="158953"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="158953"
Received: from orviesa005.jf.intel.com ([10.64.159.145])
  by fmvoesa116.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 16 Dec 2026 13:04:21 -0800
X-CSE-ConnectionGUID: 0KFKVrZpTSWl2g9MEqLNiQ==
X-CSE-MsgGUID: J1+gUQ/cQpOkzNTebzkmcg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17239944"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa005.jf.intel.com with ESMTP; 16 Dec 2026 13:04:18 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xdwAa-000000003sf-30sz;
	Wed, 16 Dec 2026 21:04:16 +0000
Date: Wed, 16 Dec 2026 22:03:57 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: [linux-next:master 21387/22156]
 drivers/target/target_core_sbc.c:1278 sbc_dif_prot_copy() error: we
 previously assumed 'psg' could be null (see line 1274)
Message-ID: <20261216220031.p5oZOwCS-lkp@intel.com>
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
TO: Jia Jia <physicalmtea@gmail.com>
CC: "Michael S. Tsirkin" <mst@redhat.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   7689e5ba871e9f586cf016f475187f3a31f645bd
commit: 67f08c74197b05a218d60a8537f0fcb0e3f42999 [21387/22156] scsi: target: copy a DIF insert tuple across prot sgs
:::::: branch date: 5 hours ago
:::::: commit date: 22 hours ago
config: xtensa-randconfig-2200-20261216 (https://download.01.org/0day-ci/archive/20261216/20261216220031.p5oZOwCS-lkp@intel.com/config)
compiler: xtensa-linux-gcc (GCC) 16.2.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261216220031.p5oZOwCS-lkp@intel.com/

New smatch warnings:
drivers/target/target_core_sbc.c:1278 sbc_dif_prot_copy() error: we previously assumed 'psg' could be null (see line 1274)

Old smatch warnings:
arch/xtensa/include/asm/thread_info.h:97 current_thread_info() warn: inconsistent indenting

vim +/psg +1278 drivers/target/target_core_sbc.c

41861fa831afd4 Nicholas Bellinger 2014-01-07  1252  
67f08c74197b05 Jia Jia            2026-10-06  1253  /*
67f08c74197b05 Jia Jia            2026-10-06  1254   * Copy one 8 byte PI tuple to or from the prot sg.  The data page sits
67f08c74197b05 Jia Jia            2026-10-06  1255   * above the prot map, so a prot sg change drops and restores it.  A
67f08c74197b05 Jia Jia            2026-10-06  1256   * short tail releases both maps and returns false.
67f08c74197b05 Jia Jia            2026-10-06  1257   */
67f08c74197b05 Jia Jia            2026-10-06  1258  static bool
67f08c74197b05 Jia Jia            2026-10-06  1259  sbc_dif_prot_copy(struct scatterlist **psgp, void **paddrp,
67f08c74197b05 Jia Jia            2026-10-06  1260  		  unsigned int *poffp, struct scatterlist **dsgp,
67f08c74197b05 Jia Jia            2026-10-06  1261  		  void **daddrp, void *buf, bool to_prot)
67f08c74197b05 Jia Jia            2026-10-06  1262  {
67f08c74197b05 Jia Jia            2026-10-06  1263  	struct scatterlist *psg = *psgp;
67f08c74197b05 Jia Jia            2026-10-06  1264  	struct scatterlist *dsg = *dsgp;
67f08c74197b05 Jia Jia            2026-10-06  1265  	void *paddr = *paddrp;
67f08c74197b05 Jia Jia            2026-10-06  1266  	void *daddr = *daddrp;
67f08c74197b05 Jia Jia            2026-10-06  1267  	unsigned int poff = *poffp;
67f08c74197b05 Jia Jia            2026-10-06  1268  	unsigned int len = sizeof(struct t10_pi_tuple);
67f08c74197b05 Jia Jia            2026-10-06  1269  	u8 *p = buf;
67f08c74197b05 Jia Jia            2026-10-06  1270  
67f08c74197b05 Jia Jia            2026-10-06  1271  	while (len) {
67f08c74197b05 Jia Jia            2026-10-06  1272  		unsigned int take;
67f08c74197b05 Jia Jia            2026-10-06  1273  
67f08c74197b05 Jia Jia            2026-10-06 @1274  		if (!psg || poff >= psg->length) {
67f08c74197b05 Jia Jia            2026-10-06  1275  			if (daddr)
67f08c74197b05 Jia Jia            2026-10-06  1276  				kunmap_local(daddr - dsg->offset);
67f08c74197b05 Jia Jia            2026-10-06  1277  			if (paddr)
67f08c74197b05 Jia Jia            2026-10-06 @1278  				kunmap_local(paddr - psg->offset);
67f08c74197b05 Jia Jia            2026-10-06  1279  			daddr = NULL;
67f08c74197b05 Jia Jia            2026-10-06  1280  			paddr = NULL;
67f08c74197b05 Jia Jia            2026-10-06  1281  			psg = psg ? sg_next(psg) : NULL;
67f08c74197b05 Jia Jia            2026-10-06  1282  			if (!psg) {
67f08c74197b05 Jia Jia            2026-10-06  1283  				*psgp = NULL;
67f08c74197b05 Jia Jia            2026-10-06  1284  				*paddrp = NULL;
67f08c74197b05 Jia Jia            2026-10-06  1285  				*daddrp = NULL;
67f08c74197b05 Jia Jia            2026-10-06  1286  				return false;
67f08c74197b05 Jia Jia            2026-10-06  1287  			}
67f08c74197b05 Jia Jia            2026-10-06  1288  			poff = 0;
67f08c74197b05 Jia Jia            2026-10-06  1289  			if (!psg->length)
67f08c74197b05 Jia Jia            2026-10-06  1290  				continue;
67f08c74197b05 Jia Jia            2026-10-06  1291  			paddr = kmap_local_page(sg_page(psg)) + psg->offset;
67f08c74197b05 Jia Jia            2026-10-06  1292  			daddr = kmap_local_page(sg_page(dsg)) + dsg->offset;
67f08c74197b05 Jia Jia            2026-10-06  1293  		}
67f08c74197b05 Jia Jia            2026-10-06  1294  
67f08c74197b05 Jia Jia            2026-10-06  1295  		take = min_t(unsigned int, len, psg->length - poff);
67f08c74197b05 Jia Jia            2026-10-06  1296  		if (to_prot)
67f08c74197b05 Jia Jia            2026-10-06  1297  			memcpy(paddr + poff, p, take);
67f08c74197b05 Jia Jia            2026-10-06  1298  		else
67f08c74197b05 Jia Jia            2026-10-06  1299  			memcpy(p, paddr + poff, take);
67f08c74197b05 Jia Jia            2026-10-06  1300  		p += take;
67f08c74197b05 Jia Jia            2026-10-06  1301  		poff += take;
67f08c74197b05 Jia Jia            2026-10-06  1302  		len -= take;
67f08c74197b05 Jia Jia            2026-10-06  1303  	}
67f08c74197b05 Jia Jia            2026-10-06  1304  
67f08c74197b05 Jia Jia            2026-10-06  1305  	*psgp = psg;
67f08c74197b05 Jia Jia            2026-10-06  1306  	*paddrp = paddr;
67f08c74197b05 Jia Jia            2026-10-06  1307  	*poffp = poff;
67f08c74197b05 Jia Jia            2026-10-06  1308  	*dsgp = dsg;
67f08c74197b05 Jia Jia            2026-10-06  1309  	*daddrp = daddr;
67f08c74197b05 Jia Jia            2026-10-06  1310  	return true;
67f08c74197b05 Jia Jia            2026-10-06  1311  }
67f08c74197b05 Jia Jia            2026-10-06  1312  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
