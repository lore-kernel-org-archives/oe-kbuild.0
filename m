Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796165210;
	b=tiqKXoZtx0AKemreOhlGQz2HjVOr8QKUas8kaSrHqqiuREoqtuakGxWxcy9/U3WHnmyc
	 fwF2gWScJSQrUxUCuabgS4VxBASI/XJpSdIeP4lrvPdrFffbF4/5XZ2jBQuG0xrCMPDRn
	 0iTZgYakl7EamqWNUyZesnFXfLUMYKjh6bOSQEX9MkXQhcmM9MWdGCABSPSuyEo7hKqOi
	 07Pxrtqw7X4udXU2k+nn2rAiCbCFmL6X+FSf3Rtwt+rY+oEQ8StxJ+D3RWNJub8Qrw4nt
	 3vrl+CDFAhuj/UcQNc8/o+L0J72wCzjAdEpTmMO5Sti3OT9oHAwgvfuoyDpiwX7ItoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796165210;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:User-Agent;
	bh=Z9aSvuYrE05bcqJuxG5oddEG9sPfs1cUbp4+zY/5vKk=;
	b=21oN2RIg9DW7vy3m1s1WtlKo38BmCrSC6WQ4xUjkgyw75cEyDtjdPU6gNbJSwgE5tCOr
	 iCu/zbjGeIqz+p0RKfauTd0NHpydb9eBHfVF9LqegIQzRCwPBZGScnFugTCR0RSwVi4dX
	 mX7JaXSpqVVgAQyFm67msJYRArA2LnjWb2BhoaKd4D/sGJiEVfqjG1Fil5pe0Z3le+6NN
	 Beyxds8NuJaO181yoyKjemsaWfI+zdrklQikZjwKpSLL/cSZr3Vo27wnrmeK/g4ax8cw1
	 sPBElfkvuwCrS47/WbxbCUlTGx+GWeyCut0hcTXEg3lislSYRKBgsff+3WSDIoNsK9w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HRKZpZjs;
	arc=none smtp.remote-ip=192.198.163.9
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.9])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F39606A31A
	for <oe-kbuild@lists.linux.dev>; Tue,  1 Dec 2026 22:46:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F39606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=HRKZpZjs
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1796165210; x=1827701210;
  h=date:from:to:cc:subject:message-id;
  bh=Z9aSvuYrE05bcqJuxG5oddEG9sPfs1cUbp4+zY/5vKk=;
  b=HRKZpZjsUuTWwcQetUVU/ZAyClWm9QYbICCmE43bNrdhzgYxKiNdO/RF
   hLWdmtHAtqR15i8RgnIsQaDy9dj9EhKomI9HFz78DNg/in3YjIfNDH80A
   AzA+RvgTIAX+kXDXxtAKDVCiHc3WSmKKdRxeZR9Qesv5blZ1fJjeSqHds
   Iq7On2dNgcxxAhlPXt/Q2qtSnxAdWfIcLoAgNXD6b59tEifqZe+iK9FZ7
   6MHnk2tS5Y/KlvExipFkU1KMgoJTvSuhG/wrHQk0DGn/MLNCmPhYqo9Vn
   sM/CfXo827TzuhNA8kShqReBnsRyRlXSZB/mbkR/Fp8QT50IF+Bc4b5FY
   Q==;
X-CSE-ConnectionGUID: /9tWSQVgSiOClp6Do6Pzag==
X-CSE-MsgGUID: oZo7++blT3ylapgTDGqGqw==
X-IronPort-AV: E=McAfee;i="6800,10657,11983"; a="4918349"
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="4918349"
Received: from fmviesa013.fm.intel.com ([10.60.135.153])
  by fmvoesa103.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 01 Dec 2026 14:46:50 -0800
X-CSE-ConnectionGUID: 1e5XUO6kT1mOUXE6hHXc1g==
X-CSE-MsgGUID: eu/Ul/1kTyyW17FtQ4C7Rg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.27,245,1787036400"; 
   d="scan'208";a="15332672"
Received: from lkp-server01.sh.intel.com (HELO 0caa9d2d175c) ([10.239.97.150])
  by fmviesa013.fm.intel.com with ESMTP; 01 Dec 2026 14:46:48 -0800
Received: from kbuild by 0caa9d2d175c with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xYWcX-00000001e0b-2seP;
	Tue, 01 Dec 2026 22:46:45 +0000
Date: Wed, 02 Dec 2026 06:46:14 +0800
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com
Subject: [linux-next:master 8522/12997]
 zstd_decompress_block.c:undefined reference to `__st_r13_to_r18'
Message-ID: <20261202064343.eypI7kHv-lkp@intel.com>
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
:::::: Manual check reason: "only suspicious fbc files changed"
:::::: 

BCC: lkp@intel.com
CC: oe-kbuild-all@lists.linux.dev
TO: Vineet Gupta <vgupta@kernel.org>
CC: linux-snps-arc@lists.infradead.org
CC: Arnd Bergmann <arnd@arndb.de>

tree:   https://git.kernel.org/pub/scm/linux/kernel/git/next/linux-next.git master
head:   253f86660c1f882fbf554db5eaa34bc5d66dc7e8
commit: 2af7e26affe0d25e8461fefd340284a002c36e07 [8522/12997] ARC: stop linking libgcc
:::::: branch date: 27 hours ago
:::::: commit date: 9 days ago
config: arc-randconfig-1001-20261202 (https://download.01.org/0day-ci/archive/20261202/20261202064343.eypI7kHv-lkp@intel.com/config)
compiler: arc-linux-gcc (GCC) 12.5.0
reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261202/20261202064343.eypI7kHv-lkp@intel.com/reproduce)

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Closes: https://lore.kernel.org/r/20261202064343.eypI7kHv-lkp@intel.com/

All errors (new ones prefixed by >>):

   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_safecopyDstBeforeSrc':
>> zstd_decompress_block.c:(.text+0xe4): undefined reference to `__st_r13_to_r18'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0xe4): undefined reference to `__st_r13_to_r18'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x168): undefined reference to `__ld_r13_to_r18_ret'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x168): undefined reference to `__ld_r13_to_r18_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_safecopy':
>> zstd_decompress_block.c:(.text+0x1cc): undefined reference to `__st_r13_to_r19'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x1cc): undefined reference to `__st_r13_to_r19'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x32a): undefined reference to `__ld_r13_to_r19_ret'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x32a): undefined reference to `__ld_r13_to_r19_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_execSequenceEndSplitLitBuffer':
>> zstd_decompress_block.c:(.text+0x334): undefined reference to `__st_r13_to_r22'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x334): undefined reference to `__st_r13_to_r22'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x3e0): undefined reference to `__ld_r13_to_r22_ret'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x3e0): undefined reference to `__ld_r13_to_r22_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_execSequenceEnd':
>> zstd_decompress_block.c:(.text+0x3e8): undefined reference to `__st_r13_to_r23'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x3e8): undefined reference to `__st_r13_to_r23'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x4a0): undefined reference to `__ld_r13_to_r23_ret'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x4a0): undefined reference to `__ld_r13_to_r23_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decodeLiteralsBlock':
>> zstd_decompress_block.c:(.text+0x4a8): undefined reference to `__st_r13_to_r24'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x4a8): undefined reference to `__st_r13_to_r24'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x8d2): undefined reference to `__ld_r13_to_r24_ret'
>> arc-linux-ld: zstd_decompress_block.c:(.text+0x8d2): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `BIT_initDStream':
   zstd_decompress_block.c:(.text+0x8dc): undefined reference to `__st_r13_to_r15'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x8dc): undefined reference to `__st_r13_to_r15'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x98e): undefined reference to `__ld_r13_to_r15_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x98e): undefined reference to `__ld_r13_to_r15_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_initFseState':
   zstd_decompress_block.c:(.text+0x9c4): undefined reference to `__st_r13_to_r15'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x9c4): undefined reference to `__st_r13_to_r15'
   arc-linux-ld: zstd_decompress_block.c:(.text+0xa44): undefined reference to `__ld_r13_to_r15_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0xa44): undefined reference to `__ld_r13_to_r15_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressSequencesLong_default.constprop.0':
   zstd_decompress_block.c:(.text+0xa4c): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: zstd_decompress_block.c:(.text+0xa4c): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x2228): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x2228): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressSequencesSplitLitBuffer_default.constprop.0':
   zstd_decompress_block.c:(.text+0x2230): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x2230): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3108): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3108): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressSequences_default.constprop.0':
   zstd_decompress_block.c:(.text+0x3110): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3110): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x377c): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x377c): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_buildFSETable_body_default.constprop.0':
   zstd_decompress_block.c:(.text+0x3788): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3788): undefined reference to `__st_r13_to_r24'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3948): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3948): undefined reference to `__ld_r13_to_r24_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_buildSeqTable.constprop.0':
   zstd_decompress_block.c:(.text+0x3950): undefined reference to `__st_r13_to_r18'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3950): undefined reference to `__st_r13_to_r18'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3a2e): undefined reference to `__ld_r13_to_r18_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3a2e): undefined reference to `__ld_r13_to_r18_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decodeSeqHeaders':
   zstd_decompress_block.c:(.text+0x3a9c): undefined reference to `__st_r13_to_r21'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3a9c): undefined reference to `__st_r13_to_r21'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3c24): undefined reference to `__ld_r13_to_r21_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3c24): undefined reference to `__ld_r13_to_r21_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressBlock_internal':
   zstd_decompress_block.c:(.text+0x3c2c): undefined reference to `__st_r13_to_r22'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3c2c): undefined reference to `__st_r13_to_r22'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3d92): undefined reference to `__ld_r13_to_r22'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3d92): undefined reference to `__ld_r13_to_r22'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3dbc): undefined reference to `__ld_r13_to_r22'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3dbc): undefined reference to `__ld_r13_to_r22'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3dcc): undefined reference to `__ld_r13_to_r22'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o:zstd_decompress_block.c:(.text+0x3dcc): more undefined references to `__ld_r13_to_r22' follow
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressBlock_internal':
   zstd_decompress_block.c:(.text+0x3de8): undefined reference to `__ld_r13_to_r22_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3de8): undefined reference to `__ld_r13_to_r22_ret'
   arc-linux-ld: lib/zstd/decompress/zstd_decompress_block.o: in function `ZSTD_decompressBlock_deprecated':
   zstd_decompress_block.c:(.text+0x3e20): undefined reference to `__st_r13_to_r18'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3e20): undefined reference to `__st_r13_to_r18'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3e64): undefined reference to `__ld_r13_to_r18_ret'
   arc-linux-ld: zstd_decompress_block.c:(.text+0x3e64): undefined reference to `__ld_r13_to_r18_ret'

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
