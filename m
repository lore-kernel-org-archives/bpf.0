Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796316489;
	b=UL2Vau6THd5t0M0Rvu2cGuFdW85/qpVjysRcaQwDQUrLcx20TiDtuSvcFGJQzf3BKcDT
	 JVCr8IrUGwwJdYr548byr6kBneC7R7xgK9OKYwKbR0yzZ9QJK0X/JCjFHKSzCeyKcJ5KJ
	 lPeYkRYcLWrxMoEk9EOlpQhgm8qcGxu1Y1pCgS+vF2TyEpSsKNopMvvhO85Yq2lt8emGu
	 5pC/eTYqU1BjND7cF+SwdYz4zV1tGDnyCAtNgESUPSNl2pa9iply+WNwjhAmJ4ByCKCCk
	 9DJ7M6ALxvyOgQy8Zfo+QpmrXtVFVrZFdBwc50cN4rX0p4nXfCD4IsGPsc7rTJOeD4A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796316489;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:
	 X-Google-DKIM-Signature:X-Forwarded-Encrypted:X-Gm-Message-State:
	 X-Gm-Gg:X-Received:X-Received:MIME-Version:References:In-Reply-To:
	 From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding:X-Proofpoint-GUID:X-Authority-Analysis:
	 X-Proofpoint-Spam-Info:X-Proofpoint-Spam-Details-Enc:
	 X-Proofpoint-ORIG-GUID:X-Proofpoint-Virus-Version;
	bh=yaljqoKBttI49ViugsF1pN38iFc/Du1ZmZFzVgdPv7c=;
	b=gCZdtNDhZ6PnrmJ0oVkFOVXyOUpXsJifF6ln22G+r8XWWn9+ulb2Z5J5bl+g8gROXApO
	 rV7ao8C1GXoNqVAdteptqLT2lgG2amdMXowlDnzj35+MmKL2oc5bS6xzyPzoDrSfrZe1b
	 wjl30HSZVqo6yUOy65MYIOlDLHQC9dQsPqs2wUGG41ZfP+eyBRPIg/90E9o3IpiomN7EZ
	 09yNDxAjkOtWGonqZv+SguxfRSBiitRIvgB1aVcoVEtbzINkwkFP1MCXBtCVfq5YgVvxw
	 Z1/nEU6LxE4f+y9+nwQImozH06bV3NbJCSb9qOZFasHLyqvP59btfyaCekeEtdVIDBA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=meta.com;
	spf=pass smtp.mailfrom=meta.com;
	dkim=pass header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ZbY46Piu;
	arc=pass header.oldest-pass=0 smtp.remote-ip=67.231.145.42
Received: from mx0a-00082601.pphosted.com (mx0a-00082601.pphosted.com [67.231.145.42])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052B9606A322
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 16:48:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 052B9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=meta.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=meta.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=meta.com header.i=@meta.com header.a=rsa-sha256 header.s=pps82601-s2048-2026-q3 header.b=ZbY46Piu
Received: from pps.filterd (m0528008.ppops.net [127.0.0.1])
	by mx0a-00082601.pphosted.com (8.18.1.11/8.18.1.11) with ESMTP id 6B3Fpmcx696697
	for <bpf@vger.kernel.org>; Thu, 3 Dec 2026 08:48:08 -0800
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=meta.com; h=cc
	:content-transfer-encoding:content-type:date:from:in-reply-to
	:message-id:mime-version:references:subject:to; s=
	pps82601-s2048-2026-q3; bh=yaljqoKBttI49ViugsF1pN38iFc/Du1ZmZFzV
	gdPv7c=; b=ZbY46PiuZH4h/uKiprWKdrCzmCm/x/7RHog6Bmuz1PxcobCJ9v7vy
	DlicCbWt4aUyAiGR0UempRb9wFK6ZSyRRf6jnr6PkaAO70xoWDKOb9a4Shv1bYGL
	Ebipip4OfatbtkrUjGLYposn5IqBzpNyHlcneTvAkv/+kX/7kQE89MCCh3BG5Jfu
	JV8bsiLZLUglRqoBoR0C3C84xO+m7reUNGlrIWW/QYU8TvP1RscuT80qR2JXtL5c
	sMMUt4ZWrPnA6h0pmSARibkdTLU5wU7WlrmUufOaOEKRlGFyA8dTLCjAjl6OvCUa
	FGBb3YxqcU+7wT8kciUcbKj1jqe+c8bCw==
Received: from mail-oo1-f70.google.com (mail-oo1-f70.google.com [209.85.161.70])
	by mx0a-00082601.pphosted.com (PPS) with ESMTPS id 4ja52g6qnq-1
	(version=TLSv1.3 cipher=TLS_AES_128_GCM_SHA256 bits=128 verify=NOT)
	for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 08:48:08 -0800 (PST)
Received: by mail-oo1-f70.google.com with SMTP id 006d021491bc7-71ad455a8c1so7271160eaf.2
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 08:48:08 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796316487; cv=none;
        d=google.com; s=arc-20260327;
        b=NDnVOoIAtsk7kTgkY6XTi2R2WntNwnLjY1W3LP1KqL9W5/fPVgwYMhb4MUlslYIfCu
         VriNACVECeT0mfhT9BbobWjsHm3HyxDlVtRBUGK4v42a9MJ/NOE2UVEQihRJICGeD+/4
         DJq/bPQY9HyhuCiTkIr8m7NmUPoAIhhM1ypQaIuGvC8FvSFJtm3gYIHj6nRww0QoXJYj
         w0oQ1BQFcROA9di+fx5XDkmYcV6QPa0c6KhYpkrPlNm1Kjf0I+1LMTIyvSXErzgLqloV
         D36J6EDDzYMabO7NWJ4Sjy2JfHXVT/5/CUlMlTPHd044JCdsKDcBxdpFL4v2be/3LzM7
         DOuQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version;
        bh=yaljqoKBttI49ViugsF1pN38iFc/Du1ZmZFzVgdPv7c=;
        fh=WG31bZtk5Nr3pnziiyOzo+neFde5KC8Fzt3t7q9LrSE=;
        b=F6QYK6vj5JDQDktlqGbKd8WbPeRBNn5FbN5uRtQKHaB5kdX09a6Bgylr2nztKn3eRz
         HOo305XVDHWWcrIhbpmldE/cOUeMjjWcknw7Q1LXhaNpQ7j2ucOOjbri9JCVP2Zk1EXk
         YgwEVG/tW6Pi4bSe5H8k/HfnpKDJvvhYzjI3x1n5gIqxmdJbRzrSP1ZVQBDNTylyghQU
         HMuC9o4QbqtfvfNJYqTvFucbG3VcVdE7fWi7ZggsOE2v6FDSpKu8RohONyOCkBmJxROv
         VSwzrAKMuyrLbrXXB5SmyEFoIahDX77SoqwiQ2QpKeMTWyMp5EFswf+KDmvLuPu2VF/O
         rVbg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796316487; x=1796921287;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=yaljqoKBttI49ViugsF1pN38iFc/Du1ZmZFzVgdPv7c=;
        b=TROzUicThpBLHCLdiM7izrx9AzNnnz94kxj8xtcEvmYc6h9I83CKqtWfZV3N1F2qC7
         2sYMwpWnCD3DfK+tiLiHDLnFuNDyq2JzHVbmwKx/TTav+Sxl1oWY3AVinnsC6ZZ+3Ggc
         PmTtfEZm0NO9ZwV//m1KHoUUMuNjAzFWFp81Vb7GTD5YuDt+xPJNx0xB86O6u/bVVy+B
         adCxNqWpYJwk8ep0IpB3YIBDS19xoj7rs2YDFjIO7faa3YBBjSe96x+0akwe+uDocFLP
         ncrVCZ7VIEtRuo+GafsOQF/kTg83qXMC29O+GFa57JKfTduHS/7khdrdoKxwI7sd37Xk
         e/bw==
X-Forwarded-Encrypted: i=1; AL+hErEsyyINMiY6KrLVzGrOw7mmfKl1IXlsw5g8cpuNAZjZq57vfyk7Nn80rw3AT6b4rIUiBeY=@vger.kernel.org
X-Gm-Message-State: APuU4Z9t52SCdCMAEb2WuwdMapI8ahrxmILgR0nugzWJpoej9nVr7LTx
	whhLZY9HsVTS2zCjnz2WtSyBi0shoQZq/m6iDwfn/yNufxiZi5teCF5uRiRwZjjZDTOVYcCJuKS
	OMpy96qlTyHALOCMSzsIbZn5wvoc7vA/YOohpe+N32huSrlsizygUOl69h0drmqnP232WYocedl
	gOUDyntFzWuEAcRUeAGz9rKlnj48Q=
X-Gm-Gg: AZFdTZcVyFpXn+x+CGIyWJH7BchOjSGTElrHJZ6MJeksFX+eb3i1IFu4fFCDmfqVTNd
	kU7GRzq3PQgClPBnX6+FMXO0TXsqr7T9QPJda8JeuxvY64PP9IP3jtvjGAwBCkUUC3c2KezR5At
	4+kYNVT7kv9dn/62m7tfn+Tq6fKUF7Hx3hneNNmaAgkT1Bpx/VKMJ5z2K4kmTeT4DaJfd5BdF7
X-Received: by 2002:a05:6820:1387:b0:71b:1d8c:af83 with SMTP id 006d021491bc7-71b39038c51mr36098339eaf.0.1796316487167;
        Thu, 03 Dec 2026 08:48:07 -0800 (PST)
X-Received: by 2002:a05:6820:1387:b0:71b:1d8c:af83 with SMTP id
 006d021491bc7-71b39038c51mr36098314eaf.0.1796316486693; Thu, 03 Dec 2026
 08:48:06 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261127055334.3156389-1-bjorn@kernel.org>
In-Reply-To: <20261127055334.3156389-1-bjorn@kernel.org>
From: Alexander Duyck <alexanderduyck@meta.com>
Date: Thu, 3 Dec 2026 08:47:55 -0800
X-Gm-Features: Aa3M54r00S04LvSv5jFYoes6LQ3PnHC7hCLVGt0TJulQwmwaB2OIt3grQGHC6jA
Message-ID: <CAOqJK25whvfAP-UGjcJwsMkcaVmq_e0sdo=8YLuRU=T7+WWzDg@mail.gmail.com>
Subject: Re: [PATCH net-next] eth: fbnic: Support XDP redirect
To: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>
Cc: Alexander Duyck <alexanderduyck@fb.com>, Jakub Kicinski <kuba@kernel.org>,
        Andrew Lunn <andrew+netdev@lunn.ch>,
        "David S. Miller" <davem@davemloft.net>,
        Eric Dumazet <edumazet@kernel.org>, Paolo Abeni <pabeni@redhat.com>,
        Alexei Starovoitov <ast@kernel.org>,
        Daniel Borkmann <daniel@iogearbox.net>,
        Jesper Dangaard Brouer <hawk@kernel.org>,
        John Fastabend <john.fastabend@gmail.com>, netdev@vger.kernel.org,
        bpf@vger.kernel.org, kernel-team@meta.com,
        Stanislav Fomichev <sdf@fomichev.me>, Simon Horman <horms@kernel.org>,
        Dimitri Daskalakis <dimitri.daskalakis1@gmail.com>,
        Bobby Eshleman <bobbyeshleman@meta.com>,
        Daniel Zahka <daniel.zahka@gmail.com>,
        "Mike Marciniszyn (Meta)" <mike.marciniszyn@gmail.com>,
        Mohsin Bashir <hmohsin@meta.com>, Breno Leitao <leitao@debian.org>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable
X-Proofpoint-GUID: HdutxQyXWqM188Wm2wggdYUroL8UYdl6
X-Authority-Analysis: v=2.4 cv=CIq/zhrD c=1 sm=1 tr=0 ts=6b119d48 cx=c_pps
 a=lkkFf9KBb43tY3aOjL++dA==:117 a=IkcTkHD0fZMA:10 a=pUM-KoujPXoA:10
 a=VkNPw1HP01LnGYTKEx00:22 a=7x6HtfJdh03M6CCDgxCd:22 a=_1IyUuN4QrATX339ibzo:22
 a=VwQbUJbxAAAA:8 a=FOH2dFAWAAAA:8 a=CgKyVmI9Y0IEHBGPSOIA:9 a=QEXdDO2ut3YA:10
 a=k4UEASGLJojhI9HsvVT1:22
X-Proofpoint-Spam-Info: AW1haW4tMjYxMjAzMDA2NiBTYWx0ZWRfX+KKiWyzfgJep
 c8hMgCMNOtWjiSBI9cBSJXavTNoTfc8jEC2X7TPr+cpo3Ev7lWX61OPqOxYoKZPZjUvs+S2n3Ie
 HaTO6Ylzyj8SdDYnVrL9/k+YtF0MM7Y=
X-Proofpoint-Spam-Details-Enc: AW1haW4tMjYxMjAzMDA2NiBTYWx0ZWRfX+Oy8dAB2rmij
 nrCtF+lcizrsHqi+XxbnIOoSY7FcGlq8hl5TftYFrG6ASm/aOuNw0fJXHhrUBKAgI48tvQVeipJ
 1fHovWyzbXYbtEk+J33NVMSZKjCwwyXNYVaK1oDot5B2sqx2K0E4eaqo5hJvrlsIwiq3NSeSkAw
 iEQCOVkgE6VFoNh8JX4CaQZ03Xg+4C4tVi7Pn+Oaz6RwQSbtI1EzdaompdUTA1kp0dsljag1wBf
 bIqD0i05reQOGzOlojcHiTpj6pnSC9skY8sdp7k2MWO+KpqbKDIbfRml8LjZYwWNSbBqDvFSGeh
 Uwq1e+fQwq84vlIBTg+TXdcz4qKDk2R93BN4rTrDKzARvj2cwfhUQFPBgwnmJMZBvyp8T/V5uXj
 M+Fz9BUebfelP+bneYpkDRIufUVOumPmWw843HWbtvtogIcd8wblz8Q43omecuYtQlyOP8ROqEK
 8/OBQ6Y6ACJatDlnJ2Q==
X-Proofpoint-ORIG-GUID: HdutxQyXWqM188Wm2wggdYUroL8UYdl6
X-Proofpoint-Virus-Version: vendor=baseguard
 engine=ICAP:2.0.293,Aquarius:18.0.1176,Hydra:6.1.138,FMLib:17.12.100.49
 definitions=2026-12-03_04,2026-12-03_04,2025-10-01_01

On Thu, Nov 26, 2026 at 9:53=E2=80=AFPM Bj=C3=B6rn T=C3=B6pel <bjorn@kernel=
.org> wrote:

...

> diff --git a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.h b/drivers/net/e=
thernet/meta/fbnic/fbnic_txrx.h
> index 6ee3cce3d942..7bc0c25ac50b 100644
> --- a/drivers/net/ethernet/meta/fbnic/fbnic_txrx.h
> +++ b/drivers/net/ethernet/meta/fbnic/fbnic_txrx.h
> @@ -173,6 +173,7 @@ struct fbnic_napi_vector {
>         u16 v_idx;
>         u8 txt_count;
>         u8 rxt_count;
> +       bool xdp_flush;         /* An XDP redirect awaits xdp_do_flush() =
*/

Please make this a u8 rather than a bool. The other members of this
struct are fixed width, and coding-style.rst asks that structures laid
out for size avoid bool.

The rest looks good to me. The xdp_buff already holds the page_pool
references for the header and each frag, so a successful redirect
hands them to the target, and a failed one is dropped through the
fbnic_put_pkt_buff function as XDP_DROP is. The flush at the end of
the fbnic_clean_rcq function runs on every pass, so nothing stays
queued past the poll.

With the u8 change:
Reviewed-by: Alexander Duyck <alexanderduyck@fb.com>
