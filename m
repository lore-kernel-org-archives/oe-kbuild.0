Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797357243;
	b=gfpx1n64hTUMhcZwfKFBwt9qLFhl9RIJXVXjna/AevhKRyC63JpM3EROcDkjnzfWfQ4Z
	 7pXeOHHf+zgpHFr0M3XF5WEzqgOZwPmbLVW53uprcCZk7SElcy2qoKCDO/oBt7Zo/fhv6
	 sjnFoqKMXLBC8C+a1wcAyebqA8hHJvQparl4OaZ1nLGZJE1aVfyE8wLQTVLdqOIUPCyu2
	 MP8C91H4YffPPxlIF1rBDX6smNwJJUVbL5oUmYmbjYYPHl87Tu/4727NDBHkNxkyQOLPV
	 0mBGlLAZyyZNUbEeII5wCo5+H/uJPBIUzQ9ysaz+Nwmv8+mfY1v2aWdW/tZzj0+1xjw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797357243;
	h=Received:DKIM-Signature:Message-ID:Subject:From:To:Cc:Date:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 User-Agent:MIME-Version;
	bh=B+rNLa6umRsxOBWVYH+L71QoMT1Z+Z0rLV0816vQbL8=;
	b=hlp7vq3Gw0m/soy3V7FGDOnjm1MNVhuenwyrFd/8oKElIQ4AjKAFl7Co19e7P2vcIPfQ
	 s/0xEOgBeObcM0XTjRtVDOsyOhNqADL23XjokjfU8A0gfzntXDra+tWgUTSu37KdInr12
	 L7h9o2NS0QgKxzW1JF73mNJkrOU65c5xWO5C4ncqFWoBdv4qXV4a40yijNql7SLgvzMaA
	 NDevWkxo29CI/hncLyPqrTtcEdL0P/VKuKxxk8Idmqlk2lPC9t8b3dSKgWT4UBKGpGtCW
	 stzOun1YzDIhUMwEvdRHGLdHh1Ngs5ITe3+aVzQH2xK/O6lZkah7Rr+AXPIYrcuUqdg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QZDdGVr+;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DA0B4606A31D;
	Tue, 15 Dec 2026 17:54:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=QZDdGVr+
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4E4691F00936;
	Tue, 15 Dec 2026 17:54:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797357243;
	bh=B+rNLa6umRsxOBWVYH+L71QoMT1Z+Z0rLV0816vQbL8=;
	h=Subject:From:To:Cc:Date:In-Reply-To:References;
	b=QZDdGVr+YUUbbkqkWHE9GFEY4F6KEilrSgcrw3z2+brSq8UzFzVd7SkeJw8De3Qvg
	 L3fV1i7IbwURpzNRtIJ63N65Vo6HQVNpf8pdB2TpDN9XvuR3tOrfgptDk96yUNy12x
	 ienO5b1ClGp130Q38iXuaPAJoigcTg1/UPi/m8nSVMlPc5YCcn0HVVhK5pkGoeHkSE
	 3AbYzZNHf+jSPAZqoi29WlFrNr+SeHfPMTJGaSbiUXMJ0gX2JZIKa8NpvqkSrqlYo6
	 b14pU8Sk0H9aSLuzjYunQvMvgBb+HJ0jZgmVjEtYmcKdPV0w1X4mHJYcYD4nam91si
	 oFqlahTsXAcHA==
Message-ID: <48f49d95d0a0c9cd3398a95581cf504f7deab0e4.camel@kernel.org>
Subject: Re: [ppwaskie-cxl:cxl-type2-hotplug 7/9]
 drivers/cxl/core/region.c:4594 cxl_provider_detach_region() error: 'host'
 dereferencing possible ERR_PTR()
From: PJ Waskiewicz <ppwaskie@kernel.org>
To: Dan Carpenter <error27@gmail.com>, oe-kbuild@lists.linux.dev
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev
Date: Tue, 15 Dec 2026 09:54:02 -0800
In-Reply-To: <20261215072853.MiOIOlL9-lkp@intel.com>
References: <20261215072853.MiOIOlL9-lkp@intel.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
User-Agent: Evolution 3.62.1 (3.62.1-1.fc45) 
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0

Hi Dan,

On Tue, 2026-12-15 at 10:01 +0300, Dan Carpenter wrote:
> tree:=C2=A0=C2=A0
> https://git.kernel.org/pub/scm/linux/kernel/git/ppwaskie/cxl.git=C2=A0cxl=
-
> type2-hotplug
> head:=C2=A0=C2=A0 312757190ed3aaa3e75537311e06113da9deaa26
> commit: ef5bb6f762bac8be183d8cc65e1f469d04db1da3 [7/9] cxl/region:
> Release provider mappings after decommit
> config: arm64-randconfig-2200-20261215
> (https://download.01.org/0day-ci/archive/20261215/20261215072853.MiOI
> OlL9-lkp@intel.com/config)
> compiler: clang version 21.1.6
> (https://github.com/llvm/llvm-project=C2=A0a832a5222e489298337fbb5876f8dc=
a
> f072c5cca)
> smatch: v0.5.0-9187-g5189e3fb
>=20
> If you fix the issue in a separate patch/commit (i.e. not just a new
> version of
> the same patch/commit), kindly add following tags
> > Reported-by: kernel test robot <lkp@intel.com>
> > Reported-by: Dan Carpenter <error27@gmail.com>
> > Closes:
> > https://lore.kernel.org/r/20261215072853.MiOIOlL9-lkp@intel.com/
>=20

Thanks for the report. I folded the fix into patch 7/9 of cxl-type2-
hotplug-v2, commit ffe7b6d4f2f9932eb81877a25ef0ebb7d31b302f. The detach
path now reuses the validated host decoder instead of looking it up
again.

I reproduced the warning with Smatch using the reported arm64 config.
The warning is gone with the fix, and there are no new diagnostics in
region.c.

Cheers,
-PJ

> New smatch warnings:
> drivers/cxl/core/region.c:4594 cxl_provider_detach_region() error:
> 'host' dereferencing possible ERR_PTR()
>=20
> vim +/host +4594 drivers/cxl/core/region.c
>=20
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07=C2=A0 4577=C2=A0 static int
> cxl_provider_detach_region(struct cxl_region *cxlr,
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07=C2=A0
> 4578=C2=A0=C2=A0=09=09=09=09=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0 struct cxl_end=
point_decoder *cxled)
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07=C2=A0 4579=C2=A0 {
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07=C2=A0 4580=C2=A0=C2=A0=09struct c=
xl_decoder
> *host;
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07=C2=A0 4581=C2=A0=C2=A0=09struct c=
xl_region
> *detach;
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07=C2=A0 4582=C2=A0=C2=A0=09int rc;
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07=C2=A0 4583=C2=A0=20
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07=C2=A0
> 4584=C2=A0=C2=A0=09lockdep_assert_held_write(&cxl_rwsem.region);
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07=C2=A0
> 4585=C2=A0=C2=A0=09lockdep_assert_held_write(&cxl_rwsem.dpa);
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07=C2=A0 4586=C2=A0=C2=A0=09rc =3D
> cxl_provider_validate_path(cxlr, cxled);
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07=C2=A0 4587=C2=A0=C2=A0=09if (rc)
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07=C2=A0 4588=C2=A0=C2=A0=09=09retur=
n rc;
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07=C2=A0
> 4589=C2=A0=C2=A0=09set_bit(CXL_REGION_F_NEEDS_RESET, &cxlr->flags);
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07=C2=A0 4590=C2=A0=C2=A0=09rc =3D
> cxl_region_invalidate_memregion(cxlr);
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07=C2=A0 4591=C2=A0=C2=A0=09if (rc)
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07=C2=A0 4592=C2=A0=C2=A0=09=09retur=
n rc;
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07=C2=A0 4593=C2=A0=C2=A0=09host =3D
> cxl_provider_host_decoder(cxlr, cxled);
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07 @4594=C2=A0=C2=A0=09rc =3D host-
> >reset_prepare(host);
> =C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=
=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=A0=C2=
=A0=C2=A0=C2=A0
> ^^^^^^^^^^^^^^^^^^^
> Apparently cxl_provider_host_decoder() can return error pointers?
>=20
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07=C2=A0 4595=C2=A0=C2=A0=09if (rc)
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07=C2=A0 4596=C2=A0=C2=A0=09=09retur=
n rc;
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07=C2=A0 4597=C2=A0=C2=A0=09rc =3D c=
xled-
> >cxld.reset_prepare(&cxled->cxld);
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07=C2=A0 4598=C2=A0=C2=A0=09if (rc)
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07=C2=A0 4599=C2=A0=C2=A0=09=09retur=
n rc;
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07=C2=A0 4600=C2=A0=20
> ef5bb6f762bac8 PJ Waskiewicz 2026-12-07=C2=A0
> 4601=C2=A0=C2=A0=09clear_bit(CXL_REGION_F_AUTO, &cxlr->flags);
