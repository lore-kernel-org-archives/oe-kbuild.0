Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=192.198.163.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797592562;
	b=V4FaigRsxTD8DjjeKYA0hgpJzUcTy1pjcY06Gl3sm3z9Yk1cse6ZuCHHtV5zUmcKn3ON
	 SB9oqHJ89/1p+6Fectd90UHdXKjudzTe6pL3LzNGP4fH5qQCXhY6rSsXOqbKJw4j2qm+d
	 v6rA4IOL6QjWlia5KwmZHbhcbziCJPKdsnc7PA20ErDHqUYmBcNJ5yFnCYb6eW5dT1jG/
	 TN5NWdvwRJj2WZfFVLvlv6xSvv63DaLUmsl5uznIZAn2OOSD7w2NM/iWuUbcuVf5TtNIS
	 /MIeo/IDmgert70XmINDgdfPw/r0PbyptqhughWTxBBP547rpMkubLZFOwOW4cX4spw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797592562;
	h=DMARC-Filter:DKIM-Signature:X-CSE-ConnectionGUID:X-CSE-MsgGUID:
	 X-IronPort-AV:X-IronPort-AV:Received:X-CSE-ConnectionGUID:
	 X-CSE-MsgGUID:X-ExtLoop1:X-IronPort-AV:Received:Received:Date:From:To:
	 Cc:Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 Content-Transfer-Encoding;
	bh=kQ3V/0K9Fij5HL0DSGW4wct8gatfVWF7TGI3FHvb98I=;
	b=vpfWLieTDqCQAUVp1au5RBoFvtQ31s4ZUG4SJXNoKg7LPmzTa1SqUS9eEvy3ZkDlSnQh
	 7zxI7TUgfHmMutNi6iWmp3+PGC+ZqyLRP5uX+0NYLGS2wyMRB8OCRuXTkN9K/bu17xUPW
	 h7mW+HcOI7W0myzSrVuVJgqQmLGyaCMAbLeS6CW7tpRDLfxhdgPxPPSO2iPtsdgxf8lu2
	 sMGUsP/oV4iEgTETwzPUFAV953SS4rKtFbVvjGNJAAjYfMwnQiJxexC0uY6nI+WNB/208
	 fGcfGkT65lQfWCN1WDZReTSybwyWsRGoUNo/6gFMHY/4pSntBYOlBIdAU2txxKYT3+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=intel.com;
	spf=pass smtp.mailfrom=intel.com;
	dkim=pass header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iPapGvr2;
	arc=none smtp.remote-ip=192.198.163.8
Received: from mgamail.intel.com (mgamail.intel.com [192.198.163.8])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BA556606A32D
	for <oe-kbuild@lists.linux.dev>; Fri, 18 Dec 2026 11:16:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org BA556606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=intel.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=intel.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=intel.com header.i=@intel.com header.a=rsa-sha256 header.s=Intel header.b=iPapGvr2
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
  d=intel.com; i=@intel.com; q=dns/txt; s=Intel;
  t=1797592561; x=1829128561;
  h=date:from:to:cc:subject:message-id:mime-version:
   content-transfer-encoding;
  bh=kQ3V/0K9Fij5HL0DSGW4wct8gatfVWF7TGI3FHvb98I=;
  b=iPapGvr224X1Un9/aE+muBINDdmUkMFCmSHOA8+/OCSOeJeqvtnbdjlQ
   a5ok4P95AJ6dxVFvQ6kaSkGNdlv4vf2D0630R5EXkXUpJaqHRs3CEYcZ6
   jpXr2E5mQhDaeF3k7MmWwGtmcn8BW63OC+Bq5DbsJd0LWEXjBot5ZJSuV
   TZcj5GreNjpTnJjORFsSSDYPB3nmLIt0Srgft/qzhn1N/Pz3gWaFas7B9
   97Rde0LW1TUfn8ZqA8/iwgYNsMvALyuATKOYFhTN0vTRjoX4gVFB/yiiq
   RAQ8D12tIOdM7Qju8TxX8gxLpB/LflORclpkLZhct/psmbXUi131jOb/C
   g==;
X-CSE-ConnectionGUID: lAYJhuu/THGUGWFTDGnYLw==
X-CSE-MsgGUID: ek1GLDEKRFCdxhZdCWSeAw==
X-IronPort-AV: E=McAfee;i="6800,10657,11999"; a="6626801"
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="6626801"
Received: from orviesa003.jf.intel.com ([10.64.159.143])
  by fmvoesa102.fm.intel.com with ESMTP/TLS/ECDHE-RSA-AES256-GCM-SHA384; 18 Dec 2026 03:16:00 -0800
X-CSE-ConnectionGUID: EFlj4+4BR0OoqhqCHkVR8Q==
X-CSE-MsgGUID: RWkWKtsrTfOrkwKv0MwbBg==
X-ExtLoop1: 1
X-IronPort-AV: E=Sophos;i="6.29,107,1794902400"; 
   d="scan'208";a="17899473"
Received: from igk-lkp-server01.igk.intel.com (HELO 3f013592f993) ([10.211.93.152])
  by orviesa003.jf.intel.com with ESMTP; 18 Dec 2026 03:15:58 -0800
Received: from kbuild by 3f013592f993 with local (Exim 4.98.2)
	(envelope-from <lkp@intel.com>)
	id 1xeVwK-000000004Zx-039U;
	Fri, 18 Dec 2026 11:15:56 +0000
Date: Fri, 18 Dec 2026 12:15:50 +0100
From: kernel test robot <lkp@intel.com>
To: oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, Dan Carpenter <error27@gmail.com>
Subject: Re: [PATCH v3 09/14] virtio: add a device memory buffer region
 allocator
Message-ID: <20261218121428.7P3lZraM-lkp@intel.com>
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
In-Reply-To: <20261217161924.1174113-10-jaspwise@amazon.co.uk>
References: <20261217161924.1174113-10-jaspwise@amazon.co.uk>
TO: Jasper Wise <jaspwise@amazon.co.uk>
TO: "Michael S. Tsirkin" <mst@redhat.com>
TO: Jason Wang <jasowangio@gmail.com>
CC: "Eugenio Pérez" <eperezma@redhat.com>
CC: Xuan Zhuo <xuanzhuo@linux.alibaba.com>
CC: linux-kernel@vger.kernel.org
CC: virtualization@lists.linux.dev
CC: Alexander Graf <graf@amazon.com>
CC: nh-open-source@amazon.com
CC: Stefan Hajnoczi <stefanha@redhat.com>
CC: Paolo Bonzini <pbonzini@redhat.com>

Hi Jasper,

kernel test robot noticed the following build warnings:

[auto build test WARNING on 0c2bc7e77f8a46125d6da37a048612fe7dd4be24]

url:    https://github.com/intel-lab-lkp/linux/commits/Jasper-Wise/virtio_pci-report-the-length-actually-mapped-for-a-capability/20261217-161911
base:   0c2bc7e77f8a46125d6da37a048612fe7dd4be24
patch link:    https://lore.kernel.org/r/20261217161924.1174113-10-jaspwise%40amazon.co.uk
patch subject: [PATCH v3 09/14] virtio: add a device memory buffer region allocator
:::::: branch date: 18 hours ago
:::::: commit date: 18 hours ago
config: sparc64-randconfig-2200-20261218 (https://download.01.org/0day-ci/archive/20261218/20261218121428.7P3lZraM-lkp@intel.com/config)
compiler: sparc64-linux-gcc (GCC) 8.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261218121428.7P3lZraM-lkp@intel.com/

smatch warnings:
drivers/virtio/virtio_dmb.c:643 virtio_dmb_init() warn: impossible condition '(base_off + (slots << 13) - 1 > (((0) + (((((1 << (8 * 8 - 1 - (((-1)) < 1))) - 1) + (1 << (8 * 8 - 1 - (((-1)) < 1))))) << (0) & ((((1 << (8 * 8 - 1 - (((-1)) < 1))) - 1) + (1 << (8 * 8 - 1 - (((-1)) < 1))))) >> ((8 * 8) - 1 - (((8 * 8)) - 1)))))) => (32768-35184372088831 > u64max)'

vim +643 drivers/virtio/virtio_dmb.c

337f7dfdd0fda00 Alexander Graf 2026-12-17  529  
337f7dfdd0fda00 Alexander Graf 2026-12-17  530  /**
337f7dfdd0fda00 Alexander Graf 2026-12-17  531   * virtio_dmb_init - make a device's Device Memory Buffer state current
337f7dfdd0fda00 Alexander Graf 2026-12-17  532   * @vdev: the device, with feature negotiation complete
337f7dfdd0fda00 Alexander Graf 2026-12-17  533   *
337f7dfdd0fda00 Alexander Graf 2026-12-17  534   * Reads the shared memory id the device reports, locates the region, builds an
337f7dfdd0fda00 Alexander Graf 2026-12-17  535   * allocator over it and routes every mapping of the device through it.  When
337f7dfdd0fda00 Alexander Graf 2026-12-17  536   * the feature is not negotiated, releases any state a previous negotiation
337f7dfdd0fda00 Alexander Graf 2026-12-17  537   * left behind.
337f7dfdd0fda00 Alexander Graf 2026-12-17  538   *
337f7dfdd0fda00 Alexander Graf 2026-12-17  539   * Reached again from resume and from reset completion.  A device that reports
337f7dfdd0fda00 Alexander Graf 2026-12-17  540   * the region it reported last time keeps the state it already has, so handles
337f7dfdd0fda00 Alexander Graf 2026-12-17  541   * held by a virtqueue that outlived the transition stay valid.
337f7dfdd0fda00 Alexander Graf 2026-12-17  542   *
337f7dfdd0fda00 Alexander Graf 2026-12-17  543   * A caller that gets an error must set the FAILED device status bit, and must
337f7dfdd0fda00 Alexander Graf 2026-12-17  544   * not touch the device for anything else before it does.  The device has
337f7dfdd0fda00 Alexander Graf 2026-12-17  545   * already confirmed the feature by the time this runs, so it is entitled to
337f7dfdd0fda00 Alexander Graf 2026-12-17  546   * assume the driver will address it through the region; the bit is what tells
337f7dfdd0fda00 Alexander Graf 2026-12-17  547   * it the driver gave up instead.
337f7dfdd0fda00 Alexander Graf 2026-12-17  548   *
337f7dfdd0fda00 Alexander Graf 2026-12-17  549   * Return: 0 on success, or a negative errno.
337f7dfdd0fda00 Alexander Graf 2026-12-17  550   */
337f7dfdd0fda00 Alexander Graf 2026-12-17  551  int virtio_dmb_init(struct virtio_device *vdev)
337f7dfdd0fda00 Alexander Graf 2026-12-17  552  {
337f7dfdd0fda00 Alexander Graf 2026-12-17  553  	struct virtio_shm_region region;
337f7dfdd0fda00 Alexander Graf 2026-12-17  554  	struct virtio_dmb *dmb;
337f7dfdd0fda00 Alexander Graf 2026-12-17  555  	unsigned int nslots, skew;
337f7dfdd0fda00 Alexander Graf 2026-12-17  556  	u64 base_off, slots = 0;
337f7dfdd0fda00 Alexander Graf 2026-12-17  557  	size_t map_len;
337f7dfdd0fda00 Alexander Graf 2026-12-17  558  	u16 shm_id;
337f7dfdd0fda00 Alexander Graf 2026-12-17  559  	int err;
337f7dfdd0fda00 Alexander Graf 2026-12-17  560  
337f7dfdd0fda00 Alexander Graf 2026-12-17  561  	if (!virtio_has_feature(vdev, VIRTIO_F_DMB)) {
337f7dfdd0fda00 Alexander Graf 2026-12-17  562  		/*
337f7dfdd0fda00 Alexander Graf 2026-12-17  563  		 * The feature may have been withdrawn across re-negotiation.
337f7dfdd0fda00 Alexander Graf 2026-12-17  564  		 * virtio_dmb_destroy() refuses under live virtqueues, and
337f7dfdd0fda00 Alexander Graf 2026-12-17  565  		 * returning 0 after a refusal would leave these map operations
337f7dfdd0fda00 Alexander Graf 2026-12-17  566  		 * installed for a device that has not negotiated the feature,
337f7dfdd0fda00 Alexander Graf 2026-12-17  567  		 * so every later mapping would resolve a handle against a
337f7dfdd0fda00 Alexander Graf 2026-12-17  568  		 * region the device no longer agrees it has.
337f7dfdd0fda00 Alexander Graf 2026-12-17  569  		 */
337f7dfdd0fda00 Alexander Graf 2026-12-17  570  		virtio_dmb_destroy(vdev);
337f7dfdd0fda00 Alexander Graf 2026-12-17  571  		if (vdev->map == &virtio_dmb_map_ops)
337f7dfdd0fda00 Alexander Graf 2026-12-17  572  			return -EBUSY;
337f7dfdd0fda00 Alexander Graf 2026-12-17  573  		return 0;
337f7dfdd0fda00 Alexander Graf 2026-12-17  574  	}
337f7dfdd0fda00 Alexander Graf 2026-12-17  575  
337f7dfdd0fda00 Alexander Graf 2026-12-17  576  	/*
337f7dfdd0fda00 Alexander Graf 2026-12-17  577  	 * Without both of these the region cannot be located at all, which is
337f7dfdd0fda00 Alexander Graf 2026-12-17  578  	 * what keeps a transport that does not implement them from offering the
337f7dfdd0fda00 Alexander Graf 2026-12-17  579  	 * feature in the first place.
337f7dfdd0fda00 Alexander Graf 2026-12-17  580  	 */
337f7dfdd0fda00 Alexander Graf 2026-12-17  581  	if (!vdev->config->get_dmb_shm_id || !vdev->config->get_shm_region) {
337f7dfdd0fda00 Alexander Graf 2026-12-17  582  		dev_warn(&vdev->dev,
337f7dfdd0fda00 Alexander Graf 2026-12-17  583  			 "transport cannot locate a device memory buffer\n");
337f7dfdd0fda00 Alexander Graf 2026-12-17  584  		return -EINVAL;
337f7dfdd0fda00 Alexander Graf 2026-12-17  585  	}
337f7dfdd0fda00 Alexander Graf 2026-12-17  586  
337f7dfdd0fda00 Alexander Graf 2026-12-17  587  	err = vdev->config->get_dmb_shm_id(vdev, &shm_id);
337f7dfdd0fda00 Alexander Graf 2026-12-17  588  	if (err)
337f7dfdd0fda00 Alexander Graf 2026-12-17  589  		return err;
337f7dfdd0fda00 Alexander Graf 2026-12-17  590  
337f7dfdd0fda00 Alexander Graf 2026-12-17  591  	/* A region is looked up by a u8 id. */
337f7dfdd0fda00 Alexander Graf 2026-12-17  592  	if (shm_id > U8_MAX) {
337f7dfdd0fda00 Alexander Graf 2026-12-17  593  		dev_warn(&vdev->dev,
337f7dfdd0fda00 Alexander Graf 2026-12-17  594  			 "device memory buffer id %u out of range\n", shm_id);
337f7dfdd0fda00 Alexander Graf 2026-12-17  595  		return -EINVAL;
337f7dfdd0fda00 Alexander Graf 2026-12-17  596  	}
337f7dfdd0fda00 Alexander Graf 2026-12-17  597  
337f7dfdd0fda00 Alexander Graf 2026-12-17  598  	if (!virtio_get_shm_region(vdev, &region, shm_id)) {
337f7dfdd0fda00 Alexander Graf 2026-12-17  599  		dev_warn(&vdev->dev,
337f7dfdd0fda00 Alexander Graf 2026-12-17  600  			 "cannot locate device memory buffer region %u\n",
337f7dfdd0fda00 Alexander Graf 2026-12-17  601  			 shm_id);
337f7dfdd0fda00 Alexander Graf 2026-12-17  602  		return -ENODEV;
337f7dfdd0fda00 Alexander Graf 2026-12-17  603  	}
337f7dfdd0fda00 Alexander Graf 2026-12-17  604  
337f7dfdd0fda00 Alexander Graf 2026-12-17  605  	/*
337f7dfdd0fda00 Alexander Graf 2026-12-17  606  	 * A device reports a region whose base is aligned to at least the
337f7dfdd0fda00 Alexander Graf 2026-12-17  607  	 * largest alignment any virtqueue layout requires of an area.  The
337f7dfdd0fda00 Alexander Graf 2026-12-17  608  	 * driver holds the pool to PAGE_SIZE, which is stronger, and checks
337f7dfdd0fda00 Alexander Graf 2026-12-17  609  	 * below that memremap() preserved the base's page offset.  Start the
337f7dfdd0fda00 Alexander Graf 2026-12-17  610  	 * pool at a PAGE_SIZE-aligned address and record the skew, so that
337f7dfdd0fda00 Alexander Graf 2026-12-17  611  	 * page-granular allocation makes every absolute address aligned.
337f7dfdd0fda00 Alexander Graf 2026-12-17  612  	 *
337f7dfdd0fda00 Alexander Graf 2026-12-17  613  	 * PAGE_SIZE - skew is the distance to the first aligned address
337f7dfdd0fda00 Alexander Graf 2026-12-17  614  	 * strictly after the region start, so the pool never begins at the
337f7dfdd0fda00 Alexander Graf 2026-12-17  615  	 * region's first byte and no handle is ever 0.  Address 0 is reserved,
337f7dfdd0fda00 Alexander Graf 2026-12-17  616  	 * a device that predates the reservation reads a queue address of 0 as
337f7dfdd0fda00 Alexander Graf 2026-12-17  617  	 * a queue never programmed, and gen_pool_alloc() returns 0 for failure,
337f7dfdd0fda00 Alexander Graf 2026-12-17  618  	 * so the value is unusable three times over.
337f7dfdd0fda00 Alexander Graf 2026-12-17  619  	 */
337f7dfdd0fda00 Alexander Graf 2026-12-17  620  	skew = offset_in_page(region.addr);
337f7dfdd0fda00 Alexander Graf 2026-12-17  621  	base_off = PAGE_SIZE - skew;
337f7dfdd0fda00 Alexander Graf 2026-12-17  622  
337f7dfdd0fda00 Alexander Graf 2026-12-17  623  	if (region.len > base_off)
337f7dfdd0fda00 Alexander Graf 2026-12-17  624  		slots = (region.len - base_off) >> PAGE_SHIFT;
337f7dfdd0fda00 Alexander Graf 2026-12-17  625  
337f7dfdd0fda00 Alexander Graf 2026-12-17  626  	/*
337f7dfdd0fda00 Alexander Graf 2026-12-17  627  	 * The least a region could hold: one minimally-sized virtqueue plus one
337f7dfdd0fda00 Alexander Graf 2026-12-17  628  	 * buffer in flight against it.  A packed queue costs three allocations
337f7dfdd0fda00 Alexander Graf 2026-12-17  629  	 * and a split queue up to two when the transport aligns its areas to
337f7dfdd0fda00 Alexander Graf 2026-12-17  630  	 * PAGE_SIZE, so four pages is the floor for either layout.  It is a
337f7dfdd0fda00 Alexander Graf 2026-12-17  631  	 * floor and not a sufficiency check: how much a device needs depends on
337f7dfdd0fda00 Alexander Graf 2026-12-17  632  	 * how many virtqueues its driver creates and how deep they are, neither
337f7dfdd0fda00 Alexander Graf 2026-12-17  633  	 * of which is known before find_vqs().
337f7dfdd0fda00 Alexander Graf 2026-12-17  634  	 *
337f7dfdd0fda00 Alexander Graf 2026-12-17  635  	 * The upper bounds are what a page index, a mapping length and a
337f7dfdd0fda00 Alexander Graf 2026-12-17  636  	 * published handle can each represent.  The length bound is exclusive
337f7dfdd0fda00 Alexander Graf 2026-12-17  637  	 * because the mapping is base_off longer than the pool, and at the last
337f7dfdd0fda00 Alexander Graf 2026-12-17  638  	 * representable page count that sum would wrap on a 32-bit size_t.
337f7dfdd0fda00 Alexander Graf 2026-12-17  639  	 */
337f7dfdd0fda00 Alexander Graf 2026-12-17  640  	if (slots < 4 || slots > UINT_MAX ||
337f7dfdd0fda00 Alexander Graf 2026-12-17  641  	    slots >= (u64)(SIZE_MAX >> PAGE_SHIFT) ||
337f7dfdd0fda00 Alexander Graf 2026-12-17  642  	    base_off + (slots << PAGE_SHIFT) - 1 >
337f7dfdd0fda00 Alexander Graf 2026-12-17 @643  			DMA_BIT_MASK(BITS_PER_TYPE(dma_addr_t))) {
337f7dfdd0fda00 Alexander Graf 2026-12-17  644  		dev_warn(&vdev->dev,
337f7dfdd0fda00 Alexander Graf 2026-12-17  645  			 "device memory buffer region holds %llu usable pages\n",
337f7dfdd0fda00 Alexander Graf 2026-12-17  646  			 slots);
337f7dfdd0fda00 Alexander Graf 2026-12-17  647  		return -EINVAL;
337f7dfdd0fda00 Alexander Graf 2026-12-17  648  	}
337f7dfdd0fda00 Alexander Graf 2026-12-17  649  	nslots = slots;
337f7dfdd0fda00 Alexander Graf 2026-12-17  650  
337f7dfdd0fda00 Alexander Graf 2026-12-17  651  	/* Nothing outside the pool and the bytes ahead of it is used. */
337f7dfdd0fda00 Alexander Graf 2026-12-17  652  	map_len = base_off + ((size_t)nslots << PAGE_SHIFT);
337f7dfdd0fda00 Alexander Graf 2026-12-17  653  
337f7dfdd0fda00 Alexander Graf 2026-12-17  654  	/*
337f7dfdd0fda00 Alexander Graf 2026-12-17  655  	 * The transport reports the region in 64 bits while a resource is
337f7dfdd0fda00 Alexander Graf 2026-12-17  656  	 * addressed in resource_size_t.  Refuse a region that does not fit
337f7dfdd0fda00 Alexander Graf 2026-12-17  657  	 * rather than claim and map a truncated one.
337f7dfdd0fda00 Alexander Graf 2026-12-17  658  	 */
337f7dfdd0fda00 Alexander Graf 2026-12-17  659  	if (region.addr > (u64)(resource_size_t)-1 - map_len) {
337f7dfdd0fda00 Alexander Graf 2026-12-17  660  		dev_warn(&vdev->dev,
337f7dfdd0fda00 Alexander Graf 2026-12-17  661  			 "device memory buffer region at 0x%llx is not addressable\n",
337f7dfdd0fda00 Alexander Graf 2026-12-17  662  			 region.addr);
337f7dfdd0fda00 Alexander Graf 2026-12-17  663  		return -EINVAL;
337f7dfdd0fda00 Alexander Graf 2026-12-17  664  	}
337f7dfdd0fda00 Alexander Graf 2026-12-17  665  
337f7dfdd0fda00 Alexander Graf 2026-12-17  666  	/*
337f7dfdd0fda00 Alexander Graf 2026-12-17  667  	 * Everything that identifies the region is known now and nothing has
337f7dfdd0fda00 Alexander Graf 2026-12-17  668  	 * been touched, so an unchanged region is adopted instead of being torn
337f7dfdd0fda00 Alexander Graf 2026-12-17  669  	 * down and rebuilt identically.  That is what lets a virtqueue which
337f7dfdd0fda00 Alexander Graf 2026-12-17  670  	 * outlived a suspend or a reset keep handles that are still valid.  A
337f7dfdd0fda00 Alexander Graf 2026-12-17  671  	 * region that moved can be neither adopted nor replaced under live
337f7dfdd0fda00 Alexander Graf 2026-12-17  672  	 * virtqueues, so refuse without a warning: a device that moves its
337f7dfdd0fda00 Alexander Graf 2026-12-17  673  	 * region while its driver still has virtqueues is misbehaving, which is
337f7dfdd0fda00 Alexander Graf 2026-12-17  674  	 * not evidence of a kernel bug.
337f7dfdd0fda00 Alexander Graf 2026-12-17  675  	 */
337f7dfdd0fda00 Alexander Graf 2026-12-17  676  	if (vdev->map == &virtio_dmb_map_ops) {
337f7dfdd0fda00 Alexander Graf 2026-12-17  677  		dmb = vdev->vmap.dmb;
337f7dfdd0fda00 Alexander Graf 2026-12-17  678  
337f7dfdd0fda00 Alexander Graf 2026-12-17  679  		if (dmb->shm_id == shm_id && dmb->map_phys == region.addr &&
337f7dfdd0fda00 Alexander Graf 2026-12-17  680  		    dmb->map_len == map_len)
337f7dfdd0fda00 Alexander Graf 2026-12-17  681  			return 0;
337f7dfdd0fda00 Alexander Graf 2026-12-17  682  
337f7dfdd0fda00 Alexander Graf 2026-12-17  683  		if (virtio_dmb_vqs_live(vdev))
337f7dfdd0fda00 Alexander Graf 2026-12-17  684  			return -EBUSY;
337f7dfdd0fda00 Alexander Graf 2026-12-17  685  
337f7dfdd0fda00 Alexander Graf 2026-12-17  686  		virtio_dmb_destroy(vdev);
337f7dfdd0fda00 Alexander Graf 2026-12-17  687  	}
337f7dfdd0fda00 Alexander Graf 2026-12-17  688  
337f7dfdd0fda00 Alexander Graf 2026-12-17  689  	dmb = kzalloc(sizeof(*dmb), GFP_KERNEL);
337f7dfdd0fda00 Alexander Graf 2026-12-17  690  	if (!dmb)
337f7dfdd0fda00 Alexander Graf 2026-12-17  691  		return -ENOMEM;
337f7dfdd0fda00 Alexander Graf 2026-12-17  692  
337f7dfdd0fda00 Alexander Graf 2026-12-17  693  	dmb->vdev = vdev;
337f7dfdd0fda00 Alexander Graf 2026-12-17  694  	dmb->shm_id = shm_id;
337f7dfdd0fda00 Alexander Graf 2026-12-17  695  	dmb->base_off = base_off;
337f7dfdd0fda00 Alexander Graf 2026-12-17  696  	dmb->map_phys = region.addr;
337f7dfdd0fda00 Alexander Graf 2026-12-17  697  	dmb->map_len = map_len;
337f7dfdd0fda00 Alexander Graf 2026-12-17  698  	dmb->nslots = nslots;
337f7dfdd0fda00 Alexander Graf 2026-12-17  699  
337f7dfdd0fda00 Alexander Graf 2026-12-17  700  	/*
337f7dfdd0fda00 Alexander Graf 2026-12-17  701  	 * A shared memory region need not lie in a BAR the transport already
337f7dfdd0fda00 Alexander Graf 2026-12-17  702  	 * claimed, so record a claim on the range here.  The claim is advisory:
337f7dfdd0fda00 Alexander Graf 2026-12-17  703  	 * where the region does lie in such a BAR the transport's own claim
337f7dfdd0fda00 Alexander Graf 2026-12-17  704  	 * covers it already, which is not a conflict, so it must not fail the
337f7dfdd0fda00 Alexander Graf 2026-12-17  705  	 * device.
337f7dfdd0fda00 Alexander Graf 2026-12-17  706  	 */
337f7dfdd0fda00 Alexander Graf 2026-12-17  707  	dmb->map_claimed = request_mem_region(region.addr, map_len,
337f7dfdd0fda00 Alexander Graf 2026-12-17  708  					      "virtio-dmb") != NULL;
337f7dfdd0fda00 Alexander Graf 2026-12-17  709  	if (!dmb->map_claimed)
337f7dfdd0fda00 Alexander Graf 2026-12-17  710  		dev_dbg(&vdev->dev,
337f7dfdd0fda00 Alexander Graf 2026-12-17  711  			"device memory buffer region at 0x%llx already reserved\n",
337f7dfdd0fda00 Alexander Graf 2026-12-17  712  			region.addr);
337f7dfdd0fda00 Alexander Graf 2026-12-17  713  
337f7dfdd0fda00 Alexander Graf 2026-12-17  714  	/*
337f7dfdd0fda00 Alexander Graf 2026-12-17  715  	 * MEMREMAP_WB - All transports require VIRTIO_DMB_MEM_TYPE_COHERENT
337f7dfdd0fda00 Alexander Graf 2026-12-17  716  	 * which indicates that the DMB SHM region is cache coherent.
337f7dfdd0fda00 Alexander Graf 2026-12-17  717  	 * MEMREMAP_DEC - The DMB region is shared memory to a hypervisor so
337f7dfdd0fda00 Alexander Graf 2026-12-17  718  	 * that both sides can see it.
337f7dfdd0fda00 Alexander Graf 2026-12-17  719  	 */
337f7dfdd0fda00 Alexander Graf 2026-12-17  720  	dmb->map_va = memremap(region.addr, map_len,
337f7dfdd0fda00 Alexander Graf 2026-12-17  721  			       MEMREMAP_WB | MEMREMAP_DEC);
337f7dfdd0fda00 Alexander Graf 2026-12-17  722  	if (!dmb->map_va) {
337f7dfdd0fda00 Alexander Graf 2026-12-17  723  		/* memremap() is silent, and every sibling failure names itself. */
337f7dfdd0fda00 Alexander Graf 2026-12-17  724  		dev_warn(&vdev->dev,
337f7dfdd0fda00 Alexander Graf 2026-12-17  725  			 "cannot map device memory buffer region at 0x%llx\n",
337f7dfdd0fda00 Alexander Graf 2026-12-17  726  			 region.addr);
337f7dfdd0fda00 Alexander Graf 2026-12-17  727  		err = -ENOMEM;
337f7dfdd0fda00 Alexander Graf 2026-12-17  728  		goto err_unclaim;
337f7dfdd0fda00 Alexander Graf 2026-12-17  729  	}
337f7dfdd0fda00 Alexander Graf 2026-12-17  730  
337f7dfdd0fda00 Alexander Graf 2026-12-17  731  	/*
337f7dfdd0fda00 Alexander Graf 2026-12-17  732  	 * The skew was derived from the physical base, so the pool is aligned
337f7dfdd0fda00 Alexander Graf 2026-12-17  733  	 * in the mapping only if the mapping kept that page offset.
337f7dfdd0fda00 Alexander Graf 2026-12-17  734  	 */
337f7dfdd0fda00 Alexander Graf 2026-12-17  735  	if (offset_in_page(dmb->map_va) != skew) {
337f7dfdd0fda00 Alexander Graf 2026-12-17  736  		dev_warn(&vdev->dev,
337f7dfdd0fda00 Alexander Graf 2026-12-17  737  			 "device memory buffer mapping is not page aligned\n");
337f7dfdd0fda00 Alexander Graf 2026-12-17  738  		err = -EINVAL;
337f7dfdd0fda00 Alexander Graf 2026-12-17  739  		goto err_unmap;
337f7dfdd0fda00 Alexander Graf 2026-12-17  740  	}
337f7dfdd0fda00 Alexander Graf 2026-12-17  741  	dmb->base_va = dmb->map_va + base_off;
337f7dfdd0fda00 Alexander Graf 2026-12-17  742  
337f7dfdd0fda00 Alexander Graf 2026-12-17  743  	/*
337f7dfdd0fda00 Alexander Graf 2026-12-17  744  	 * One record per pool page, allocated up front so that claiming an
337f7dfdd0fda00 Alexander Graf 2026-12-17  745  	 * allocation never has to allocate one.  kvcalloc() because the array
337f7dfdd0fda00 Alexander Graf 2026-12-17  746  	 * grows with the region and a large one has no need to be physically
337f7dfdd0fda00 Alexander Graf 2026-12-17  747  	 * contiguous.
337f7dfdd0fda00 Alexander Graf 2026-12-17  748  	 */
337f7dfdd0fda00 Alexander Graf 2026-12-17  749  	dmb->allocs = kvcalloc(dmb->nslots, sizeof(*dmb->allocs), GFP_KERNEL);
337f7dfdd0fda00 Alexander Graf 2026-12-17  750  	if (!dmb->allocs) {
337f7dfdd0fda00 Alexander Graf 2026-12-17  751  		err = -ENOMEM;
337f7dfdd0fda00 Alexander Graf 2026-12-17  752  		goto err_unmap;
337f7dfdd0fda00 Alexander Graf 2026-12-17  753  	}
337f7dfdd0fda00 Alexander Graf 2026-12-17  754  
337f7dfdd0fda00 Alexander Graf 2026-12-17  755  	/*
337f7dfdd0fda00 Alexander Graf 2026-12-17  756  	 * PAGE_SHIFT as the minimum allocation order, so that every handle is
337f7dfdd0fda00 Alexander Graf 2026-12-17  757  	 * page-aligned and one page is the granule a record accounts in.  The
337f7dfdd0fda00 Alexander Graf 2026-12-17  758  	 * pool is addressed by kernel address and carries the address within
337f7dfdd0fda00 Alexander Graf 2026-12-17  759  	 * the region as its physical base, so gen_pool_virt_to_phys() yields
337f7dfdd0fda00 Alexander Graf 2026-12-17  760  	 * the address the driver publishes to the device.
337f7dfdd0fda00 Alexander Graf 2026-12-17  761  	 */
337f7dfdd0fda00 Alexander Graf 2026-12-17  762  	dmb->pool = gen_pool_create(PAGE_SHIFT, -1);
337f7dfdd0fda00 Alexander Graf 2026-12-17  763  	if (!dmb->pool) {
337f7dfdd0fda00 Alexander Graf 2026-12-17  764  		err = -ENOMEM;
337f7dfdd0fda00 Alexander Graf 2026-12-17  765  		goto err_free_allocs;
337f7dfdd0fda00 Alexander Graf 2026-12-17  766  	}
337f7dfdd0fda00 Alexander Graf 2026-12-17  767  
337f7dfdd0fda00 Alexander Graf 2026-12-17  768  	err = gen_pool_add_virt(dmb->pool, (unsigned long)dmb->base_va,
337f7dfdd0fda00 Alexander Graf 2026-12-17  769  				base_off, virtio_dmb_pool_size(dmb), -1);
337f7dfdd0fda00 Alexander Graf 2026-12-17  770  	if (err)
337f7dfdd0fda00 Alexander Graf 2026-12-17  771  		goto err_destroy_pool;
337f7dfdd0fda00 Alexander Graf 2026-12-17  772  
337f7dfdd0fda00 Alexander Graf 2026-12-17  773  	dmb->prev_map = vdev->map;
337f7dfdd0fda00 Alexander Graf 2026-12-17  774  	dmb->prev_vmap = vdev->vmap;
337f7dfdd0fda00 Alexander Graf 2026-12-17  775  
337f7dfdd0fda00 Alexander Graf 2026-12-17  776  	vdev->vmap.dmb = dmb;
337f7dfdd0fda00 Alexander Graf 2026-12-17  777  	vdev->map = &virtio_dmb_map_ops;
337f7dfdd0fda00 Alexander Graf 2026-12-17  778  
337f7dfdd0fda00 Alexander Graf 2026-12-17  779  	dev_info(&vdev->dev,
337f7dfdd0fda00 Alexander Graf 2026-12-17  780  		 "device memory buffer %u at 0x%016llx, %u usable pages\n",
337f7dfdd0fda00 Alexander Graf 2026-12-17  781  		 shm_id, region.addr, nslots);
337f7dfdd0fda00 Alexander Graf 2026-12-17  782  
337f7dfdd0fda00 Alexander Graf 2026-12-17  783  	return 0;
337f7dfdd0fda00 Alexander Graf 2026-12-17  784  
337f7dfdd0fda00 Alexander Graf 2026-12-17  785  err_destroy_pool:
337f7dfdd0fda00 Alexander Graf 2026-12-17  786  	gen_pool_destroy(dmb->pool);
337f7dfdd0fda00 Alexander Graf 2026-12-17  787  err_free_allocs:
337f7dfdd0fda00 Alexander Graf 2026-12-17  788  	kvfree(dmb->allocs);
337f7dfdd0fda00 Alexander Graf 2026-12-17  789  err_unmap:
337f7dfdd0fda00 Alexander Graf 2026-12-17  790  	memunmap(dmb->map_va);
337f7dfdd0fda00 Alexander Graf 2026-12-17  791  err_unclaim:
337f7dfdd0fda00 Alexander Graf 2026-12-17  792  	if (dmb->map_claimed)
337f7dfdd0fda00 Alexander Graf 2026-12-17  793  		release_mem_region(region.addr, map_len);
337f7dfdd0fda00 Alexander Graf 2026-12-17  794  	kfree(dmb);
337f7dfdd0fda00 Alexander Graf 2026-12-17  795  
337f7dfdd0fda00 Alexander Graf 2026-12-17  796  	return err;
337f7dfdd0fda00 Alexander Graf 2026-12-17  797  }
337f7dfdd0fda00 Alexander Graf 2026-12-17  798  EXPORT_SYMBOL_GPL(virtio_dmb_init);
337f7dfdd0fda00 Alexander Graf 2026-12-17  799  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki
