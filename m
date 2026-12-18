Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.17
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797596342;
	b=vjradPVar1cTWdRsGdtazgAhMSyTsNGUkwuPQnDB2NbAckgJsfWac72x2a0+dEArTNCp
	 A0DxVOoExzLg/Xwo/f7GoBQCtSpUrrhP7pmxP7hiNGMqufwr8jcDhpIpHU0txzOgd+0TA
	 9e9ySYW0iphxIyTpCcT9IXBoWhpLmD17bi1mes7qCQ5NoYOtSPw8oXCboBGHMKBnLuID5
	 qtQsMNmLCVMw8OeXgwkWqDDIP4OGab+93r6GhUcoXAVlsdqNzEzGih8t8qGiohfnF2cAU
	 17NkthUWSyFzgmVJSQFHeeG4c7f3KvGATGxxZffdZiUWvxDO5nenLOPxqDtn8+aD2dA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797596342;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=elDkRmFkd9HWbtL4WAm3kg7wvTTHZ6OCNHtXKH4Bt+M=;
	b=LSSY+/1uXrToQAiiIcI1rtb4imy7EouVlbIh6Vu6tNgNoMAshIcnPsWM1ULB0QzpBjol
	 U/2JLiGttb5NR14Sh6kMQMONFwukLTkIahyhsr1YucYG8HDITt7joNqx+jVPslvUY4NaR
	 KtSLtiOn51DsfQ2tlMbuZMFWTDgaIp5Yn7fIbpAYNPmWZwhLF9UDeBqspXDnUCFuCGWTC
	 X+MDAtLTMgDEdcb6uWB3TfpguNhSy4o5Y2tlMOhAMiBUOLmtfHVWytAsItUurYNkeU5Yn
	 vwljpRza5ksGYBgzOG7pTwXBQm/jrX0zU70+yRMot3Y0JoEq988PYGq9OQE83p2I54w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fIfR7BBg;
	arc=none smtp.remote-ip=198.175.65.17
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.17])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D1A0606A32D
	for <oe-kbuild@lists.linux.dev>; Fri, 18 Dec 2026 12:19:01 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D1A0606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=fIfR7BBg
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797596341; x=1829132341;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=elDkRmFkd9HWbtL4WAm3kg7wvTTHZ6OCNHtXKH4Bt+M=;
  b=fIfR7BBgKIZzoCGp3vx/OoCuP9y4T/LrhhZvhHFCPKRjHZjmFr/KobbM
   VJeA8VKlY3UyNOTXw6WVclDrucN8KKOYrNrnBlgDGOZzCRlbhKzoRhJmn
   bgNjp+sb937MMtAXspMWaro1xIzCwusN4xSMVDYky6QxtZXTeeD9JHkZc
   O3myuVGa2v/DSfZ2M9WhIbNzNrTVWUog98mSa6mllxroYxq2u3zqym/3g
   jnHIlwXpM9AkGFJx+QXS1u9Mu5vXZoklppFX5UzPHJT8Qax17bd0m7tee
   duHwiOFewXcCQEtaiuAv5sAUCdnebje1QDrh4WdNU4u0Q2RMw5jQGev2j
   Q==;
X-CSE-ConnectionGUID: cjm8D6DTRQKX5/GUzJE+JA==
X-CSE-MsgGUID: oknsnhJPQTe4WBSmnpE4Kg==
X-IronPort-AV: E=McAfee;i="6800,10657,12000"; a="6758001"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6758001"
Received: from fmviesa007.fm.intel.com ([10.60.135.147])
  by orvoesa109.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 04:19:01 -0800
X-CSE-ConnectionGUID: eg/r3NFGReCA0AGNNDPFOg==
X-CSE-MsgGUID: WFBgqCcQTGuAPGZlCeaPDw==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="18267520"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by fmviesa007.fm.intel.com with ESMTP; 18 Dec 2026 04:18:59 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeWvJ-000000004bV-21II;
	Fri, 18 Dec 2026 12:18:57 +0000
Date: Fri, 18 Dec 2026 13:18:42 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH v2 3/3] scsi: target: xcopy: Honour write protection of
 the destination LUN
Message-ID: <20261218131604.nHs8OWw0-lkp@intel.com>
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline

Unfiltered warning: this smatch report is sent as-is and has not been
reviewed for false positives, so please treat it with due skepticism.

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
In-Reply-To: <20261217013904.30066-3-sujaltuladhar1231@gmail.com>
References: <20261217013904.30066-3-sujaltuladhar1231@gmail.com>
TO: Sujal Tuladhar <sujaltuladhar1231@gmail.com>
TO: "Martin K. Petersen" <mkp@kernel.org>
CC: linux-scsi@vger.kernel.org
CC: target-devel@vger.kernel.org

Hi Sujal,

kernel test robot noticed the following build warnings:

[auto build test WARNING on mkp-scsi/for-next]
[also build test WARNING on jejb-scsi/for-next linus/master v7.4-rc7 next-20261217]
[cannot apply to linux-review/Sujal-Tuladhar/scsi-target-sbc-Reject-WRITE-SAME-without-a-data-out-buffer/20261217-025008]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Sujal-Tuladhar/scsi-target-sbc-Reject-WRITE-SAME-without-a-data-out-buffer/20261217-123903
base:   https://git.kernel.org/pub/scm/linux/kernel/git/mkp/scsi.git for-next
patch link:    https://lore.kernel.org/r/20261217013904.30066-3-sujaltuladhar1231%40gmail.com
patch subject: [PATCH v2 3/3] scsi: target: xcopy: Honour write protection of the destination LUN
:::::: branch date: 35 hours ago
:::::: commit date: 35 hours ago
config: arc-randconfig-2200-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218131604.nHs8OWw0-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 12.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261218131604.nHs8OWw0-lkp@intel.com/

smatch warnings:
drivers/target/target_core_xcopy.c:112 target_xcopy_locate_se_dev_e4() warn: missing unwind goto?

vim +112 drivers/target/target_core_xcopy.c

cbf031f425fd0b3 Nicholas Bellinger 2013-08-20   68  
2896c93811e39d6 David Disseldorp   2020-11-03   69  static int target_xcopy_locate_se_dev_e4(struct se_session *sess,
2896c93811e39d6 David Disseldorp   2020-11-03   70  					const unsigned char *dev_wwn,
ac392f3896f45b8 Sujal Tuladhar     2026-12-17   71  					bool write,
2896c93811e39d6 David Disseldorp   2020-11-03   72  					struct se_device **_found_dev,
2896c93811e39d6 David Disseldorp   2020-11-03   73  					struct percpu_ref **_found_lun_ref)
6906d008b4b06e4 Mike Christie      2017-06-23   74  {
2896c93811e39d6 David Disseldorp   2020-11-03   75  	struct se_dev_entry *deve;
2896c93811e39d6 David Disseldorp   2020-11-03   76  	struct se_node_acl *nacl;
2896c93811e39d6 David Disseldorp   2020-11-03   77  	struct se_lun *this_lun = NULL;
2896c93811e39d6 David Disseldorp   2020-11-03   78  	struct se_device *found_dev = NULL;
ac392f3896f45b8 Sujal Tuladhar     2026-12-17   79  	bool write_protected = false;
2896c93811e39d6 David Disseldorp   2020-11-03   80  
2896c93811e39d6 David Disseldorp   2020-11-03   81  	/* cmd with NULL sess indicates no associated $FABRIC_MOD */
2896c93811e39d6 David Disseldorp   2020-11-03   82  	if (!sess)
2896c93811e39d6 David Disseldorp   2020-11-03   83  		goto err_out;
2896c93811e39d6 David Disseldorp   2020-11-03   84  
2896c93811e39d6 David Disseldorp   2020-11-03   85  	pr_debug("XCOPY 0xe4: searching for: %*ph\n",
2896c93811e39d6 David Disseldorp   2020-11-03   86  		 XCOPY_NAA_IEEE_REGEX_LEN, dev_wwn);
2896c93811e39d6 David Disseldorp   2020-11-03   87  
2896c93811e39d6 David Disseldorp   2020-11-03   88  	nacl = sess->se_node_acl;
2896c93811e39d6 David Disseldorp   2020-11-03   89  	rcu_read_lock();
2896c93811e39d6 David Disseldorp   2020-11-03   90  	hlist_for_each_entry_rcu(deve, &nacl->lun_entry_hlist, link) {
2896c93811e39d6 David Disseldorp   2020-11-03   91  		struct se_device *this_dev;
2896c93811e39d6 David Disseldorp   2020-11-03   92  		int rc;
6906d008b4b06e4 Mike Christie      2017-06-23   93  
ef4f7e4bf1dc26a Dmitry Bogdanov    2022-07-28   94  		this_lun = deve->se_lun;
2896c93811e39d6 David Disseldorp   2020-11-03   95  		this_dev = rcu_dereference_raw(this_lun->lun_se_dev);
2896c93811e39d6 David Disseldorp   2020-11-03   96  
2896c93811e39d6 David Disseldorp   2020-11-03   97  		rc = target_xcopy_locate_se_dev_e4_iter(this_dev, dev_wwn);
2896c93811e39d6 David Disseldorp   2020-11-03   98  		if (rc) {
ac392f3896f45b8 Sujal Tuladhar     2026-12-17   99  			/* It may also be mapped read-write through another LUN. */
ac392f3896f45b8 Sujal Tuladhar     2026-12-17  100  			if (write && deve->lun_access_ro) {
ac392f3896f45b8 Sujal Tuladhar     2026-12-17  101  				write_protected = true;
ac392f3896f45b8 Sujal Tuladhar     2026-12-17  102  				continue;
ac392f3896f45b8 Sujal Tuladhar     2026-12-17  103  			}
2896c93811e39d6 David Disseldorp   2020-11-03  104  			if (percpu_ref_tryget_live(&this_lun->lun_ref))
2896c93811e39d6 David Disseldorp   2020-11-03  105  				found_dev = this_dev;
2896c93811e39d6 David Disseldorp   2020-11-03  106  			break;
2896c93811e39d6 David Disseldorp   2020-11-03  107  		}
2896c93811e39d6 David Disseldorp   2020-11-03  108  	}
2896c93811e39d6 David Disseldorp   2020-11-03  109  	rcu_read_unlock();
ac392f3896f45b8 Sujal Tuladhar     2026-12-17  110  	if (!found_dev) {
ac392f3896f45b8 Sujal Tuladhar     2026-12-17  111  		if (write_protected)
ac392f3896f45b8 Sujal Tuladhar     2026-12-17 @112  			return -EROFS;
2896c93811e39d6 David Disseldorp   2020-11-03  113  		goto err_out;
ac392f3896f45b8 Sujal Tuladhar     2026-12-17  114  	}
6906d008b4b06e4 Mike Christie      2017-06-23  115  
2896c93811e39d6 David Disseldorp   2020-11-03  116  	pr_debug("lun_ref held for se_dev: %p se_dev->se_dev_group: %p\n",
2896c93811e39d6 David Disseldorp   2020-11-03  117  		 found_dev, &found_dev->dev_group);
2896c93811e39d6 David Disseldorp   2020-11-03  118  	*_found_dev = found_dev;
2896c93811e39d6 David Disseldorp   2020-11-03  119  	*_found_lun_ref = &this_lun->lun_ref;
6906d008b4b06e4 Mike Christie      2017-06-23  120  	return 0;
2896c93811e39d6 David Disseldorp   2020-11-03  121  err_out:
449a137846c8482 Nicholas Bellinger 2016-10-08  122  	pr_debug_ratelimited("Unable to locate 0xe4 descriptor for EXTENDED_COPY\n");
cbf031f425fd0b3 Nicholas Bellinger 2013-08-20  123  	return -EINVAL;
cbf031f425fd0b3 Nicholas Bellinger 2013-08-20  124  }
cbf031f425fd0b3 Nicholas Bellinger 2013-08-20  125  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
