Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.13
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798621132;
	b=TjVWG6RCYSc5u9w76Gl/SpLfd2Qs1uPx47cGjJFLyut+S1aiWE9/lHLlUEyVr8Ty2vG5
	 mpib5UAX9SFYk8NuG629yAh3hcH6u1WOy9TUCg9ft89hHnwiBb9CkUtCXzoD8RseUEiZw
	 btoaV+a8p5SDIM6lp+KdtIMqn0MjhbzXrVYB4vIaScm3vj4DhZYjL8izZBX8M+jRc44Ca
	 kaCE0ktO4DmZmfYYlO5cmjAgHcA71DTvKT1obIm94zz+uJASB+j5RNGYulRPA6agauic3
	 XWM1qf+ZRhZhj5IN3OBN1djT+TCo8V5a1nr7LNUIPWKnek+k5arUkfSx51Kg8fUzA3Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798621132;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=zQqapIOxmXNwFfYxv85AV0/s6L0QFoZB2ASWgZcZQgQ=;
	b=SgbBlOAc6RtK+Uu4TUrvp1uuaqv4Df0s3aUhqFX6ZUEz9HJgeCUlRtkxsIpKJDpT1deb
	 6sAZolkUMH1qCyRCR1+hzv8/NfIOiGDY++Vah//Kz6wxdWJsABP96RsPcNbnEd8NLrK0/
	 G/ZlTptClRh9eupqgH2PYTMUo4SYPhmK+qkiA8zGnXzHKIBzMjM2sD5WLbb4gqfeSzuME
	 UGMcch0qzatrgRc8tBSEqTreypl07Mhbi3lgPyqrZr+rDHF8SomyqNXM+rVH+K169O2H8
	 CbqK2+S+YLw22BSYiWnFhFaCxBa4V/haDhsYGX9bzyAgnp/subdNo2cEbVyRJd9+mqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jhdhjkqY;
	arc=none smtp.remote-ip=198.175.65.13
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.13])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 04324606A31F
	for <oe-kbuild@lists.linux.dev>; Wed, 30 Dec 2026 08:58:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 04324606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=jhdhjkqY
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798621132; x=1830157132;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=zQqapIOxmXNwFfYxv85AV0/s6L0QFoZB2ASWgZcZQgQ=;
  b=jhdhjkqYKNYdzXbs11qk+tArVGgy4exGOlJnC+MPyJyUSNrzMuI7iS84
   9v/lRno9Y/6MwPmEIYswT8D794ZzkU10n11ARAZb38KNK+2mlka4vM6Xd
   RKSWLKbGkQggNah/ZbHqEsm7VQhz2hCmDRogXDtZZAjSd6OMEjeDnQIAy
   cEu0/xZmXSrhCCh0KAsRkG4rbsEgAP/McGSCP/DcJahPFALJP1ZSDe3og
   oPzQDpMU/lsEYkfAbF41XXilXL4FaqBSIUrpZpU8bNJj/13KUdUeNKQEX
   ju/dOyDF/1W1wjoS4QAjZ1ePJRcClDuRUUKWWv7eY4P/XrxYpmlxOEqju
   g==;
X-CSE-ConnectionGUID: saB5YPFzRGurG8M1GY5kSg==
X-CSE-MsgGUID: mpPz9RERRGGaHysygvMAxQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12010"; a="7481079"
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="7481079"
Received: from orviesa008.jf.intel.com ([10.64.159.148])
  by orvoesa105.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 30 Dec 2026 00:58:51 -0800
X-CSE-ConnectionGUID: sif/2+oETI+n+2gU8OTaPg==
X-CSE-MsgGUID: Ngz5EKfOQF+nsqUBIrfUmQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,136,1794902400"; 
   d="scan'208";a="20507748"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa008.jf.intel.com with ESMTP; 30 Dec 2026 00:58:51 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xipWC-000000004Yt-1hon;
	Wed, 30 Dec 2026 08:58:48 +0000
Date: Wed, 30 Dec 2026 09:58:35 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH v3 1/5] scsi: sd: fix cache_type_store() race with
 sd_read_cache_type()
Message-ID: <20261230095259.w9MH9691-lkp@intel.com>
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
In-Reply-To: <20261230021359.617093-2-dlemoal@kernel.org>
References: <20261230021359.617093-2-dlemoal@kernel.org>
TO: Damien Le Moal <dlemoal@kernel.org>
TO: "Martin K . Petersen" <martin.petersen@oracle.com>
TO: linux-scsi@vger.kernel.org

Hi Damien,

kernel test robot noticed the following build warnings:

[auto build test WARNING on linus/master]
[also build test WARNING on v7.4 next-20261229]
[If your patch is applied to the wrong git tree, kindly drop us a note.
And when submitting patch, we suggest to use '--base' as documented in
https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Damien-Le-Moal/scsi-sd-fix-cache_type_store-race-with-sd_read_cache_type/20261230-111355
base:   linus/master
patch link:    https://lore.kernel.org/r/20261230021359.617093-2-dlemoal%40kernel.org
patch subject: [PATCH v3 1/5] scsi: sd: fix cache_type_store() race with sd_read_cache_type()
:::::: branch date: 7 hours ago
:::::: commit date: 7 hours ago
config: sparc-randconfig-2200-20261230 (https://download.01.org/0day-ci/archive/20261230/20261230095259.w9MH9691-lkp@intel.com/config)
compiler: sparc-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261230095259.w9MH9691-lkp@intel.com/

New smatch warnings:
drivers/scsi/sd.c:348 cache_type_store() warn: inconsistent returns '&q->limits_lock'.

Old smatch warnings:
drivers/scsi/sd.c:840 scsi_disk_release() warn: always true condition '(sdkp->index >= 0) => (0-u32max >= 0)'

vim +348 drivers/scsi/sd.c

cb2fb68d064c16 Vaughan Cao             2014-06-03  270  
ee959b00c335d7 Tony Jones              2008-02-22  271  static ssize_t
e1ea2351fba3b9 Greg Kroah-Hartman      2013-07-24  272  cache_type_store(struct device *dev, struct device_attribute *attr,
ee959b00c335d7 Tony Jones              2008-02-22  273  		 const char *buf, size_t count)
6bdaa1f17dd32e James Bottomley         2006-03-18  274  {
4c11712ad0e1aa Martin K. Petersen      2017-05-25  275  	int ct, rcd, wce, sp;
ee959b00c335d7 Tony Jones              2008-02-22  276  	struct scsi_disk *sdkp = to_scsi_disk(dev);
6bdaa1f17dd32e James Bottomley         2006-03-18  277  	struct scsi_device *sdp = sdkp->device;
a995e0b38b6406 Damien Le Moal          2026-12-30  278  	struct request_queue *q = sdkp->disk->queue;
a995e0b38b6406 Damien Le Moal          2026-12-30  279  	struct queue_limits lim;
6bdaa1f17dd32e James Bottomley         2006-03-18  280  	char buffer[64];
6bdaa1f17dd32e James Bottomley         2006-03-18  281  	char *buffer_data;
6bdaa1f17dd32e James Bottomley         2006-03-18  282  	struct scsi_mode_data data;
6bdaa1f17dd32e James Bottomley         2006-03-18  283  	struct scsi_sense_hdr sshdr;
2ee3e26c673e75 Ben Hutchings           2013-05-27  284  	static const char temp[] = "temporary ";
a995e0b38b6406 Damien Le Moal          2026-12-30  285  	int cache_override, len, ret;
6bdaa1f17dd32e James Bottomley         2006-03-18  286  
89d9475610771b Hannes Reinecke         2016-10-18  287  	if (sdp->type != TYPE_DISK && sdp->type != TYPE_ZBC)
6bdaa1f17dd32e James Bottomley         2006-03-18  288  		/* no cache control on RBC devices; theoretically they
6bdaa1f17dd32e James Bottomley         2006-03-18  289  		 * can do it, but there's probably so many exceptions
6bdaa1f17dd32e James Bottomley         2006-03-18  290  		 * it's not worth the risk */
6bdaa1f17dd32e James Bottomley         2006-03-18  291  		return -EINVAL;
6bdaa1f17dd32e James Bottomley         2006-03-18  292  
39c60a0948cc06 James Bottomley         2013-04-24  293  	if (strncmp(buf, temp, sizeof(temp) - 1) == 0) {
39c60a0948cc06 James Bottomley         2013-04-24  294  		buf += sizeof(temp) - 1;
a995e0b38b6406 Damien Le Moal          2026-12-30  295  		cache_override = 1;
39c60a0948cc06 James Bottomley         2013-04-24  296  	} else {
a995e0b38b6406 Damien Le Moal          2026-12-30  297  		cache_override = 0;
39c60a0948cc06 James Bottomley         2013-04-24  298  	}
39c60a0948cc06 James Bottomley         2013-04-24  299  
4c11712ad0e1aa Martin K. Petersen      2017-05-25  300  	ct = sysfs_match_string(sd_cache_types, buf);
6bdaa1f17dd32e James Bottomley         2006-03-18  301  	if (ct < 0)
6bdaa1f17dd32e James Bottomley         2006-03-18  302  		return -EINVAL;
4c11712ad0e1aa Martin K. Petersen      2017-05-25  303  
a995e0b38b6406 Damien Le Moal          2026-12-30  304  	lim = queue_limits_start_update(q);
a995e0b38b6406 Damien Le Moal          2026-12-30  305  
6bdaa1f17dd32e James Bottomley         2006-03-18  306  	rcd = ct & 0x01 ? 1 : 0;
2eefd57b976099 Sujit Reddy Thumma      2014-08-11  307  	wce = (ct & 0x02) && !sdkp->write_prot ? 1 : 0;
39c60a0948cc06 James Bottomley         2013-04-24  308  
a995e0b38b6406 Damien Le Moal          2026-12-30  309  	sdkp->cache_override = cache_override;
39c60a0948cc06 James Bottomley         2013-04-24  310  	if (sdkp->cache_override) {
39c60a0948cc06 James Bottomley         2013-04-24  311  		sdkp->WCE = wce;
39c60a0948cc06 James Bottomley         2013-04-24  312  		sdkp->RCD = rcd;
1122c0c1cc71f7 Christoph Hellwig       2024-06-17  313  		sd_set_flush_flag(sdkp, &lim);
a995e0b38b6406 Damien Le Moal          2026-12-30  314  		ret = queue_limits_commit_update_frozen(q, &lim);
1122c0c1cc71f7 Christoph Hellwig       2024-06-17  315  		if (ret)
1122c0c1cc71f7 Christoph Hellwig       2024-06-17  316  			return ret;
39c60a0948cc06 James Bottomley         2013-04-24  317  		return count;
39c60a0948cc06 James Bottomley         2013-04-24  318  	}
39c60a0948cc06 James Bottomley         2013-04-24  319  
a995e0b38b6406 Damien Le Moal          2026-12-30  320  	queue_limits_cancel_update(q);
a995e0b38b6406 Damien Le Moal          2026-12-30  321  
a6cdc35fab0d81 Damien Le Moal          2023-05-11  322  	if (scsi_mode_sense(sdp, 0x08, 8, 0, buffer, sizeof(buffer), SD_TIMEOUT,
0610959fbbca62 Mike Christie           2020-10-01  323  			    sdkp->max_retries, &data, NULL))
6bdaa1f17dd32e James Bottomley         2006-03-18  324  		return -EINVAL;
a9312fb839e906 Andrew Morton           2006-03-25  325  	len = min_t(size_t, sizeof(buffer), data.length - data.header_length -
6bdaa1f17dd32e James Bottomley         2006-03-18  326  		  data.block_descriptor_length);
6bdaa1f17dd32e James Bottomley         2006-03-18  327  	buffer_data = buffer + data.header_length +
6bdaa1f17dd32e James Bottomley         2006-03-18  328  		data.block_descriptor_length;
6bdaa1f17dd32e James Bottomley         2006-03-18  329  	buffer_data[2] &= ~0x05;
6bdaa1f17dd32e James Bottomley         2006-03-18  330  	buffer_data[2] |= wce << 2 | rcd;
6bdaa1f17dd32e James Bottomley         2006-03-18  331  	sp = buffer_data[0] & 0x80 ? 1 : 0;
2c5d16d6a9e721 Gabriel Krisman Bertazi 2015-10-30  332  	buffer_data[0] &= ~0x80;
6bdaa1f17dd32e James Bottomley         2006-03-18  333  
44759979a49bfd Ivan Mironov            2018-12-23  334  	/*
44759979a49bfd Ivan Mironov            2018-12-23  335  	 * Ensure WP, DPOFUA, and RESERVED fields are cleared in
44759979a49bfd Ivan Mironov            2018-12-23  336  	 * received mode parameter buffer before doing MODE SELECT.
44759979a49bfd Ivan Mironov            2018-12-23  337  	 */
44759979a49bfd Ivan Mironov            2018-12-23  338  	data.device_specific = 0;
44759979a49bfd Ivan Mironov            2018-12-23  339  
c8b7ef36da0372 Mike Christie           2023-10-04  340  	ret = scsi_mode_select(sdp, 1, sp, buffer_data, len, SD_TIMEOUT,
c8b7ef36da0372 Mike Christie           2023-10-04  341  			       sdkp->max_retries, &data, &sshdr);
c8b7ef36da0372 Mike Christie           2023-10-04  342  	if (ret) {
c8b7ef36da0372 Mike Christie           2023-10-04  343  		if (ret > 0 && scsi_sense_valid(&sshdr))
e73aec8247032e Martin K. Petersen      2007-02-27  344  			sd_print_sense_hdr(sdkp, &sshdr);
6bdaa1f17dd32e James Bottomley         2006-03-18  345  		return -EINVAL;
6bdaa1f17dd32e James Bottomley         2006-03-18  346  	}
033a1b98b1f8a8 Christoph Hellwig       2020-09-01  347  	sd_revalidate_disk(sdkp->disk);
6bdaa1f17dd32e James Bottomley         2006-03-18 @348  	return count;
6bdaa1f17dd32e James Bottomley         2006-03-18  349  }
6bdaa1f17dd32e James Bottomley         2006-03-18  350  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
