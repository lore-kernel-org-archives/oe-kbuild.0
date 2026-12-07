Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.7
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796647704;
	b=vA17AKyRe6sfutFqNu4NxuBbOT8jCkrzXGZhN4qGJiCOUSauIIaGyteJOXYAXo/JEOI5
	 1CerAHlxBi/mk8Zu1zrjtxUT78mfcyJDmAAJWvMIZsN3vDtmPdK+Fj87+xQWHmLx5N/Cm
	 UX+rumMoKm3fNlhnBneH3pRxGZNHxP9n0o0zwkH2xVc3UBe0RvKLy+LQVJmQ3Fxic37NV
	 uKiJ6hB0oG/HnVV3tUOVvQNLqM1BfftGesOCsNs1XZi6vJSbn+qZrNYfUbAcFS5OjBor9
	 t+Wx+ylTQuycY7htqSqB8aNrFrRVnmd/eo5z7pXYdXa7/8nknwU/XjMNhmxbkTGCbdg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796647704;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=APgjXE6qaDFpOwYeoBPB+xFo4z51tPAPX055WDFAh0I=;
	b=FSo2gVXZWrQ4HYZ2oSsDMvIi/jorEUzHhcMWX48g6hEcXUKac2p07e+r1i1LoNXrnGnK
	 upGXDF//YQ0DI1k+j9fVMepGb9nFx39gax3uFcQ8Ce1oACW8Lxky5iPL7LKQ7MV25o/pO
	 KiXyroP5hA3osfXO1/1Dkyy05rU14FSYJ9NlIokcT/4VVoJwpo+bogRFAU9n7mXMDyMq4
	 yodZetm6reRkW6lQPNH5UnRA+vtUn51exJgepzcDkxVIrk5Fc93r8O2h9f3krSjNmWM0v
	 C7CbS0+5N6gMcCk6koW75HZysVDyJh/DQlvfG5ES/ZaSoUM0GBcVEHxqmsg3bE378lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LFEvs7p4;
	arc=none smtp.remote-ip=192.198.163.7
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.7])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E276606A68A
	for <oe-kbuild@lists.linux.dev>; Mon,  7 Dec 2026 12:48:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E276606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=LFEvs7p4
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796647704; x=1828183704;
  h=date:from:to:cc:subject:message-id;
  bh=APgjXE6qaDFpOwYeoBPB+xFo4z51tPAPX055WDFAh0I=;
  b=LFEvs7p47Zg9cBrW4/h+BrqjuRNTOVxEciMT2OKeqAPIiTF0o4iM10QG
   uWrvpIEcwOXqTuRJVTneyMGTOVIMkB86om4gdI7MrAbPaEo0eT+SfIxYl
   xj2p5taGeCzkkm4UbNDkzkhreMYhDF7nMYvaQ8xLhZo04IRDW28dlztgS
   AJFnmSGfDdc7SI3hwEQVaHqJRRpyEIKzcrugUxEz77VNF90UfwkBQ8hpZ
   sHOYrkjnuj9SBegLmsx1UwuE3RBm642u0H2O09NePHcX8X6j25A55aXxf
   +JMf5cX45uyzIq0WOAKkLD1Rgcd0GekMBHpUert6Ut1tRJuVSOUmAscYw
   A==;
X-CSE-ConnectionGUID: AHQ5/aq9RAC5kfo1e1xmRA==
X-CSE-MsgGUID: /IGvtsSETnaV/jpUjxo1Rw==
X-IronPort-AV: E=McAfee;i="6800,10657,11989"; a="5411622"
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="5411622"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa101.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 07 Dec 2026 04:48:23 -0800
X-CSE-ConnectionGUID: nyWcnddzT4GHkJv/6j0BWQ==
X-CSE-MsgGUID: cVTpSPRBTkurYXsXFljBJQ==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,83,1794902400"; 
   d="scan'208";a="16700230"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa013.fm.intel.com with ESMTP; 07 Dec 2026 04:48:22 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xaY8i-00000001pbm-1oiP;
	Mon, 07 Dec 2026 12:48:20 +0000
Date: Mon, 07 Dec 2026 20:48:07 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [mkp-scsi:for-next 40/61] include/scsi/scsi_dbg.h:34:14:
 error: 'VARIABLE_LENGTH_CMD' undeclared
Message-ID: <20261207204333.nQwxo8fE-lkp@intel.com>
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
TO: Nayeon Kim <nayeoni.kim@samsung.com>
CC: "Martin K. Petersen (Oracle)" <mkp@kernel.org>
CC: Bean Huo <beanhuo@micron.com>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/mkp/scsi.git for-next
head:   60a37fefc2cf68f68b03a02f3e49d0b4a08e5e8e
commit: 8bcfd8f647348963f8fe5259a1a3d70e5671b997 [40/61] scsi: ufs: rpmb: Return -EIO instead of SCSI result on failure
:::::: branch date: 32 hours ago
:::::: commit date: 8 days ago
config: csky-randconfig-1000-20261207 (https://download.01.org/0day-ci/archive/20261207/20261207204333.nQwxo8fE-lkp@intel.com/config)
compiler: csky-linux-gcc (GCC) 15.3.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207204333.nQwxo8fE-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261207204333.nQwxo8fE-lkp@intel.com/

All errors (new ones prefixed by >>):

   In file included from drivers/ufs/core/ufs-rpmb.c:22:
   include/scsi/scsi_dbg.h: In function 'scsi_opcode_sa_name':
>> include/scsi/scsi_dbg.h:34:14: error: 'VARIABLE_LENGTH_CMD' undeclared (first use in this function)
      34 |         case VARIABLE_LENGTH_CMD:
         |              ^~~~~~~~~~~~~~~~~~~
   include/scsi/scsi_dbg.h:34:14: note: each undeclared identifier is reported only once for each function it appears in
>> include/scsi/scsi_dbg.h:35:14: error: 'MAINTENANCE_IN' undeclared (first use in this function)
      35 |         case MAINTENANCE_IN:
         |              ^~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:36:14: error: 'MAINTENANCE_OUT' undeclared (first use in this function)
      36 |         case MAINTENANCE_OUT:
         |              ^~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:37:14: error: 'PERSISTENT_RESERVE_IN' undeclared (first use in this function)
      37 |         case PERSISTENT_RESERVE_IN:
         |              ^~~~~~~~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:38:14: error: 'PERSISTENT_RESERVE_OUT' undeclared (first use in this function)
      38 |         case PERSISTENT_RESERVE_OUT:
         |              ^~~~~~~~~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:39:14: error: 'SERVICE_ACTION_IN_12' undeclared (first use in this function)
      39 |         case SERVICE_ACTION_IN_12:
         |              ^~~~~~~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:40:14: error: 'SERVICE_ACTION_OUT_12' undeclared (first use in this function)
      40 |         case SERVICE_ACTION_OUT_12:
         |              ^~~~~~~~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:41:14: error: 'SERVICE_ACTION_BIDIRECTIONAL' undeclared (first use in this function)
      41 |         case SERVICE_ACTION_BIDIRECTIONAL:
         |              ^~~~~~~~~~~~~~~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:42:14: error: 'SERVICE_ACTION_IN_16' undeclared (first use in this function)
      42 |         case SERVICE_ACTION_IN_16:
         |              ^~~~~~~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:43:14: error: 'SERVICE_ACTION_OUT_16' undeclared (first use in this function)
      43 |         case SERVICE_ACTION_OUT_16:
         |              ^~~~~~~~~~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:44:14: error: 'EXTENDED_COPY' undeclared (first use in this function)
      44 |         case EXTENDED_COPY:
         |              ^~~~~~~~~~~~~
>> include/scsi/scsi_dbg.h:45:14: error: 'RECEIVE_COPY_RESULTS' undeclared (first use in this function)
      45 |         case RECEIVE_COPY_RESULTS:
         |              ^~~~~~~~~~~~~~~~~~~~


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
