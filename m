Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796438194;
	b=GSCZ2PPzZdnBsxGA7nuf8tFK0ET6wRBGAwWwp7YxhqA4BGHP0KybymndMiFLpnt+7rvi
	 jgRniIWeDbu2JOToF4wbtENOIovrU+8Ru/mxoRPEPf9hT5lN4Ii+ggF3OxD1t2m+nmZEF
	 5ooja1gTR8CKhPURWSkWBzj+wJIpnD21tmh8IusShjWPZ4jM2ygT0KZoxVc9vwcJA4niX
	 S8ZFV0OZzBffftV9bkBS19EbEd8SWRxRLguOFzCqbutP5Rf9Ask9mUVDFLspZIzq4X4bS
	 AGS3W0M6nGkfooOoaeWDGzV/jBQVRe/pNlbPYLKaWYgye9quKT26yH2DJIeUtkR9MuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796438194;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=ctkpT32JinMDytizxIwGQ6fVOJc1WI8oohL+lvcaesI=;
	b=qqsZNK+cW2Yc7Dr5gAzh9zpFAQeYGm5Dp+G0FX/tw5YeHRmGA9EiZDmWhq3qGqILPhsB
	 dqKLaYMTdT6QJmzDZAZf1/N4asiHGh5z1CG0npbHhAZMLO7aa5gAA79Udqru4jwqbP4To
	 1BB8ckWGBHjG+BE+PZTZ47k2xitvd+KDGXFpOiCLxtyKUEmCmNKg5c3qzNpcMeK5yZVEK
	 idWrmi5OA6GvWu2H+Zsqj+XSscVT6+//Mr9sr7hSm6G52mEtgOzWHBWGRzzW1Fm5xjVAs
	 dUOebj3DrIG4vlqGocZ1qBl4FBFiV40A/GxYyYxf4wPA4YSjn5OGutRFP58cujx6yIQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B3swnB9K;
	arc=none smtp.remote-ip=209.85.214.182
Received: from mail-pl1-f182.google.com (mail-pl1-f182.google.com [209.85.214.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2B81606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 02:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2B81606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=B3swnB9K
Received: by mail-pl1-f182.google.com with SMTP id d9443c01a7336-2f04e3bf46dso14624375ad.2
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 18:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796438193; x=1797042993; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ctkpT32JinMDytizxIwGQ6fVOJc1WI8oohL+lvcaesI=;
        b=B3swnB9Ku8MnsUUxsY+gCRnO3+JTfBPwLnQD1NpQpCYZCB6Pl7drCJmmHyJGQVe06o
         E3vU39rxUOHWt32Jp0YQbOUyvprIAP347GG1YNuaOxGeFJK/Qpi5iPCEkUuvZoCDWqmz
         dKS8xKho/DjpfzX4D2VWHr8V0FmaYfefXZd2HDTCmKzHeS5sginf9hO8h4MMPag4Hint
         qx4I1P9h147pS13zSxVmGy4kOEtOzSOkFH7Kt/5ST9ooOHIyzey/BL0UphRvDQH4bkOb
         lEfBhpxyYnOcR2OSlVxUmrHZERpVfvemeReLW+RqWYc5TEPOROT1vBWJ991EZXLE9AGR
         jp8Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796438193; x=1797042993;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ctkpT32JinMDytizxIwGQ6fVOJc1WI8oohL+lvcaesI=;
        b=QzXW5QCbIw/EyDWL4xgCV2GwyP8UGuxmPzAc07/VUfwxOKUaePnThceiIm3hUuhTYl
         6JyIaKe6/e2dLG/BEWIXSKpdQnsMJ/cr48T5ClAxt2hJ7T4PCmZT4bsomYVH+/YER/yV
         Zbki3jHcqzFR7CBbzRPR1FH3LjNSlY5wvOUJPq2BrT2jD+6sZICewciSw0+kLubiiV9R
         ZwP7cvLy3cApZY5PGBwcwX4g2TLy7nIJBYoKsUmChuwTES3e4sFe2vykN91+axIN4hi2
         SvGTE7EP7+1mSEMTsPDljjAyDUsb+bkQGZ3iWeRDqLGPQB5lRSvlmOeY5P+e3LtXuTwZ
         VGog==
X-Gm-Message-State: AB4q+uE/srUjTdziiuPyAFptgU25+30mkKs6vVtSkzM0NDJJEgm+Y3Pa
	J4Gmr01mWwEmbDWIdGi2ti0e7Aw8eO/kHUa/3Fogigv2YZMp+3HYSQav4ih89w==
X-Gm-Gg: AZFdTZd/N/+kiBU9jeuDp5oAVDYLTghQW2nAMO7TFuSaTs01tqgdvetmzJqICMeP3em
	WWsir7YmXjQQdviCg0dpZ2nGZWLiybVV99gSIRAPFJGMb+mR5ociiLPBF75FVXRFxqLiPBb80VI
	CiNYVeeNkWuYQQ1Vw3bcjSS2MnlwbTeUldvTgXcg35cL3EDXB3x5yGEOPSY7EuGEyBjZXYPsTqF
	KvYJ4oEB4WuII/fTd8gHW/jmZdfG3nuyc4GAb7ffCBL58QnGQuNUUAdOruN7Dky2lKGmPSsj9VO
	QS8Uz82QKM5N2yRcuxgSCTatSQTS1DCLxfqpjHEmGsyGTFGAit2/rzkDNHc3YhdR2clttDSWHL6
	n6uGemF/22pmKd5LMXRHZt8NQWWIcvXsYEjNtuWOELKWsMrEh6uWqZgXa/gDxhvoD2+cfRWva3G
	DPMhcAoTSx1E4AlwHaN9QrIjYhuKLq3SxCZiAafpJdmQcEgc9VEj6pMv026b0yQxQ8XOUH0MFQW
	SyeuSc3zhHzZQlHvYIMOIOf9vqneUudhNLoqbraVTTm/8ExkDl/BJLsV60IuVeFUsKfHAxptyrL
	uLWYR3XpmOroikgXIPILs1DROOKekvrn/cdtmf+q6KWSUJOITgB8tDLmXypzT/LIbY488Gl3HRK
	R4y/J4HJ2I5CHmDazkw18sWj9p4igZzKO6ag=
X-Received: by 2002:a17:903:1a44:b0:2ef:f3df:7d7d with SMTP id d9443c01a7336-2f1ba21daebmr36948675ad.51.1796438192791;
        Fri, 04 Dec 2026 18:36:32 -0800 (PST)
Received: from localhost ([153.61.198.246])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f1b791c0f1sm21197905ad.30.2026.12.04.18.36.32
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Fri, 04 Dec 2026 18:36:32 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 02:36:31 +0000
Message-Id: <DNCG6W97X6S5.20HJGVQ84C2FW@gmail.com>
Cc: <bpf@vger.kernel.org>, <netdev@vger.kernel.org>, <daniel@iogearbox.net>,
 <martin.lau@linux.dev>, <edumazet@kernel.org>, <ncardwell@google.com>,
 <kuniyu@google.com>, <jiayuan.chen@linux.dev>
Subject: Re: [PATCH bpf v2 0/3] tcp, bpf: fix CA state on open and the
 TCP_CONGESTION name check
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Paul Moses" <p@1g4.org>
In-Reply-To: <t7fsk0hbV-A2qnzjQnX34xQbAvJd3Yj8p5kbhA0zOCrIdWSfCSYkkVn-qQWagoYh8yDYUYvi7yvXHkkS7Cg0hdxW3phTyboXYEK1jo-W384=@1g4.org>
References: <cover.1796374535.git.p@1g4.org> <DNC9500T7CFW.33DZ9BCBYWA12@gmail.com> <0qI4bliEJoe1Gzuxoccq94xz28S015yDsjw2nfkjEAyABbd6OQ3d8MEGJ5WX6zuDQhbfOH2IxT36YERbqvYrlYwHeaRGXNsWeurXQahMGH0=@1g4.org> <DNCEWOBJTPJF.3VGK5DRAMAV1N@gmail.com> <t7fsk0hbV-A2qnzjQnX34xQbAvJd3Yj8p5kbhA0zOCrIdWSfCSYkkVn-qQWagoYh8yDYUYvi7yvXHkkS7Cg0hdxW3phTyboXYEK1jo-W384=@1g4.org>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Fri, Dec 04, 2026 at 06:22 PM Paul Moses <p@1g4.org> wrote:
> Yes, the refcount bug is independent. My concern is that patch 2 clears CA state
> already initialized by the hook.
>
>     unpatched (#14):          init=1 release=1
>     all patches without [2]:  init=2 release=1
>     all patches with [2]:     init=1 release=1
>
> Without [2], the child's CA is initialized twice without a release in between.

Yes. ->init() runs twice. It's harmless.
The second ->init() starts from zeroed icsk_ca_priv, like the first one.
Rows 1 and 2 have a real bug. They leak a reference on ca_count.
The lsm prog takes one. tcp_ca_openreq_child() takes one more, because
icsk_ca_setsockopt == 1. close() puts one.
So this prog needs [2] with and without patch 2.

> I can move the reset before the hook instead and drop the backport prereq note,
> but I feel like we're making this more complicated than it needs to be.

Pls don't move it. Without [2] the moved reset misses this case:

  inet_csk_clone_lock()
    reset
    lsm prog: bpf_setsockopt("vegas")   tcp_vegas_init()
                                        icsk_ca_initialized = 1
  tcp_ca_openreq_child()                route has "congctl cdg"
                                        icsk_ca_ops = cdg
  tcp_init_transfer()                   skips tcp_cdg_init()

cdg sees ca->gradients == 0x7fffffff7fffffff again.
The reset in tcp_ca_openreq_child() covers it with and without [2].

Keep patch 2 as-is. Drop the note only.
