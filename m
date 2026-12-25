Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798174166;
	b=o1670d7+bxP/ISDOFKn5y1lRvaV8Av7Wpw/OhQ+M1iHLVIiay49iPe9V5XWYW+Gx9vU/
	 u6zQXCcFvCBjqSjmVDXaQlyY6Aa18pPcuXYfCi4JFtGtg36jT6ju7GHKh/SrUgB5FxwF1
	 i9JGBSQHrGasi6ca/54XZF3+fBjUi1VEJAbq5I0Zq9E6YP0xlrGPzOcv1I3Y7fBiuDtJ1
	 v5Db3ahmxwnP2jRszMM8gQBjnm1j2kQD/vcyuoRbI9MxD+5vFszMzzrcRe6idtr0QEmGW
	 pq5eZddv+mCGqxkRUVXawRKW7hhHOQJ1fk0VLUJkK4gnXZlMQR9ES78+IigOodcSEMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798174166;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=wuez48bRp39rvOG7ONqGqg/AAD3y/GFzYmFNzaqHfZw=;
	b=f20oUwOmAYzVS0GABqmLsr1bDl4HSPrl7ZE/6DR0JJJd7nujgrEsX5Sgx4oVEoweRZ1Z
	 7U8SouRXcSA3tQjGUAIwEJLBA7cfkX4Fvym7AUD7IobEy80HC4DwSQez7DoaKyx9zgPj4
	 lvsXBFL/MQGlHx9jm8QCl8+ZUKM+7VezkOXy9w8yUBU6t2meb7iccAJ5Q7CWISBPDZXxx
	 dhSFR+x9bP7IvCk1G2akLUdxyms5W2yffgYjzMTRqPMMSL81m8aiKV1tNn5LsK1bG40Jb
	 jF//sLFQGg/G7KGZw55oeOyR6TK9AMHsWHU4BjFE9p6B1XtUZNAuTDc6FSCb9FzrgwA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mu7VzSPh;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 578EB606A31A
	for <oe-kbuild@lists.linux.dev>; Fri, 25 Dec 2026 04:49:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 578EB606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=mu7VzSPh
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1798174166; x=1829710166;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=wuez48bRp39rvOG7ONqGqg/AAD3y/GFzYmFNzaqHfZw=;
  b=mu7VzSPhvvfeowWLTHDtqeBUqb7WfL3jDf2B2sZ4hvyBnsvGHHMww3/o
   oLBUMTOcSwq8m+H1c/+CC0Id1Ts1xt/384I6NWP1VbEyo+DdWPAYnyzoa
   dePd8x/rRF+m6RRSDgcqD27FHmk71bwB+orF5h1GpsxdquXKZ2HJPjLB+
   zYYjK2uyB6gaz7cQAbhEiqAdiRMWOWeGFw+YOgnwwdqeqj5lkln+g1XCt
   A8JGClenhGcSqpqsWSYYkZjICbCATSGb6uZPX4hECrzLLCaWOnYUl1nr0
   LYqSufA28D7PNlJ+pFxyUy/I0UoZnmCRaxwB4hMOVfHaY5pZLowTee8hm
   Q==;
X-CSE-ConnectionGUID: hTzSB2S3R1SDYGwH0JRd1g==
X-CSE-MsgGUID: oTWR4g76RRy7aC2zVPYJpQ==
X-IronPort-AV: E=McAfee;i="6800,10657,12006"; a="7268142"
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="7268142"
Received: from fmviesa012.fm.intel.com ([10.60.135.152])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 24 Dec 2026 20:49:25 -0800
X-CSE-ConnectionGUID: Ya7x+m4VQfSbb7f0iVEt0A==
X-CSE-MsgGUID: 7CC6x8rTSiGbpOHpdVCw0Q==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,125,1794902400"; 
   d="scan'208";a="21320200"
Received: from igk-lkp-server01.igk.intel.com (HELO 13bce203e7ed) ([10.211.93.152])
  by fmviesa012.fm.intel.com with ESMTP; 24 Dec 2026 20:49:23 -0800
Received: from kbuild by 13bce203e7ed with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xgxF3-000000002Bj-2Avz;
	Fri, 25 Dec 2026 04:49:21 +0000
Date: Fri, 25 Dec 2026 05:48:54 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH v6 4/6] platform/x86: huawei-wmi: Use the bound HWMI
 device for commands
Message-ID: <20261225054154.9MoYbCA1-lkp@intel.com>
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
In-Reply-To: <C14EE12A0480224F+20261217083953.231837-4-12313607@mail.sustech.edu.cn>
References: <C14EE12A0480224F+20261217083953.231837-4-12313607@mail.sustech.edu.cn>
TO: Fuwei Xie <12313607@mail.sustech.edu.cn>
TO: "Ilpo Järvinen" <ilpo.jarvinen@linux.intel.com>
TO: Hans de Goede <hansg@kernel.org>
CC: Armin Wolf <W_Armin@gmx.de>
CC: platform-driver-x86@vger.kernel.org
CC: linux-kernel@vger.kernel.org
CC: "Eren Özen" <erenozen@protonmail.com>
CC: Zheng Shuyang <yhshzh0@gmail.com>
CC: "Christoph Müllner" <christophm30@gmail.com>
CC: Denis Yakovlev <mfthesun@vivaldi.net>
CC: Cian Ruane <cian.ruane1@gmail.com>
CC: "René Fritz" <rf@colorcube.de>

Hi Fuwei,

kernel test robot noticed the following build warnings:

[auto build test WARNING on bc1e05a16227e9e0dc5bcadc0a47136d9089ee7a]

url:    https://github.com/intel-lab-lkp/linux/commits/Fuwei-Xie/platform-x86-huawei-wmi-Bind-hotkeys-and-key-data-on-the-WMI-bus/20261217-163948
base:   bc1e05a16227e9e0dc5bcadc0a47136d9089ee7a
patch link:    https://lore.kernel.org/r/C14EE12A0480224F%2B20261217083953.231837-4-12313607%40mail.sustech.edu.cn
patch subject: [PATCH v6 4/6] platform/x86: huawei-wmi: Use the bound HWMI device for commands
:::::: branch date: 8 days ago
:::::: commit date: 8 days ago
config: x86_64-randconfig-2200-20261225 (https://download.01.org/0day-ci/archive/20261225/20261225054154.9MoYbCA1-lkp@intel.com/config)
compiler: clang version 23.1.8 (https://github.com/llvm/llvm-project 8bd1f7f0e77138b8a5a310dd1d74e74510aa32a3)
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261225054154.9MoYbCA1-lkp@intel.com/

smatch warnings:
drivers/platform/x86/huawei-wmi.c:811 huawei_wmi_fn_lock_get() error: we previously assumed 'state' could be null (see line 799)

vim +/state +811 drivers/platform/x86/huawei-wmi.c

e8e52a2b5437583 Shaposhnikov Daniil 2026-05-25  780  
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  781  static int huawei_wmi_fn_lock_get(struct huawei_wmi *huawei, int *on)
32e59d119d718cc Ayman Bagabas       2019-09-23  782  {
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  783  	u8 data[HWMI_MAX_DATA_SIZE];
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  784  	int len;
32e59d119d718cc Ayman Bagabas       2019-09-23  785  
e8e52a2b5437583 Shaposhnikov Daniil 2026-05-25  786  	if (acpi_has_method(NULL, "\\GFRS"))
e8e52a2b5437583 Shaposhnikov Daniil 2026-05-25  787  		return huawei_acpi_fn_lock_get(on);
e8e52a2b5437583 Shaposhnikov Daniil 2026-05-25  788  
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  789  	scoped_guard(mutex, &huawei->wmi_lock)
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  790  		len = huawei_wmi_cmd(huawei, FN_LOCK_GET, data, sizeof(data));
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  791  	if (len < 0)
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  792  		return len;
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  793  	if (!len)
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  794  		return -ENODATA;
32e59d119d718cc Ayman Bagabas       2019-09-23  795  
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  796  	if (on) {
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  797  		const u8 *state = memchr_inv(data, 0, len);
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  798  
3a5db6f9b809ba3 Fuwei Xie           2026-12-17 @799  		switch (state ? *state : FN_LOCK_UNDEFINED) {
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  800  		case FN_LOCK_UNDEFINED:
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  801  			*on = -1;
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  802  			break;
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  803  		case FN_LOCK_OFF:
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  804  			*on = 0;
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  805  			break;
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  806  		case FN_LOCK_ON:
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  807  			*on = 1;
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  808  			break;
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  809  		default:
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  810  			/* Preserve the legacy sysfs value for unknown encodings. */
3a5db6f9b809ba3 Fuwei Xie           2026-12-17 @811  			*on = *state - 1;
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  812  			break;
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  813  		}
3a5db6f9b809ba3 Fuwei Xie           2026-12-17  814  	}
32e59d119d718cc Ayman Bagabas       2019-09-23  815  
32e59d119d718cc Ayman Bagabas       2019-09-23  816  	return 0;
32e59d119d718cc Ayman Bagabas       2019-09-23  817  }
32e59d119d718cc Ayman Bagabas       2019-09-23  818  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
