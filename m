Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=198.175.65.15
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797586939;
	b=SMjJlLG+lWps8+b80w4VW7MRU2YnxBkUJiFFb3D/VTJHkUSBvtVs+JjWhNLYt/Pe1yPs
	 bptvuIfA+B0qmw1G4k0IQ1FsBds0WSRFr2Lod863R1V2WrjXA1HXpChniFxEFA3+5I8AW
	 IvxPJbBCRhZDybdm9+ndMIneEgjpvp6Ryr2VZ6vlt2ZyKKC+f0Kifd9/3uBXRXkHl25hb
	 QPOBfhUk3jSzVsnPPkMgZ0CWQB+qb0kr4Lqj9RzKJZoVfeRALww5IigSNXncyNL3UVSkL
	 a6RHLTKmA/2XvdIaSdZldC6thr9AlUe7KPcJBIr8Jka2bnKCCpJCbLRemYfoAYobCDQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797586939;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition;
	bh=I0gls6vM2oZQ4mVmz1SCjUSww/Vby7yAV8uYSi8FjNE=;
	b=jSHoSye1fVT2O9s+DvDIdHzs3VZppv82AbfJiSIHDxZ/KKX0aglh8ZFK/rkZC+vFTcWB
	 LwITRYLM12JUv515Q/FEQUnz8U3Y1laLOnJTFwXeEZcMlElylMJGnniCvsTmphWJagIsP
	 a/EM2l6Q1avJEHhivkWC95eWPNRILE7PCfoZUgaay5P1ZejKB4PqqrzKvnC1vq7nesQBk
	 XNlHg6AYO0xZWIucW2O665POP31DK1L6PEKsfoMahyWtaeV406VGAe6seLHYQ+/XuX7XP
	 cahBn0Bs05joc55vU2Uc1xrGa3EG0YMhNmlddJe+y2bbUOEcT0btASGMYgKgpO8AMZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WV86QKp9;
	arc=none smtp.remote-ip=198.175.65.15
Received: from mgamail.intel.com (mgamail.intel.com [198.175.65.15])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B92BE606A32D
	for <oe-kbuild@lists.linux.dev>; Fri, 18 Dec 2026 09:42:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B92BE606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=WV86QKp9
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797586938; x=1829122938;
  h=date:from:to:cc:subject:message-id:mime-version;
  bh=I0gls6vM2oZQ4mVmz1SCjUSww/Vby7yAV8uYSi8FjNE=;
  b=WV86QKp9fbO4mmyYmCOG1Fz7o+J52LJfIhoNgGwvSSBqCrj9l7lf158a
   KjMRRQYX7dAd78j2MVli5K1Xz+RAnOjeawq8YZPKrEiPEcYirfzPLzKU6
   5j0yXUYO5AcRwtKZy9M+Vr/Hbg38lew71YbxKnTxwnhF6cNkk5frP/YJz
   nVlPCc3Y2NY2fVJ8oPvfa69MVCEM/FjYpbTBwvMSoJvArHtBoN3W2YYw3
   RmbFXunXLz6snH3T4w9XRj1JDi28ItUWtxk+eP4rbrvqZCpJgC3J/mLZZ
   k9xqQzGYX8wL0yN161aADSCNVhnaVv9ludgug1Gf2KgPUUh2B+L+3YJ0P
   w==;
X-CSE-ConnectionGUID: HbYubDI6TniHOcsOLB13FQ==
X-CSE-MsgGUID: CuHtBOOWTV2n7gLwnkZBlQ==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6750161"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6750161"
Received: from orviesa010.jf.intel.com ([10.64.159.150])
  by orvoesa107.jf.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 01:41:57 -0800
X-CSE-ConnectionGUID: CxBHOStyTmy7qNbLkvI/qA==
X-CSE-MsgGUID: p3Sr1c2LQsy96FAOt2SqIA==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="9479796"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa010.jf.intel.com with ESMTP; 18 Dec 2026 01:41:55 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeUTJ-000000004XZ-1npL;
	Fri, 18 Dec 2026 09:41:53 +0000
Date: Fri, 18 Dec 2026 10:41:44 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH bpf-next] bpf: Don't speculate past fd type checks
Message-ID: <20261218103647.61SaSvJS-lkp@intel.com>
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
In-Reply-To: <20261217011654.2863127-1-alexei.starovoitov@gmail.com>
References: <20261217011654.2863127-1-alexei.starovoitov@gmail.com>
TO: Alexei Starovoitov <alexei.starovoitov@gmail.com>
TO: bpf@vger.kernel.org
CC: torvalds@linux-foundation.org
CC: daniel@iogearbox.net
CC: andrii@kernel.org
CC: eddyz87@gmail.com
CC: memxor@gmail.com

Hi Alexei,

kernel test robot noticed the following build warnings:

[auto build test WARNING on c37bbddc046e38709f759f9f2fab4bf7c5c99be2]

url:    https://github.com/intel-lab-lkp/linux/commits/Alexei-Starovoitov/bpf-Don-t-speculate-past-fd-type-checks/20261217-011654
base:   c37bbddc046e38709f759f9f2fab4bf7c5c99be2
patch link:    https://lore.kernel.org/r/20261217011654.2863127-1-alexei.starovoitov%40gmail.com
patch subject: [PATCH bpf-next] bpf: Don't speculate past fd type checks
:::::: branch date: 18 hours ago
:::::: commit date: 18 hours ago
config: arm-randconfig-2200-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218103647.61SaSvJS-lkp@intel.com/config)
compiler: arm-linux-gnueabi-gcc (GCC) 10.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261218103647.61SaSvJS-lkp@intel.com/

smatch warnings:
kernel/bpf/bpf_iter.c:705 bpf_iter_get_info() warn: sizeof(NUMBER)?

vim +705 kernel/bpf/bpf_iter.c

e5158d987b72c3 Yonghong Song      2020-05-09  697  
e5158d987b72c3 Yonghong Song      2020-05-09  698  struct bpf_prog *bpf_iter_get_info(struct bpf_iter_meta *meta, bool in_stop)
e5158d987b72c3 Yonghong Song      2020-05-09  699  {
e5158d987b72c3 Yonghong Song      2020-05-09  700  	struct bpf_iter_priv_data *iter_priv;
e5158d987b72c3 Yonghong Song      2020-05-09  701  	struct seq_file *seq;
e5158d987b72c3 Yonghong Song      2020-05-09  702  	void *seq_priv;
e5158d987b72c3 Yonghong Song      2020-05-09  703  
e5158d987b72c3 Yonghong Song      2020-05-09  704  	seq = meta->seq;
1befd26a6deaad Alexei Starovoitov 2026-12-17 @705  	seq_priv = ternary_nospec_eq(seq->file->f_op, &bpf_iter_fops, seq->private, NULL);
1befd26a6deaad Alexei Starovoitov 2026-12-17  706  	if (!seq_priv)
e5158d987b72c3 Yonghong Song      2020-05-09  707  		return NULL;
e5158d987b72c3 Yonghong Song      2020-05-09  708  
e5158d987b72c3 Yonghong Song      2020-05-09  709  	iter_priv = container_of(seq_priv, struct bpf_iter_priv_data,
e5158d987b72c3 Yonghong Song      2020-05-09  710  				 target_private);
e5158d987b72c3 Yonghong Song      2020-05-09  711  
e5158d987b72c3 Yonghong Song      2020-05-09  712  	if (in_stop && iter_priv->done_stop)
e5158d987b72c3 Yonghong Song      2020-05-09  713  		return NULL;
e5158d987b72c3 Yonghong Song      2020-05-09  714  
e5158d987b72c3 Yonghong Song      2020-05-09  715  	meta->session_id = iter_priv->session_id;
e5158d987b72c3 Yonghong Song      2020-05-09  716  	meta->seq_num = iter_priv->seq_num;
e5158d987b72c3 Yonghong Song      2020-05-09  717  
e5158d987b72c3 Yonghong Song      2020-05-09  718  	return iter_priv->prog;
e5158d987b72c3 Yonghong Song      2020-05-09  719  }
e5158d987b72c3 Yonghong Song      2020-05-09  720  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
