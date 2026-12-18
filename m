Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797599464;
	b=tuWK7HdUSwZfbMSBkqRqr+GcpWxFsUKp/ed3/TMZfhYdZK3vyXIqdkE+5bBIs3bqhTNF
	 8gL/mJBU2kYg7wKZl0eTs3w7NVJwd2ItRi1QxjaUJ650+PEFzNuVziWEzmnjpdyBXFeky
	 6NS2LTypJzfnzlOPeL0Ryb8u5EZNJUFkEZBZXWMpx3DbCDzB/pPqiY3X7lA+OwY+ERpAK
	 b7NjJpEgIYfQMHzFyPYy5b55Lm2SmRAM/i54c/ETmIavLBXAynDofIV1DEbu/n7LltsV1
	 I5fbaRMj8huCuplpX5SR7G7X4Go8HnEJOW2rDq4I7ZuhZQZDRnx/F1CGWwG9npQZcPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797599464;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=kTqH1/kDgNUZ/YG1W3JRgjvWLUr0sQ+gn37zg+36xaI=;
	b=2RKIIBRD0WaPhVvUeKkA0wqohbDRvtJFX+YK/UY8x5QiERQqdqHBklnB8gF7eKHM555O
	 umUKwWMZ6E0YvtLsFjbP23nbJpfAAaE2TKEG0YHPw3/sB9llwCq4omrgbZDHKM2ILLHzK
	 o3zoLWPMtub4cUVCxJ966y72z1YbsaV4buge3VT6y3TtFsJIt1CsCzQ0dmkjyUHOsZnr+
	 s7YCtOnB8BPICcQm+v6vMb5JIclKeXe8fuhDBFJjJI42MPnPT7N16a68oMPcZVIQ1FrzV
	 6CJh6azzZf/a/BTYhGA0auvi6roS1KkVDj79OKxKRnf+lXuPhdeKL6pUg+rpJqUi93w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OhOSkadC;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF4FB606A695
	for <oe-kbuild@lists.linux.dev>; Fri, 18 Dec 2026 13:11:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BF4FB606A695
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OhOSkadC
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797599461; x=1829135461;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=kTqH1/kDgNUZ/YG1W3JRgjvWLUr0sQ+gn37zg+36xaI=;
  b=OhOSkadC64VBBpb4B0CwHdp4RLtBsnoJHBDak7H7nbZnervRlpmTA766
   q7GOYzldrp1IubudU8UpstXoJu916aiXIY5eIcy430Ny1wEawG6McnqDi
   nkQ5xkRj2UX+95J8Vt9VsSheI+YoDxVzHlLpoPR5s1fvAyeyBA9aZsT+1
   al18JZjfuSiObeHWg2IPkL2UlQ7RiCs9l4+y/7xUmkj28SKoyUK7287To
   ssfFibsLPe3v2yH93j4jX8EONv2G7ZFuYuEC6KK08Ouz7VK2m6aYIGtDj
   1IcYLhmCjY++6Vt5zXP9vJz9oMrELxcrJEA7xlFlEJPMVP7S4awW6pYqt
   w==;
X-CSE-ConnectionGUID: YJeMRMYATeO5Pl5n3cN+EQ==
X-CSE-MsgGUID: +/t8tQP6T96tX8G9cioSJg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6767416"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6767416"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 05:11:01 -0800
X-CSE-ConnectionGUID: blTGAIKWSCukPi4KpGwx5g==
X-CSE-MsgGUID: 9mWuV3TCRICXTLowppzlyg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17898121"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 18 Dec 2026 05:11:01 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeXje-000000004cH-0TWH;
	Fri, 18 Dec 2026 13:10:58 +0000
Date: Fri, 18 Dec 2026 14:10:35 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH v3 1/2] scsi: scsi_debug: free error injection entries
 with kfree_rcu()
Message-ID: <20261218140704.O9uxxLUB-lkp@intel.com>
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
In-Reply-To: <20261215-feat-scsi-host-release-barrier-v3-1-f25d7211b71e@linux.dev>
References: <20261215-feat-scsi-host-release-barrier-v3-1-f25d7211b71e@linux.dev>
TO: Qiliang Yuan <qiliang.yuan@linux.dev>
TO: "James E.J. Bottomley" <James.Bottomley@HansenPartnership.com>
TO: "Martin K. Petersen" <mkp@kernel.org>
CC: Bart Van Assche <bvanassche@acm.org>
CC: linux-scsi@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: Qiliang Yuan <qiliang.yuan@linux.dev>

Hi Qiliang,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 0c2bc7e77f8a46125d6da37a048612fe7dd4be24]

url:    https://github.com/intel-lab-lkp/linux/commits/Qiliang-Yuan/scsi-scsi_debug-free-error-injection-entries-with-kfree_rcu/20261215-205847
base:   0c2bc7e77f8a46125d6da37a048612fe7dd4be24
patch link:    https://lore.kernel.org/r/20261215-feat-scsi-host-release-barrier-v3-1-f25d7211b71e%40linux.dev
patch subject: [PATCH v3 1/2] scsi: scsi_debug: free error injection entries with kfree_rcu()
:::::: branch date: 2 days ago
:::::: commit date: 2 days ago
config: sparc64-randconfig-2200-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218140704.O9uxxLUB-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261218140704.O9uxxLUB-lkp@intel.com/

New smatch warnings:
drivers/scsi/scsi_debug.c:1007 sdebug_err_add() error: dereferencing freed memory 'err' (line 1010)
drivers/scsi/scsi_debug.c:7009 scsi_debug_sdev_destroy() error: dereferencing freed memory 'err' (line 7011)

Old smatch warnings:
drivers/scsi/scsi_debug.c:5530 __resp_write_same() warn: missing error code? 'ret'
drivers/scsi/scsi_debug.c:9708 scsi_debug_queuecommand() warn: missing error code? 'ret'

vim +/err +1007 drivers/scsi/scsi_debug.c

eaa326f5a8e8996 Kai Mäkisara 2025-03-10  1000  
a9996d722b1197b Wenchao Hao  2023-10-10  1001  static void sdebug_err_add(struct scsi_device *sdev, struct sdebug_err_inject *new)
a9996d722b1197b Wenchao Hao  2023-10-10  1002  {
a9996d722b1197b Wenchao Hao  2023-10-10  1003  	struct sdebug_dev_info *devip = (struct sdebug_dev_info *)sdev->hostdata;
a9996d722b1197b Wenchao Hao  2023-10-10  1004  	struct sdebug_err_inject *err;
a9996d722b1197b Wenchao Hao  2023-10-10  1005  
a9996d722b1197b Wenchao Hao  2023-10-10  1006  	spin_lock(&devip->list_lock);
a9996d722b1197b Wenchao Hao  2023-10-10 @1007  	list_for_each_entry_rcu(err, &devip->inject_err_list, list) {
a9996d722b1197b Wenchao Hao  2023-10-10  1008  		if (err->type == new->type && err->cmd == new->cmd) {
a9996d722b1197b Wenchao Hao  2023-10-10  1009  			list_del_rcu(&err->list);
deae39a404ed0d2 Qiliang Yuan 2026-12-15 @1010  			kfree_rcu(err, rcu);
a9996d722b1197b Wenchao Hao  2023-10-10  1011  		}
a9996d722b1197b Wenchao Hao  2023-10-10  1012  	}
a9996d722b1197b Wenchao Hao  2023-10-10  1013  
a9996d722b1197b Wenchao Hao  2023-10-10  1014  	list_add_tail_rcu(&new->list, &devip->inject_err_list);
a9996d722b1197b Wenchao Hao  2023-10-10  1015  	spin_unlock(&devip->list_lock);
a9996d722b1197b Wenchao Hao  2023-10-10  1016  }
a9996d722b1197b Wenchao Hao  2023-10-10  1017  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
