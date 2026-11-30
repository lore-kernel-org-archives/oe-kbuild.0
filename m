Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796017645;
	b=f2pB6lbPDV07LeGj5n4buqoyO9Fedj6JnksGAespEwzdAi4EzYKTMxJ5cu6dsCcZaxOt
	 kyxW1alHLeu062gDqiIrtRtM3jimn8v3uectuh8y4mlXrbEsbqxfi9g8GShafpw5Z50e4
	 H/fMyxXutcsOtbar9ydk0r8zz+ees5Lmh3ZObRHcU9sK2FXl/6YFJ/hloP2JCv/zJZNQw
	 o5maVWqUEZnON18n51iPLy3H7tsOxD7AKAqWK/7b3yG+M0Sj2gJJfLf3/bbK0jFUQZuEc
	 6ZFKsmicxAnp0Z6sfIczIhF6KfonTVJzAOuUJ79xcF6SVRhmPez2AOBhhT1h2HI1QHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796017645;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Date:From:To:Cc:
	 Subject:Message-ID:MIME-Version:Content-Type:Content-Disposition:
	 In-Reply-To;
	bh=lPANJcM20owYPhBYAEH9WhnOILcwUO/wA62klKgKzYs=;
	b=eD5MyrXmiBmEqR8scgeiAOLjAaPS6p43pME/428NLJR5iZDwTae2RkDPITAWODsTuZBN
	 I7eQ0PU6dKc5OFaq59szaRpGMNWhqM5novjh3kq7XM8VjPY3l5rBmHEVOE0EIwIyGPVHp
	 MuzZGy2tq4T86qXOGh02eMt2EyWgBskiISbWrfAr78W9mLWaHM1IuZOseB67QoYzT5grh
	 vYhO0Op+qdfiFDGQj/lHMK4q7apVmYky8bSLJsX77YCLki4wxmCyyyVW/r7jeoMHC0pjH
	 V76uf4SXsSxFk/fg7WU2twOVcopGNGJEofGlg3+40F5c1xC9N93JyRqeD49i2LoXehA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ayi+H1tj;
	arc=none smtp.remote-ip=209.85.221.47
Received: from mail-wr1-f47.google.com (mail-wr1-f47.google.com [209.85.221.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3C80606A325
	for <oe-kbuild@lists.linux.dev>; Mon, 30 Nov 2026 05:47:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3C80606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ayi+H1tj
Received: by mail-wr1-f47.google.com with SMTP id ffacd0b85a97d-4c4b8e58cfeso523556f8f.3
        for <oe-kbuild@lists.linux.dev>; Sun, 29 Nov 2026 21:47:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796017643; x=1796622443; darn=lists.linux.dev;
        h=in-reply-to:content-disposition:content-type:mime-version
         :message-id:subject:cc:to:from:date:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=lPANJcM20owYPhBYAEH9WhnOILcwUO/wA62klKgKzYs=;
        b=ayi+H1tjxlvHpro8KFbXxVZ4Fng7MIJ9zkYIFzEqP9GVIwiWrgjB+qax3qvO4gOmqV
         h+7nURNRNyzWp9fAeJXD59H6ScjRc05VNQfWOGCHitYWz72oPtN0m4phssEQTlLsNzY+
         J75hAVIUyezicWl+5Invz3sbLvUH3ZfZBLLLZ76ZqLzTvkjKGBOFtzXn/rU/C0zcCglB
         yIhfKG6Yhrx7+VXlQuI4BQpSj5Na3xxUyYmGyOy+O/CL56M8gWJVTKx4Vq5L4cqo6Dmp
         Ce28k3tZGa93NVkZehu7DS+AriPkfzhZBFm/f7mB0XSf19xwORUddANwYo9Kx1MCGBEf
         o1AQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796017643; x=1796622443;
        h=in-reply-to:content-disposition:content-type:mime-version
         :message-id:subject:cc:to:from:date:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=lPANJcM20owYPhBYAEH9WhnOILcwUO/wA62klKgKzYs=;
        b=Eq1rHzE2duEvp3WgFnRDrz3Ox4TwlJHe2fk4Gk0x/Qra5HIVZc3N/WgwmGCGU/m4J2
         62q/SbTUjCMctYBVSFTWIj/ZbgfGwTQF8Tr3jmvhCCOB9Nbqx3NO/ER86Gtu7CynxP/r
         0jM/wgXeth9Elqv1hb6ogxLUDALNtW+Qtyir9CfK49Pn2iuAKdpfCSeB8z74xRZDjITZ
         R1wcpHlA7J1ovQZPmdosHipv3PsxX9je/+0qlgzkAg3kjfo+FLsvVUelcb7fW9xHKolr
         lPYS7ReBHkR0a19sW6vrycCY1VF0dtlUCu00esMbcoweO1t72ahz4FZPUz9ZhG7qm7KQ
         7eLw==
X-Gm-Message-State: APuU4Z8gWF7bkmYvnyMhQWhp3PgC7gjtECwxw+9E6lDrJpn/OFkQ/IV+
	NlDShJgFZzxd+o20nvQARVbqRP0Seq+3t32ftRBzQAPfjiZ8JLyOozmIta3/AlCCzphDzYVF
X-Gm-Gg: AZFdTZdsNLRwPkgqfRaOwEpQ1f2uCQazsTn9o9n2s68jNA4oS40LdWwOqvVcTNIj1iW
	ir7JV3nBxhesECxdm1Vcvv8WR7AF7qtj6StKB1cJUd7aUBd++3/4kBO28LtQ3/y562/Z3pfcsRJ
	O+vPfu0yCEP5gP+YogT8PcMo89qA0II4IDXDqVYfmIujL5dj3hb8+vEMnuE7tN4Y+kybIaiqext
	BBb/dychBgdxD1MwGstY15G40yEzBY0O75Kw1Asxhy/dvT2KUUJ+7BNpzo0AA3e1JPJM5Embkf5
	+pYUQF5UmjJmuzSn/tI//pd34LLRwxjXtFmJuQxuEDyqRUFkrRKW/pNFMY5vJt6sSc+YaQ5Zb/d
	xAlXd9bEOP2e8Yr3lGpiJT4nkGlTcqhERPtXtrkCNmh1quDhEVa/nUI4OJiu/YA1iNRpIj6Rdwv
	7EAo6Oc/vYCkgQX9nrmx2+nxFcU4KIE70roEIqh1Cdr+9Qz9DI4pElJw+tAKGpAE2tB45L4BIvH
	Srl54ka7EMT0MvQxkej6mZY9gGMWKa3eTUZ/w81C6/L3qDc3GbIQA7B0P/qI95Vt56noFxIN47s
	tPqflmPO5g3j9bVdBgBuDvDaJIBDErd+BMw0SzmUo/PtXK+b99OtTGaYqVZX9+/VyAMnpKUXsdA
	uXU1RgPscaWaE3arV4bTtH9iS0Cnk3wjscP0OgTNBsExbH8BZCsvlqw3IGw/CCyMFDLs=
X-Received: by 2002:a05:6000:299c:20b0:4a7:9630:7b4c with SMTP id ffacd0b85a97d-4abb9459073mr45637905f8f.47.1796017642876;
        Sun, 29 Nov 2026 21:47:22 -0800 (PST)
Received: from localhost ([2c0f:3d00:6be:8900:ce5e:9212:ea4b:f30])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab69bf680fsm71376677f8f.14.2026.11.29.21.47.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 29 Nov 2026 21:47:21 -0800 (PST)
Date: Mon, 30 Nov 2026 08:47:17 +0300
From: Dan Carpenter <error27@gmail.com>
To: oe-kbuild@lists.linux.dev, Damon Ding <damon.ding@rock-chips.com>,
	Andrzej Hajda <andrzej.hajda@intel.com>,
	Neil Armstrong <neil.armstrong@linaro.org>,
	Robert Foss <rfoss@kernel.org>,
	Maarten Lankhorst <maarten.lankhorst@linux.intel.com>,
	Maxime Ripard <mripard@kernel.org>,
	Thomas Zimmermann <tzimmermann@suse.de>,
	David Airlie <airlied@gmail.com>, Simona Vetter <simona@ffwll.ch>,
	Jingoo Han <jingoohan1@gmail.com>, Inki Dae <inki.dae@samsung.com>,
	Seung-Woo Kim <sw0312.kim@samsung.com>,
	Kyungmin Park <kyungmin.park@samsung.com>,
	Krzysztof Kozlowski <krzk@kernel.org>,
	Peter Griffin <peter.griffin@linaro.org>,
	Alim Akhtar <alim.akhtar@samsung.com>,
	Heiko Stuebner <heiko@sntech.de>, Sandy Huang <hjc@rock-chips.com>,
	Andy Yan <andyshrk@163.com>
Cc: lkp@intel.com, oe-kbuild-all@lists.linux.dev,
	Laurent Pinchart <Laurent.pinchart@ideasonboard.com>,
	Jonas Karlman <jonas@kwiboo.se>,
	Jernej Skrabec <jernej.skrabec@gmail.com>,
	Luca Ceresoli <luca.ceresoli@bootlin.com>,
	Dmitry Baryshkov <lumag@kernel.org>,
	Marek Szyprowski <m.szyprowski@samsung.com>,
	linux-kernel@vger.kernel.org, dri-devel@lists.freedesktop.org,
	linux-arm-kernel@lists.infradead.org,
	linux-samsung-soc@vger.kernel.org,
	linux-rockchip@lists.infradead.org,
	Damon Ding <damon.ding@rock-chips.com>
Subject: Re: [PATCH v7 12/20] drm/bridge: analogix_dp: Use platform-specific
 HPD detection scheme
Message-ID: <20261127191930.YPrJQfCE-lkp@intel.com>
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
In-Reply-To: <20261125112141.1434903-13-damon.ding@rock-chips.com>
Message-ID: <20261130054717.pLjnmpdfOdis7euLDbgqXlcYPTinwA-N1ca3XqpeoAM@z>

Hi Damon,

kernel test robot noticed the following build warnings:

https://git-scm.com/docs/git-format-patch#_base_tree_information]

url:    https://github.com/intel-lab-lkp/linux/commits/Damon-Ding/drm-bridge-Select-VIDEOMODE_HELPERS-for-DRM_OF_DISPLAY_MODE_BRIDGE/20261125-192122
base:   https://gitlab.freedesktop.org/drm/misc/kernel.git drm-misc-next
patch link:    https://lore.kernel.org/r/20261125112141.1434903-13-damon.ding%40rock-chips.com
patch subject: [PATCH v7 12/20] drm/bridge: analogix_dp: Use platform-specific HPD detection scheme
config: riscv-randconfig-2200-20261127 (https://download.01.org/0day-ci/archive/20261127/20261127191930.YPrJQfCE-lkp@intel.com/config)
compiler: riscv32-linux-gcc (GCC) 13.5.0
smatch: v0.5.0-9187-g5189e3fb

If you fix the issue in a separate patch/commit (i.e. not just a new version of
the same patch/commit), kindly add following tags
| Reported-by: kernel test robot <lkp@intel.com>
| Reported-by: Dan Carpenter <error27@gmail.com>
| Closes: https://lore.kernel.org/r/20261127191930.YPrJQfCE-lkp@intel.com/

smatch warnings:
drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c:163 analogix_dp_reset() error: we previously assumed 'dp->plat_data' could be null (see line 136)

vim +163 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c

3424e3a4f844c0a drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Yakir Yang     2016-03-29  129  void analogix_dp_reset(struct analogix_dp_device *dp)
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  130  {
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  131  	u32 reg;
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  132  
3424e3a4f844c0a drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Yakir Yang     2016-03-29  133  	analogix_dp_stop_video(dp);
3424e3a4f844c0a drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Yakir Yang     2016-03-29  134  	analogix_dp_enable_video_mute(dp, 0);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  135  
709445fb6fc57aa drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-06-01 @136  	if (dp->plat_data && analogix_dp_is_rockchip(dp->plat_data->dev_type))
                                                                                                            ^^^^^^^^^^^^^
Can this really be NULL?

4805b7ce5031381 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c zain wang      2018-04-23  137  		reg = RK_VID_CAP_FUNC_EN_N | RK_VID_FIFO_FUNC_EN_N |
4805b7ce5031381 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c zain wang      2018-04-23  138  			SW_FUNC_EN_N;
4805b7ce5031381 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c zain wang      2018-04-23  139  	else
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  140  		reg = MASTER_VID_FUNC_EN_N | SLAVE_VID_FUNC_EN_N |
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  141  			AUD_FIFO_FUNC_EN_N | AUD_FUNC_EN_N |
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  142  			HDCP_FUNC_EN_N | SW_FUNC_EN_N;
4805b7ce5031381 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c zain wang      2018-04-23  143  
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  144  	writel(reg, dp->reg_base + ANALOGIX_DP_FUNC_EN_1);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  145  
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  146  	reg = SSC_FUNC_EN_N | AUX_FUNC_EN_N |
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  147  		SERDES_FIFO_FUNC_EN_N |
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  148  		LS_CLK_DOMAIN_FUNC_EN_N;
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  149  	writel(reg, dp->reg_base + ANALOGIX_DP_FUNC_EN_2);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  150  
a2c81bc12c81189 drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-07-18  151  	usleep_range(20, 30);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  152  
bf63a72ea005d5e drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-08-28  153  	analogix_dp_lane_mapping(dp);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  154  
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  155  	writel(0x0, dp->reg_base + ANALOGIX_DP_SYS_CTL_1);
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  156  	writel(0x40, dp->reg_base + ANALOGIX_DP_SYS_CTL_2);
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  157  	writel(0x0, dp->reg_base + ANALOGIX_DP_SYS_CTL_3);
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  158  	writel(0x0, dp->reg_base + ANALOGIX_DP_SYS_CTL_4);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  159  
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  160  	writel(0x0, dp->reg_base + ANALOGIX_DP_PKT_SEND_CTL);
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  161  	writel(0x0, dp->reg_base + ANALOGIX_DP_HDCP_CTL);
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  162  
b02deccc10792c1 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-11-25 @163  	if (analogix_dp_is_rockchip(dp->plat_data->dev_type)) {
                                                                                                                                    ^^^^^^^^^^^^^^^^^^^^^^^
Because if so we are screwed.

b02deccc10792c1 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-11-25  164  		writel(0x80, dp->reg_base + ANALOGIX_DP_HPD_DEGLITCH_L);
b02deccc10792c1 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-11-25  165  		writel(0xbb, dp->reg_base + ANALOGIX_DP_HPD_DEGLITCH_H);
b02deccc10792c1 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-11-25  166  	} else {
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  167  		writel(0x5e, dp->reg_base + ANALOGIX_DP_HPD_DEGLITCH_L);
092f899420c9e8c drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Heiko Stuebner 2016-02-15  168  		writel(0x1a, dp->reg_base + ANALOGIX_DP_HPD_DEGLITCH_H);
b02deccc10792c1 drivers/gpu/drm/bridge/analogix/analogix_dp_reg.c Damon Ding     2026-11-25  169  	}
e9474be4eb6918c drivers/video/exynos/exynos_dp_reg.c              Jingoo Han     2012-02-03  170  

-- 
0-DAY CI Kernel Test Service
https://github.com/intel/lkp-tests/wiki

