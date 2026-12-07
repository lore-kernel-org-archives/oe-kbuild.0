Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=205.220.180.131
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796652210;
	b=nl6nqFqKFnnDGdzuvsQI+FWtETGy14iTxZ1eEMzB2L9TBOy97troWruzhzOsfewExQ4K
	 UVB+Vx0IIbICOnq5OKhm+IAxuK8nfX9zsB/WPkRmkXZZ4lvNze30rc540VnBh1db1dhH9
	 4ckJXHD7YZ3BDJbiVu1qtfgPJ+zTaQXVpAzg7cY+uo7GQqN9Dtu98jorRjjOdzS9LPmOZ
	 S91v+N4J5G7+h0XPS692zpvzf6puFdllw4++PUdfh7pcQXnXHB68L17aaThmbS8W2atUf
	 gzFXW07lZVV+nemaeoOKcqSMGe0OwMXlAp2UgrNTGrAsGk48RLBaXB0yaVm4IglxRtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796652210;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 DKIM-Signature:X-Google-DKIM-Signature:X-Forwarded-Encrypted:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:X-Received:Received:Message-ID:
	 Date:MIME-Version:User-Agent:Subject:To:References:Content-Language:
	 Cc:From:In-Reply-To:Content-Type:Content-Transfer-Encoding:
	 X-Proofpoint-Spam-Details-Enc:X-Proofpoint-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-ORIG-GUID:X-Authority-Analysis:
	 X-Proofpoint-Virus-Version:X-Proofpoint-Spam-Details;
	bh=PilRzbHpWBCaxL9Z19gDv96jrHAqQQ7/ZhKtKxAbPGc=;
	b=cGllNtksBpdsQysvCESoJSLsSTOYpGPiotXjyoGpaLV60E8Amb78tgpZCkzPMXj9nPjx
	 0UdoespbeuxdIxENHDR+/lVsew5g3z5UcxLuJOsoyyA/Eh32iuSOuJvKfPMw0oSHBRc2e
	 C55q8unkMIAcbWb82rEnZuCPHFIM+x6RY21t8CCF8aFcNakjvmOmIYAdJkONKJPW+H91D
	 xU269vE0r52qbnmHOmtsorWGieRSsu1b7DkMSsZLXHWDOb+ee6IIU5nSnCmEmkR3YofFe
	 GusXp+/RjebJHwJHJPnBndZmMwB8QXm6GS66AHkGfJa7MYDfTSlggJeQ84PdMFPJe1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=oss.qualcomm.com;
	spf=pass smtp.mailfrom=oss.qualcomm.com;
	dkim=pass header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=POkP8++f;
	dkim=pass header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IxCII1ir;
	arc=none smtp.remote-ip=205.220.180.131
Received: from mx0b-0031df01.pphosted.com (mx0b-0031df01.pphosted.com [205.220.180.131])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 557F9606A31D
	for <oe-kbuild@lists.linux.dev>; Mon,  7 Dec 2026 14:03:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 557F9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=oss.qualcomm.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=qualcomm.com header.i=@qualcomm.com header.a=rsa-sha256 header.s=qcppdkim1 header.b=POkP8++f;
	dkim=pass (2048-bit key, unprotected) header.d=oss.qualcomm.com header.i=@oss.qualcomm.com header.a=rsa-sha256 header.s=google header.b=IxCII1ir
Received: from pps.filterd (m0279868.ppops.net [127.0.0.1])
	by mx0a-0031df01.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B7AjPWb3090600
	for <oe-kbuild@lists.linux.dev>; Mon, 7 Dec 2026 14:03:29 GMT
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=qualcomm.com; h=
	cc:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=qcppdkim1; bh=
	PilRzbHpWBCaxL9Z19gDv96jrHAqQQ7/ZhKtKxAbPGc=; b=POkP8++f8PL0KUtm
	mvXQYfpDRf8gcn/a+35YrhkkvJS20lUK45hKtyuZ6b0Pkj8OJYeofiwz/tWur/BN
	wqt6zxDChGR0u/SQda0HhyODPN6MMGIoUOMYEAvGYG6FtQMlp1KPD44GfxR4ILgH
	kh6fSNGpfckyPeKBvlLiLMFAAY+XsXSl4Yko849GFLyIhS+qygkiN1X0Yi4Ayop/
	cU+i60qdMbM2aYT0ff1ERsWpMouiVDV+r1HpzVxuXR8QKDZvPJEAyipUI5kd7+Gf
	mAv6S0CS2VHO0iwBQsSm5loe+lWegP8XlVKt+kBxQ4IMJZcb9eoXEgbQbyR2g0h0
	INBA0Q==
Received: from mail-pg1-f199.google.com (mail-pg1-f199.google.com [209.85.215.199])
	by mx0a-0031df01.pphosted.com (PPS) with ESMTPS id 4jduaygs6s-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <oe-kbuild@lists.linux.dev>; Mon, 07 Dec 2026 14:03:29 +0000 (GMT)
Received: by mail-pg1-f199.google.com with SMTP id 41be03b00d2f7-ce14038fce3so899114a12.3
        for <oe-kbuild@lists.linux.dev>; Mon, 07 Dec 2026 06:03:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=oss.qualcomm.com; s=google; t=1796652208; x=1797257008; darn=lists.linux.dev;
        h=content-transfer-encoding:content-type:in-reply-to:from:cc
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PilRzbHpWBCaxL9Z19gDv96jrHAqQQ7/ZhKtKxAbPGc=;
        b=IxCII1ir6PaG8GJiO/0OGG5DQXgJKKQSK6mincVTroumlYqXhO1jevU41sPP/B6pmC
         R9DHKZfcyw0/di1lB7f/QXKBEuiN5LKE2RfP+XLjkJRB99pvfa9b2a6NzUjXxzdpPpWy
         vPUiyr5Bjlv5T5WWUZu3fhY47mQSQ6y9IJUbVusAoSoB/rMb4ez9Z/KHi4ch3BY2AgbS
         2Fj8HiT+IrFdsFW2KoPQSEPJ1g1moQQyE4jAlZMzJ1T+mon48Yob1ETIzTMl4xCOxds8
         PFBA6ndmqG/WItbwGSdldAmn8nBBqELNFtbgsWj097YzPkBzhn4bnEq8B5VhMHwMGpGi
         mDSA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796652208; x=1797257008;
        h=content-transfer-encoding:content-type:in-reply-to:from:cc
         :content-language:references:to:subject:user-agent:mime-version:date
         :message-id:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PilRzbHpWBCaxL9Z19gDv96jrHAqQQ7/ZhKtKxAbPGc=;
        b=MBHV/3ElpujmblJr6xvhC076TLPKBLDcZqEEeVz7GtPYZj/OowYAfy0lbM6xWzTT9D
         zZ2QVGu4jt0D/S13b1y9IIncOLVDx4GgVBoTrVTlFR9V0ys2fGyMzLOLPUBVc/ZZG2H8
         Ah/993SQsZAupjbCXDQxN77mBu6iFp5sUajZkS68xTQL5UZHv4SSmxr3feEJCVDF7RY2
         t9ykKrYTy4fOANi3A4xo0aZTYRrzh18dAlZdE+fEF9Bn1E0MDZCHpgm1aPAfA24B7kfi
         GCtFAjZZhlY0M2sB7tzpa6L8nprcidl1wDb+TD0l06zQ9Cy6ZeM1eUBKDjgbiFhZ0MX0
         C37A==
X-Forwarded-Encrypted: i=1; AL+hErHZJLzHTJRYgh+22542gEgAvB0hBD2tk9+5z2QzpG5oqv/1D5N7BaH1T0WZ4V6KW6K092Edjc2pNlc=@lists.linux.dev
X-Gm-Message-State: APuU4Z+rRkS2LyAQkN2inIspf6E6B/q02qFjxGyUNKURMhm7ygIn5x6J
	Oy2hXMV7mr17FmkC9U7sUWnFqRSIMfNuONtjV8UzeRF+Wud6TnQe0p/KtJqfs0rozzwDddWT7TD
	8OVHfT7XzHkyg4XiUbIIn6QaNmrxflUcRoV9Z/kLIhc9/GhxiIUzgIf4Xss7cRLA=
X-Gm-Gg: AZFdTZcMal8dvre5fLdJMKv/tSy+ntten3eLlnVe7h6eWCXxPm3futZ+5gRrEV7izkh
	aUcqC/I6gSxJjm6SNBI60yP+5mpM6yl4r7vULOPCWd7H03FL9Zl3kJgbZ6W4LuPHCGq5FZv0bFp
	R4FGTWXfDShAtdKRd/uFVFzus9Bl3Hkn6jPvrUeu4TXZgg+ejoUi/qtBzruRDpks91diVNDlc7/
	VJR6qXMHRt32vDwZUhFL3caAFemJv6xWkJdKuyy99WZB7puHjxGH7RiuGGAHSk4RXgJWzNkHqFZ
	tk0/l5TjG20Ohk0W0tZcHTgD0AV7N8OMzpIHIWjg5nNu8UIO+8yu/wWhWNx02EwhNEwCxahqdNV
	5hQh6GKKCOrkDYYeABqZXiay76KZ2WFNrhQGk99Fb8/+CzeBs1VWKKiHc/TsLrIEt3DD5dHL08f
	5X/zYVUA==
X-Received: by 2002:a05:6300:67c2:b0:3e2:99ef:ae97 with SMTP id adf61e73a8af0-4155f009dc9mr10582145637.12.1796652208068;
        Mon, 07 Dec 2026 06:03:28 -0800 (PST)
X-Received: by 2002:a05:6300:67c2:b0:3e2:99ef:ae97 with SMTP id adf61e73a8af0-4155f009dc9mr10582103637.12.1796652207615;
        Mon, 07 Dec 2026 06:03:27 -0800 (PST)
Received: from [192.168.1.15] ([122.177.242.231])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce1609947e3sm161018a12.11.2026.12.07.06.03.24
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Mon, 07 Dec 2026 06:03:27 -0800 (PST)
Message-ID: <1f1f82e0-414c-4724-8e67-6ea7c7f563c4@oss.qualcomm.com>
Date: Mon, 7 Dec 2026 19:33:21 +0530
X-Mailing-List: oe-kbuild@lists.linux.dev
List-Id: <oe-kbuild.lists.linux.dev>
List-Post: <mailto:oe-kbuild@lists.linux.dev>
List-Help: <mailto:oe-kbuild+help@lists.linux.dev>
List-Subscribe: <mailto:oe-kbuild+subscribe@lists.linux.dev>
List-Unsubscribe: <mailto:oe-kbuild+unsubscribe@lists.linux.dev>
List-Owner: <mailto:oe-kbuild+owner@lists.linux.dev>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Subject: Re: [qcom:arm64-for-7.5 160/364]
 arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb:
 /soc@0/clock-controller@15220000: failed to match any schema with compatible:
 ['qcom,glymur-av1ecc']
To: Bjorn Andersson <andersson@kernel.org>
References: <20261207071028.zinwl7s8-lkp@intel.com>
Content-Language: en-US
Cc: kernel test robot <lkp@intel.com>, oe-kbuild@lists.linux.dev,
        Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>,
        Abel Vesa <abel.vesa@oss.qualcomm.com>,
        Taniya Das <taniya.das@oss.qualcomm.com>,
        Imran Shaik <imran.shaik@oss.qualcomm.com>
From: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
In-Reply-To: <20261207071028.zinwl7s8-lkp@intel.com>
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 7bit
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA3MDA0NSBTYWx0ZWRfX2hI8dISozUNC
 GYi0SvVJ10pUQt4bcrEpQ5UU8O91pGnyUE7x7tfxZQDeB6fFmeQV9D3j0fFdS6GTHq/MR2K6zW1
 fcbw6FLTzcOU00sLS5urme7eTYBjC5rri2oiEcpZjl74QktO1MWa9MEB1f50RkwBRm6hSHCvmkm
 yhNsWFztE5IXhqJ8+pdgeEIhdy/UAea147cg6//foM7GnS1gFwJZnQ0KWP7hBDWVECq3ht0mCs2
 xZJO1xApCfQzrfGvb91rYYTyhhuLmzgIqihh1gqFpwtC3+sAur+iSIMfqRtKfi/mgaZmI4sldHO
 GotlzT7BHtu8CjPt0uTiALIppJ92u70bmavGPiCEDJNfrmgstQHmaEES49iDm2pHH6YNsUjp1Ty
 qUqoHj19+q9Og0mKlt1TYsnB/1iNhQPk9IAYLlq7GGbzynvfmY9KypPRg+/gZkcIKJsP84K4Adc
 V0OuyIynUr4ISZ1y0jw==
X-Proofpoint-GUID: qr74D0Y1Cb1nc43IjMC-577PeOq1jKtr
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA3MDA0NSBTYWx0ZWRfXyBN7wOb+iYZr
 QQ1yBlZE77B5zuakPgfUpQG4nDQHIKSV5RqSRzTPOz6n8W8N72xhDUPh68c0ge3aFg9psdvwdX9
 PqYWHVIkKAWfzAwYQZp/6hw6REjQ4l0=
X-Proofpoint-ORIG-GUID: qr74D0Y1Cb1nc43IjMC-577PeOq1jKtr
X-Authority-Analysis: v=2.4 cv=HtbjiETS c=1 sm=1 tr=0 ts=6b16bcb1 cx=c_pps
 a=Oh5Dbbf/trHjhBongsHeRQ==:117 a=x+aM3RJkxlstqYDzwL692Q==:17
 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10 a=s4-Qcg_JpJYA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=u7WPNUs3qKkmUXheDGA7:22 a=ZpdpYltYx_vBUK5n70dp:22
 a=VwQbUJbxAAAA:8 a=i3X5FwGiAAAA:8 a=QyXUC8HyAAAA:8 a=EUspDBNiAAAA:8
 a=CGDjTN6QAsBWQXFA6XgA:9 a=QEXdDO2ut3YA:10 a=_Vgx9l1VpLgwpw_dHYaR:22
 a=mmqRlSCDY2ywfjPLJ4af:22
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-07_03,2026-12-03_04,2025-10-01_01
X-Proofpoint-Spam-Details: rule=outbound_notspam policy=outbound score=0
 impostorscore=0 bulkscore=0 lowpriorityscore=0 adultscore=0 clxscore=1011
 phishscore=0 malwarescore=0 suspectscore=0 priorityscore=1501 spamscore=0
 classifier=typeunknown authscore=0 authtc= authcc= route=outbound adjust=0
 reason=mlx scancount=1 engine=8.22.0-2612040000 definitions=main-2612070045



On 12/7/2026 11:50 AM, kernel test robot wrote:
> :::::: 
> :::::: Manual check reason: "dtcheck: binding changes may go via different trees"
> :::::: 
> 
> BCC: lkp@intel.com
> CC: oe-kbuild-all@lists.linux.dev
> TO: Jagadeesh Kona <jagadeesh.kona@oss.qualcomm.com>
> CC: Bjorn Andersson <andersson@kernel.org>
> CC: Abel Vesa <abel.vesa@oss.qualcomm.com>
> CC: Konrad Dybcio <konrad.dybcio@oss.qualcomm.com>
> 
> tree:   https://git.kernel.org/pub/scm/linux/kernel/git/qcom/linux arm64-for-7.5
> head:   3aacab7e565ecdd591d174b67a33e07d5da23ed5
> commit: 317a30a3e423c411c3a5d80584e056704d6eb649 [160/364] arm64: dts: qcom: glymur: Add support for AV1E clock controller
> :::::: branch date: 26 hours ago
> :::::: commit date: 4 weeks ago
> config: arm64-allnoconfig (https://download.01.org/0day-ci/archive/20261207/20261207071028.zinwl7s8-lkp@intel.com/config)
> compiler: aarch64-linux-gcc (GCC) 16.2.0
> dtschema: 2026.10.dev9+g7453fd0b0
> reproduce (this is a W=1 build): (https://download.01.org/0day-ci/archive/20261207/20261207071028.zinwl7s8-lkp@intel.com/reproduce)
> 
> If you fix the issue in a separate patch/commit (i.e. not just a new version of
> the same patch/commit), kindly add following tags
> | Reported-by: kernel test robot <lkp@intel.com>
> | Closes: https://lore.kernel.org/r/20261207071028.zinwl7s8-lkp@intel.com/
> 
> dtcheck warnings: (new ones prefixed by >>)
>>> arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a14-ux3407na.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
> --
>>> arch/arm64/boot/dts/qcom/glymur-asus-zenbook-a16-ux3607oa.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
> --
>>> arch/arm64/boot/dts/qcom/glymur-crd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
> --
>>> arch/arm64/boot/dts/qcom/glymur-hp-elitebook-x-g2q.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
> --
>>> arch/arm64/boot/dts/qcom/glymur-lenovo-yoga-slim7x.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
> --
>>> arch/arm64/boot/dts/qcom/glymur-qcb.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
> --
>>> arch/arm64/boot/dts/qcom/kalambo-crd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
> --
>>> arch/arm64/boot/dts/qcom/mahua-crd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
> --
>>> arch/arm64/boot/dts/qcom/mahua-lenovo-thinkpad-t14s-gen7-lcd.dtb: /soc@0/clock-controller@15220000: failed to match any schema with compatible: ['qcom,glymur-av1ecc']
> 

Hi Bjorn,

Kernel test robot reported below dtcheck warnings[1] for Glymur av1ecc dt node.

But I see the corresponding bindings changes are also already picked in linux-next[2].

Could you please take a look and suggest if anything needs to be addressed from my end.

[1]:
https://lore.kernel.org/all/20261207071028.zinwl7s8-lkp@intel.com/
https://lore.kernel.org/all/20261205202613.u91RjlMd-lkp@intel.com/
https://lore.kernel.org/all/20261205020936.7hnWXJUc-lkp@intel.com/

[2]:
https://lore.kernel.org/all/179416929559.628393.15113236846453035838.b4-ty@b4/

Thanks,
Jagadeesh 
 
