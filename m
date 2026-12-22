Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797916592;
	b=GwFfbJHwsHQ4VS4P2Ro1SK20jjDRBzxeCKq0duJGzserP2saY+SDS1wDjMA8O7bIW3kd
	 H0Au+ukaCVcKQbMkrZlpJ9i4jZvyGe6PdTRQ0+mhf7LgCpHgCKo2rX4unQedL5GZrG+1+
	 yX7pyfjugQjhajSQgf++0NTBTOAig9te5h5cBb4hZFBRDCTR8JX2wMRxvnKldyswQsmnC
	 4TFjTDGnP98PY668S8Q/e6TtqhgpUKNi+GFmoVcgQmllDG2w8A3+1ag2c7djeEfM3j5qk
	 bXqDbmiVMhPIt6rRY09lp2+2LXeV2gTm6QfXuHc5fWmybcQh1PB7rjUjuWU9dejiZ9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797916592;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=tTxUILuCkP2GvnQNdnq5iq/cIfKpzL6/cixMPxhKGl8=;
	b=bMUYRP2Fu+tI2O0jD5TftOV6iVqdvBhrgk1lXPKHvvfTaWxHNReenaGAAoVvmAKPKpwW
	 +WDv+tJYFy4JKxPvX7NktqpeWoq3mFBb8YkYVUWn7qK6iZPsYVkCk7KzxhFG9h2hiHkzr
	 dSbdnFKwYxbXdR1QqAhRPwePGiJyqX6M/noV7t1TuSGayk7OIF/HQeV7iV/2E3CW1sWLt
	 H5J9SdxBwszxpCA+2PM41A/pCy/2aDmlQ0RZfGmBQ6OueDD+LvIcimPAtJNPnMmgSzVi2
	 pl/vW8L/v3sWcJ+UowduWXknOTA50nIVzILjl1vJpQoYK5bGFNWefyyCPq20OrPak4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OpxKI0gT;
	arc=none smtp.remote-ip=198.175.65.18
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.18])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 17115606A333
	for <oe-kbuild@lists.linux.dev>; Tue, 22 Dec 2026 05:16:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 17115606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=OpxKI0gT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797916592; x=1829452592;
  h=date:from:to:cc:subject:message-id;
  bh=tTxUILuCkP2GvnQNdnq5iq/cIfKpzL6/cixMPxhKGl8=;
  b=OpxKI0gTs3heOyEsQKBGy/f4fpMexLAPXA4VLZsH2nNm49detQ3E3LZS
   diHv91ijaRDzWFBmsWU5E6bnv1Q9hQ9/cDEOKaKwLRsN4uFBpLJhiRsS6
   rZgbPwe3AiYypU1HkbysTkyALxgtCH9PU7SZW8YHmOmAZN3ooVct6BlKo
   APZIAW1CKL1jpWc+uEt6i1uXYQxNfcHgtWjBKew8EYmeLcjwECYjX2/3A
   CHmcy7b3+hAzx483unhuql7TpspslK5crORI4LrInDt3xdke5sHuU1Mmq
   PxaUyREec2yZX+HUr+xABo17upMklH5zN76mJemXBnKE+eyZT7c51ztPQ
   A==;
X-CSE-ConnectionGUID: TywUxTSXQQivWUZl68Show==
X-CSE-MsgGUID: JjGT6hdYRqioMLI72LtAjw==
X-IronPort-AV: E=McAfee;i="6800,10657,12003"; a="7031146"
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="7031146"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa110.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 21 Dec 2026 21:16:31 -0800
X-CSE-ConnectionGUID: 6ewLJCE7R0CAr5QcFQxdyw==
X-CSE-MsgGUID: ww/RxgXKQFul9k0MUIZ1Og==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,118,1794902400"; 
   d="scan'208";a="10524275"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 21 Dec 2026 21:16:31 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xfsEe-000000000fR-3Vti;
	Tue, 22 Dec 2026 05:16:28 +0000
Date: Tue, 22 Dec 2026 06:16:11 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 10607/23625]
 include/scsi/scsi_dbg.h:34:7: error: use of undeclared identifier
 'VARIABLE_LENGTH_CMD'
Message-ID: <20261222061300.WocWsJxT-lkp@intel.com>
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
CC: llvm@lists.linux.dev
CC: oe-kbuild-all@lists.linux.dev
TO: Nayeon Kim <nayeoni.kim@samsung.com>
CC: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
CC: Bean Huo <beanhuo@micron.com>

Hi Nayeon,

FYI, the error/warning still remains.

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   742bc5bf1c12d4ca86de3d45fc3347781332dd54
commit: 8bcfd8f647348963f8fe5259a1a3d70e5671b997 [10607/23625] scsi: ufs: rpmb: Return -EIO instead of SCSI result on failure
:::::: branch date: 12 hours ago
:::::: commit date: 3 weeks ago
config: riscv-randconfig-2005-20261222 (https://download.01.org/0day-ci/archive/20261222/20261222061300.WocWsJxT-lkp@intel.com/config)
compiler: clang version 24.0.0git (https://github.com/llvm/llvm-project 16105a325d310780517beb33f5376a812e6c4bc2)
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261222/20261222061300.WocWsJxT-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261222061300.WocWsJxT-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from drivers/ufs/core/ufs-rpmb.c:22:
>> include/scsi/scsi_dbg.h:34:7: error: use of undeclared identifier 'VARIABLE_LENGTH_CMD'
      34 |         case VARIABLE_LENGTH_CMD:
         |              ^~~~~~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:35:7: error: use of undeclared identifier 'MAINTENANCE_IN'
      35 |         case MAINTENANCE_IN:
         |              ^~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:36:7: error: use of undeclared identifier 'MAINTENANCE_OUT'
      36 |         case MAINTENANCE_OUT:
         |              ^~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:37:7: error: use of undeclared identifier 'PERSISTENT_RESERVE_IN'
      37 |         case PERSISTENT_RESERVE_IN:
         |              ^~~~~~~~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:38:7: error: use of undeclared identifier 'PERSISTENT_RESERVE_OUT'
      38 |         case PERSISTENT_RESERVE_OUT:
         |              ^~~~~~~~~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:39:7: error: use of undeclared identifier 'SERVICE_ACTION_IN_12'
      39 |         case SERVICE_ACTION_IN_12:
         |              ^~~~~~~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:40:7: error: use of undeclared identifier 'SERVICE_ACTION_OUT_12'
      40 |         case SERVICE_ACTION_OUT_12:
         |              ^~~~~~~~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:41:7: error: use of undeclared identifier 'SERVICE_ACTION_BIDIRECTIONAL'
      41 |         case SERVICE_ACTION_BIDIRECTIONAL:
         |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:42:7: error: use of undeclared identifier 'SERVICE_ACTION_IN_16'
      42 |         case SERVICE_ACTION_IN_16:
         |              ^~~~~~~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:43:7: error: use of undeclared identifier 'SERVICE_ACTION_OUT_16'
      43 |         case SERVICE_ACTION_OUT_16:
         |              ^~~~~~~~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:44:7: error: use of undeclared identifier 'EXTENDED_COPY'
      44 |         case EXTENDED_COPY:
         |              ^~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:45:7: error: use of undeclared identifier 'RECEIVE_COPY_RESULTS'
      45 |         case RECEIVE_COPY_RESULTS:
         |              ^~~~~~~~~~~~~~~~~~~~
   12 errors generated.


vim +/VARIABLE_LENGTH_CMD +34 include/scsi/scsi_dbg.h

2dd951ecd511756 Hannes Reinecke 2015-01-08  19  
2dd951ecd511756 Hannes Reinecke 2015-01-08  20  #ifdef CONFIG_SCSI_CONSTANTS
2dd951ecd511756 Hannes Reinecke 2015-01-08  21  extern bool scsi_opcode_sa_name(int, int, const char **, const char **);
^1da177e4c3f415 Linus Torvalds  2005-04-16  22  extern const char *scsi_sense_key_string(unsigned char);
319c440e4e4599a Damien Le Moal  2026-09-08  23  extern const char *scsi_extd_sense_format(const struct scsi_sense_hdr *sshdr,
319c440e4e4599a Damien Le Moal  2026-09-08  24  					  const char **fmt);
2dd951ecd511756 Hannes Reinecke 2015-01-08  25  extern const char *scsi_mlreturn_string(int);
2dd951ecd511756 Hannes Reinecke 2015-01-08  26  extern const char *scsi_hostbyte_string(int);
2dd951ecd511756 Hannes Reinecke 2015-01-08  27  #else
2dd951ecd511756 Hannes Reinecke 2015-01-08  28  static inline bool
2dd951ecd511756 Hannes Reinecke 2015-01-08  29  scsi_opcode_sa_name(int cmd, int sa,
2dd951ecd511756 Hannes Reinecke 2015-01-08  30  		    const char **cdb_name, const char **sa_name)
2dd951ecd511756 Hannes Reinecke 2015-01-08  31  {
2dd951ecd511756 Hannes Reinecke 2015-01-08  32  	*cdb_name = NULL;
2dd951ecd511756 Hannes Reinecke 2015-01-08  33  	switch (cmd) {
2dd951ecd511756 Hannes Reinecke 2015-01-08 @34  	case VARIABLE_LENGTH_CMD:
2dd951ecd511756 Hannes Reinecke 2015-01-08 @35  	case MAINTENANCE_IN:
2dd951ecd511756 Hannes Reinecke 2015-01-08 @36  	case MAINTENANCE_OUT:
2dd951ecd511756 Hannes Reinecke 2015-01-08 @37  	case PERSISTENT_RESERVE_IN:
2dd951ecd511756 Hannes Reinecke 2015-01-08 @38  	case PERSISTENT_RESERVE_OUT:
2dd951ecd511756 Hannes Reinecke 2015-01-08 @39  	case SERVICE_ACTION_IN_12:
2dd951ecd511756 Hannes Reinecke 2015-01-08 @40  	case SERVICE_ACTION_OUT_12:
2dd951ecd511756 Hannes Reinecke 2015-01-08 @41  	case SERVICE_ACTION_BIDIRECTIONAL:
2dd951ecd511756 Hannes Reinecke 2015-01-08 @42  	case SERVICE_ACTION_IN_16:
2dd951ecd511756 Hannes Reinecke 2015-01-08 @43  	case SERVICE_ACTION_OUT_16:
2dd951ecd511756 Hannes Reinecke 2015-01-08 @44  	case EXTENDED_COPY:
2dd951ecd511756 Hannes Reinecke 2015-01-08 @45  	case RECEIVE_COPY_RESULTS:
2dd951ecd511756 Hannes Reinecke 2015-01-08  46  		*sa_name = NULL;
2dd951ecd511756 Hannes Reinecke 2015-01-08  47  		return true;
2dd951ecd511756 Hannes Reinecke 2015-01-08  48  	default:
2dd951ecd511756 Hannes Reinecke 2015-01-08  49  		return false;
2dd951ecd511756 Hannes Reinecke 2015-01-08  50  	}
2dd951ecd511756 Hannes Reinecke 2015-01-08  51  }
2dd951ecd511756 Hannes Reinecke 2015-01-08  52  

:::::: The code at line 34 was first introduced by commit
:::::: 2dd951ecd511756f405ae9324db87bb0159f6225 scsi: Conditionally compile in constants.c

:::::: TO: Hannes Reinecke <hare@suse.de>
:::::: CC: Christoph Hellwig <hch@lst.de>

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
