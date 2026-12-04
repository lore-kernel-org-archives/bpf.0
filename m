Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796423693;
	b=taa2N5cqUfBUxtG+k6LTu2E4hi4L1xwOvWUNc9NoX6ewvE6nNgrzBMxyYkKsYAl0Vbpm
	 mh86NcyJO/W/MAuJu+oI0NAdNb95QkxyMPQ0T95I+qyEqFUo64Mwn0spxocg8R6ZnRVMe
	 b3MNdLJQ+2BZQUCCPDghBUNuxnfGl9dwbhdx88EHhCrjXU63VxOc4tDCHUutuADiF+XEC
	 AIYa3oUjYxelHjmZgPV4D8WGJyc7bOTfVSY2kq30SIq0QLpRMKcN7JLiK/Nu1CksXD9Bz
	 Oo89DfwwvUf7d/X79ppji8uVvLu8RQUzhpwCS2OfF49E1tVrNfe0WCNr3QRdLaeMCXQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796423693;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-ORIG-GUID:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Authority-Analysis:X-Proofpoint-GUID:X-Proofpoint-Virus-Version;
	bh=PmC0EtbRjNCIf5nk3O9FMldE/7hxW2bzEN/McQKiHCk=;
	b=k8TIkG6pzf0fFldKTbvslfNclHzWUaHWM5NXdvFaRXOc/L4L6x3x/JP/Qil23aNRMxK0
	 oQC6SPt1B2MJSJiUOO5RAh45ZobY00qJlMFckI32I2VVL3T1YRAs8q/Gcd8kfhp/3oJFC
	 Zmu4T9UPe0vEzNP0DSdF230bFX8d+hviFH2kxA2JUBWqi+IDXaGrzc8sjG00NVq5w/DTL
	 5v3DLJt+ou7TNjuE51+r/pMFTLQ2Prkt/eK9AolkEg2j6tZZA9u3NYDTDxU2HZJQl+wrb
	 +iVLyRCbpnrH5/5nwaCZ/96Xx2oGVmbMNUOM0HK1GNSTcguuAiCKoB9l2jbjKTftCFg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=WAAu9X0h;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.153.30
Received: from mx0b-00082601.pphosted.com (mx0b-00082601.pphosted.com [67.231.153.30])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C532B606A33B
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 22:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C532B606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=WAAu9X0h
Received: from pps.filterd (m0528004.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B4Led821047497
	for <bpf@vger.kernel.org>; Fri, 4 Dec 2026 14:34:52 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=PmC0EtbRjNCIf5nk3O9FMldE/7hxW2bzEN/Mc
	QKiHCk=; b=WAAu9X0h1SLmDDHBTwQgWnn6VLCHvTHR6XgTr4UtHwSRmPOeZYwBD
	cmOiBeIlWyXU5VsJyakVqjoWTzCi/c+/FEUTSl7uLIzmvxM6zReCAzkWUwE/q+15
	07qCZwMbnWNjByK/+6xRfGD8XoaGROo4oHoaDTFK+L18ICIbXxGoWScc71+xdzsW
	ChyK8YZYS1e3WMHYe2DmxbOHe1jHMzmXaHv3Tu8KnXGz2NgmQ/OydFbxOMUA1wi2
	sHyJQd1Woe0iCcPMZag9Mp/GG5qhcI7w8hjs9XUzgqGuqHhf6Rvyny1zpJDnQkau
	k/LPv58bdV2OI615TvUQL679W7Yy/+vPA==
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4jc3tphcyk-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 14:34:51 -0800 (PST)
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71ad06319caso1455159eaf.3
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 14:34:51 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796423690; cv=none;
        d=google.com; s=arc-20260327;
        b=kLCRsfImw8HREN6I6eaLNEfuesswNbp10AEu+xHnrKStfi42RXM2+WVmgGMdAEM6E1
         5RlbMR2xtLHHFf15FpJg4kVCc1FsxcsuBaR9LeFj2KVduFJqBVdIbvGjjzEDJep6fe1s
         b7JxFahEX6O22JxZOcvf2gkWFuQ6lAC72Qcwi5FTJrtXpISOi7Ee2qWvuxfTDYCiry7O
         CVbH0pEnMJOKtliZjh0B/wZohPDPi6298yvgc3+lULUJt3jzrlx9rqcISHP7CgE2d9xO
         lpp1RveOkSRCqdKhnoI+bBR0ZgyKyzomnJAsmqTFs5hM52fc7+ABa/VqtIVUxswM2xPA
         d0fA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=PmC0EtbRjNCIf5nk3O9FMldE/7hxW2bzEN/McQKiHCk=;
        fh=klMU5JAv5VjJmwUX2Vq6iD1JtdtTqINUChvzwC0ZAsE=;
        b=C1ll39VFBPlq/TdpG6J7kgAvkQ5rDBGJZQ1UGl1Qn79uy2XKOauYAjhQcXE1+Vki5h
         QuQyAFTm/rDbprRs6ghBhBpgXMc+yoZDyHsAnqsV3Xt274ApJN2mDH2haLG0ewBZ2nyI
         axGOCqLfC/5CP1FHQSA9A5aeWw11UKSYqv6tsTKiE/wXFQ1kK0Epf+LaihFEQ3pi3AQi
         f/xuFoQyp5zSRuW8tFtyJEm5Dte/0vz+tZUiT0gqICxznjB4ujSuYGLwn3QB5OUBhirT
         SfdxCn/AUFZ4nZGg3RQwMbmWHEtTzzz8PY8Puh2iBtha/XndbhAhvixXWxD2GNtmcd9N
         qByw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796423690; x=1797028490;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=PmC0EtbRjNCIf5nk3O9FMldE/7hxW2bzEN/McQKiHCk=;
        b=ZXtXZPLLiPwEVLDmj0fQinuVkcJgb9pruCh7s8cA+PNpadOZ6pfFhUafgTrKdY9T17
         oy+sgpVHdGtRxdedEAHe+waKl4zKgS6ars4NhoWcgLuX6l47r49YVH7pnABUI1/4i+lO
         gTyOwKY0OhME6IQS/xDF9B86Nx7+TAa8kxpEWLOWi7ESxekylHLPiQePQR40rx7vSJIn
         rFJUY9W/Twm28iPNgxm0jD6BeIw4ZRAnUknDQIkfaurIxPxvbrGkltSU0xA2UyTMovmV
         6cHwri1KU2Yg8p0MhEknXhzZKpzcNgbfsbRKRfff50TPY3BuDToInjVNNPiIfSqCa8u3
         4/kQ==
X-Forwarded-Encrypted: i=1; AL+hErF+b3/PnBnERrborNWO2bvJCLQZrRVgNwYdoUpnwf2Y6ekyrexpX8sweT5hTXI8TLFmKqU=@vger.kernel.org
X-Gm-Message-State: APuU4Z8z/b/USRSEZq+ZoIUXrhKp4Hnpy5iq9Au4vcwpUQ+oiDqnz5g4
	i9qGrwcZirTyQTAY/6WMttpk0HB2Yx7ptIepiPoihf4gJ+FYz/dvI+SdTyUkOfZ2Iu5K0r1qz8M
	ZfJqaGYTOdlyiuuJ9JYbxV3K525E9qVhXw60cepokh+IZSQDYo2ouT2aHuLIlBT8GSsYPPYztQg
	u4Lkw8FDU5W4vgr7gdfMLrn3kfeJ4=
X-Gm-Gg: AZFdTZdhoKwc70t5Br7PFmSrKCID8DpfFPcxl38Qi/VvWB+PUy2jfQwrso/OD0hxGHD
	PpiizVCkMB9Ietl/Kgob8pJJIWYpR32H9uKAqye9tdoJAViot2IDQGZL1A8rjpKsqsN7Wb1dbk7
	M1JEQatYQirhXPewyZn3nrArGPH/YMG537cuhs9cM+De9dMDZra0gDUa93BXvE1kZK208KCxRE
X-Received: by 2002:a05:6820:a286:10b0:71b:1715:7cee with SMTP id 006d021491bc7-71bf208751dmr2472330eaf.35.1796423690382;
        Fri, 04 Dec 2026 14:34:50 -0800 (PST)
X-Received: by 2002:a05:6820:a286:10b0:71b:1715:7cee with SMTP id
 006d021491bc7-71bf208751dmr2472305eaf.35.1796423689907; Fri, 04 Dec 2026
 14:34:49 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261204162723.755897-1-bjorn@kernel.org> <20261204162723.755897-10-bjorn@kernel.org>
In-Reply-To: <20261204162723.755897-10-bjorn@kernel.org>
From: Alexander Duyck <alexanderduyck@meta.com>
Date: Fri, 4 Dec 2026 14:34:39 -0800
X-Gm-Features: Aa3M54o6VJKQJP5HjuxSPdkdWaLAKIfPR9t0c7N3ScWmijNKpVaVVRie363XQNE
Message-ID: <CAOqJK24sBsJTVd2d+dkKnJM6UJcUhWCFLqoPcenxNGDa2No5EA@mail.gmail.com>
Subject: Re: [PATCH net-next v2 09/15] eth: fbnic: Receive into XDP-only
 memory providers
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Jakub Kicinski <kuba@kernel.org>,
        Paolo Abeni <pabeni@redhat.com>, Willem de Bruijn <willemb@google.com>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>,
        Andrii Nakryiko <andrii@kernel.org>,
        Eduard Zingerman <eddyz87@gmail.com>,
        Kumar Kartikeya Dwivedi <memxor@gmail.com>,
        Nikolay Aleksandrov <razor@blackwall.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        Ilias Apalodimas <ilias.apalodimas@linaro.org>,
        Magnus Karlsson <magnus.karlsson@intel.com>,
        Maciej Fijalkowski <maciej.fijalkowski@intel.com>,
        Donald Hunter <donald.hunter@gmail.com>,
        Alexander Duyck <alexanderduyck@fb.com>,
        Saeed Mahameed <saeedm@nvidia.com>, Tariq Toukan <tariqt@nvidia.com>,
        Mark Bloch <mbloch@nvidia.com>, Leon Romanovsky <leon@kernel.org>,
        Shuah Khan <shuah@kernel.org>, Jonathan Corbet <corbet@lwn.net>,
        netdev@vger.kernel.org, bpf@vger.kernel.org,
        Simon Horman <horms@kernel.org>, Stanislav Fomichev <sdf@fomichev.me>,
        Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>,
        Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>,
        Emil Tsalapatis <emil@etsalapatis.com>,
        Ihor Solodrai <ihor.solodrai@linux.dev>, David Wei <dw@davidwei.uk>,
        Tao Cui <cuitao@kylinos.cn>, linux-kernel@vger.kernel.org,
        kernel-team@meta.com,
        "Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>,
        linux-rdma@vger.kernel.org, linux-kselftest@vger.kernel.org,
        Shuah Khan <skhan@linuxfoundation.org>,
        Randy Dunlap <rdunlap@infradead.org>, linux-doc@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-ORIG-GUID: CMPKn_e8JwH47mJuKl1zy1-M45VgeLoe
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjA0MDA4OSBTYWx0ZWRfX//laGjZ/4GVr
 Op+JxMh9xYK/8WzHgumHTGrkKNbPT1+WoiOLcb+bar8J1akfzpIESayAtwJZHChstHO6lKpfutW
 R9sPsYP5gtkqAntZ1OWGkN2ExTeVOdQ=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjA0MDA4OSBTYWx0ZWRfX8/RtUNMAFhSx
 xRvabueySJKhtZ900MzzMTmVc2V/nG2DYBZ+z5LwYyR1ty++CNxrNRBwibes1LFom48+HZ2vGb9
 qF799VIGi2FU7z3XINDsmlM/2ee6rzNpMTgtk1QEBF+tk47byuC4EP7muMruH37MF15AzpUK4l/
 6NYyFIc32iEPPbyRImkN36xwBj/P1AfytuQYv30QbIQZ6XgMYYhDCV7SVye5yrOhBBYNkKui3BD
 46UanvRuOKMKDnbEUfeKuXnWta3eonK0UcXdLJG5dIs6pC9owbQZX05/h8ZZRFMWpI5V4g7h4pq
 GjZ+U0hLWMOs3hky9FbquFr9y0hapyS/3c3un0gTxVWxBsQsEqDJY13wL3aVh3cBxsgtelq3Vhl
 nh2KeKpsgW9/nHBq4CP74PKXVXlCinVRXkKnzG1QdJueeASzna5GMmAIcJ4dffWke0bTOgqQi4+
 cHNpn2YWC7rQ9cU7F6Q==
X-Authority-Analysis: v=2.4 cv=S/hMU4sP c=1 sm=1 tr=0 ts=6b13400b cx=c_pps
 a=lkkFf9KBb43tY3aOjL++dA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=GbPsI2Ihf5RTnMjR_gZv:22
 a=FOH2dFAWAAAA:8 a=HabI2mT8BcBX9wMcOLMA:9 a=QEXdDO2ut3YA:10
 a=k4UEASGLJojhI9HsvVT1:22
X-Proofpoint-GUID: CMPKn_e8JwH47mJuKl1zy1-M45VgeLoe
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-04_05,2026-12-03_04,2025-10-01_01

On Fri,  4 Dec 2026 17:27:14 +0100, Bj=C3=B6rn T=C3=B6pel wrote:
> fbnic still handles RX heads by page address, so an XDP-only provider
> cannot back its RX pool.

[...]

> +static bool fbnic_has_xdp_only_mp(struct net_device *netdev)
> +{
> +     unsigned int i;
> +
> +     for (i =3D 0; i < netdev->real_num_rx_queues; i++)
> +             if (netif_rxq_has_xdp_only_mp(netdev, i))
> +                     return true;
> +     return false;
> +}

Not a blocker: net/core/dev.c already has this loop as the static
dev_has_xdp_only_mp function. Exporting it next to the
netif_rxq_has_xdp_only_mp function would save drivers a copy.

The rest looks good to me. Heads go back by netmem through pkt->head.
The rings are filled and drained only while the NAPI is disabled, and
the FBNIC_INTR_SET write in the open and restart paths runs the NAPI
once after the queue starts, as PP_FLAG_ALLOW_XDP_ONLY_NETMEM asks.
The fbnic_pkt_tx function still finds the head with virt_to_page, which
is safe only because the core turns XDP_TX of XDP-only buffers into
XDP_DROP.

Reviewed-by: Alexander Duyck <alexanderduyck@fb.com>
