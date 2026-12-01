Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796124787;
	b=0rTudOPA9qhUev7QKDiQ99oXVOKCreS6tTfbNxRf9xebLmtEiEYgo7UuhBdG5QThoGaF
	 RF3E+Lz60drbK5BvJb4795m00ciY/n5zIafh218s7TvlURS//vQ7LBL3pKdX5RRz5KVXO
	 YkUfhkiGkMEWhJCuyuZ4dH+HsE3tnKMtBDDQGFbaN84vK+zcJJXK9aX9mk4BCkwzGktX4
	 55wABiMjSlGPwIeCTbfS13ySjXZrwAQeT2SlRG9sZyO2CHqc29QxUXtQ4wRZ6TL8sSM88
	 ZETQiGY2tAQW/CVDauxxhS5coIGVMk4ignAsJ/hlJXcDSpI7FYWjZ4WtWD/1M2SNbXw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796124787;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=ix+9t/+mlx/4U0cvJJRWfwXt1OenGK8qO1Jem4kA0tk=;
	b=p3/EyPd5HJeItYgfICikZJvJcy4HpZc5IvFd1RqLuOgKa6pN9j1rtpsSt5xJvoxMxr1l
	 nQxCn4qc/Fat+uxxdqorwEjXgIKOvoZCkfXg0jpnsEOFaZ6aDpaLgRTkqZQQCkpDgC1dH
	 Jn9MpVd7pgS39VvEmmZeo5FOtNtCAzSvT1X9nfBrQW2D0eXE/rmbOtiAWgZXa/qr23K+1
	 lty2FAEEacuTnyCOrQPnWhXlcSsZiBX+ctEM0Aaj48pnuXUZYGVceTM24KOLsbypCALl/
	 fn3KaIb3w2yl6ZFanRnj0q+nfX5QTWGjBLLQBHxGRWr85pF4Mvbg5Zw14lkICcNIlTg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A0CbXw8W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.170
Received: from mail-pg1-f170.google.com (mail-pg1-f170.google.com [209.85.215.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52CC606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 11:33:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B52CC606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=A0CbXw8W
Received: by mail-pg1-f170.google.com with SMTP id 41be03b00d2f7-cdb2dfcca94so4978820a12.1
        for <bpf@vger.kernel.org>; Tue, 01 Dec 2026 03:33:06 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796124786; cv=none;
        d=google.com; s=arc-20260327;
        b=BdbAE4n+jZpbJTQl4/0mGAj77OViDUWFT5EVor+Nc6Whqt5hHp47+pLsfkjhXUAllY
         54gJMpbJq/0z7CJO/PR9tFscf4XXn9KCu9y+IoK0NOyFMC0VmEx2xjB61GffCCQ6c84C
         fGKf8KfU6+JwA5pkOXCEJNMKYxqTJnAZ7vMlHqEbYFmCEPCmVNSyF8UyZEipZdi0xgkO
         JnUDaDSyphWyzrdPFA6Gt9K1AbGE1ecxNGqvBWDuMC/wAXolYXdPR+5Cpzl8zR2FaMi6
         N4puT6dTrbma2a1sOc4K5I22FsCtjt0q0KbY3b4iSA6VF8daSMkG/hM9KV+ynfG2Zxda
         Mn4w==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=ix+9t/+mlx/4U0cvJJRWfwXt1OenGK8qO1Jem4kA0tk=;
        fh=huizGD8jx38H1xDJQZpANy1Z4clmIfJ3MQWaNTC7PWA=;
        b=oS3gaedhew2L5H4o+FCOwU65XpsxCQFYj1E4louKKZbz+eu6D05bF5hwshZbNKjriM
         9wGUvGafwk7BQgReRSvtV8ZJjnL/pN29MqeIvU1r6tMDdmeOjWepuyycnHmT/LrerFM9
         irs618S6gkOuEhwqwxWTA1eq3aZAy7g0YSVz5W9sz8tDXES0ruFN6PT+++wtdYPnlVVv
         CAw8vVvCGdgr/2QsTpafN44CvV6wrPwhNJ3IZWqiqmqY7AsT+ao9wMUuCiNLO0VbH7Ll
         85nqAbiURubNufip0Q6hO4kFG9qoOloy38vREyYGTXIRFX/ST1aXI2hvIL2+WlKOaYIg
         Drww==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796124786; x=1796729586; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=ix+9t/+mlx/4U0cvJJRWfwXt1OenGK8qO1Jem4kA0tk=;
        b=A0CbXw8Wrdx+jxPNh2gn+IWowOeHJKIE1E0828XgAVk4OkP7MtA4NokAGRZIBszoIv
         013Zvhemk275Vf6v967j8/Z/os/qQV2rMPSC7yo/AGhHcPxHAy4VDBhiP//uAcM+U5nq
         p/SNGsSGbCjYsdgmCujx66RE3wEyuiyPp7bIXz/tYCk1RhBT6k9zVkRSeZOLRQn+tWb5
         UHCBtzDgy6BmTo4lBrHutNIQjUX+XJ/Stb1CowBJQi27At/Uid9BS4hPe27yVs7YB8H3
         40I7Uw9H5ZEoHGHcg9ZDOvMdWi7UpI2JNV/+K3GbT00ymCbAKyzcdrhNt1XZ1/Bp8u6x
         W3Qg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796124786; x=1796729586;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ix+9t/+mlx/4U0cvJJRWfwXt1OenGK8qO1Jem4kA0tk=;
        b=XmPVGktcXgmAfGsDWxQsKXi7ZX3TiEP3ztiIzD6JBsd7/uHCsjy58a19OmCCqDCqUG
         Snw1lDOTXvljBoBIHNzozbVL4jBRasvIzn1InTblce4rc+vpjAn0wrtMAUlrvVuicyIJ
         yrBXFHgjK3QuWEdu0k5Apg4rkXxTDgGzDZWFssi56A5mk1rVkRRN+jDqsplNPL6yrL/H
         Ko8jHlqliDiNm13QWZltClqGoCO04H5xmbMF5QA+v5Sda2IDVTIOx1CUrv4yhIQSYbCY
         eJ7Nlo3hzh6YroFchYKGQoguA060KjlaFH4gGu5XCNxxpPvbZmme/3xihmIoZIPx1LPj
         /8xg==
X-Forwarded-Encrypted: i=1; AL+hErGvevIPb99wliuCmoQ+pE6MB82qC5/nB1JELfAZcrjQqNaw9fUozuYeXwIPC7jazBFrQM0=@vger.kernel.org
X-Gm-Message-State: APuU4Z88CEwFAH5TtNnnW7rDVJ/lqj1yz1Pbsmlxi0r5R1+uL1WW5o5q
	USZU70Q7dCQiRL04vuke2tRwyv6d3t6OLTCSOryMGoCODlZET3kpVr7mJ7xtU6iFrZHZ7PaZ1Ze
	ZxqGWvDiXT2jMwQYH9P58w3zMPe51ftz7QHqnwCg=
X-Gm-Gg: AZFdTZclQE5jLJfdZd/C5dztAB/7OdG8je8EcTbSC2cvgW6Ea4LeGrxSn4/2gKiZK+K
	uoQ+hWXe76NpV0AxdU4cXM/2yu14XjnTqONDDyUqKR6EXmNDb7I1Ib4J73ka+DVePO+iAba7Xei
	0R3hrUUwANekq1cjNPxwFc8rQrrVvrkfaXlj5RWJlXfLccMJaa9SnSKnY4X+GAPxPGr/xtOAPZW
	V07OVB37tlimy9KoW75Bkbcsibra5tXpw6lNCA9U/1FsAI0/kTAZdQ3k4lljYKeDn22sAvY30/R
	IpvyllyEEM/dWluJPTNxknfkB5vsbpEODzmg2+phwPdwPE/mW1RFHsU4K4zIyijeugLNjuB4Sw7
	xOuJKTqYE1R5CKcqhCGz7jjD1efY9AcwHPgaluwY=
X-Received: by 2002:a17:90b:2cce:b0:3b0:a7b5:c046 with SMTP id
 98e67ed59e1d1-3b41c9759cbmr37614380a91.54.1796124785900; Tue, 01 Dec 2026
 03:33:05 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261201112759.1235165-1-bjorn@kernel.org> <aw6wIaE0pDQdmhL7@boxer>
In-Reply-To: <aw6wIaE0pDQdmhL7@boxer>
From: Magnus Karlsson <magnus.karlsson@gmail.com>
Date: Tue, 1 Dec 2026 12:32:52 +0100
X-Gm-Features: Aa3M54pN_1-C_pNw_sR6QYr7201tdKKK1hDo1FWfy7S8FcufhGz3qHU2ihQONck
Message-ID: <CAJ8uoz0bziJZ+9GXDNMspzXDEFypWFgCL2CMsqaCzOE4YAhH+Q@mail.gmail.com>
Subject: =?UTF-8?Q?Re=3A_=5BPATCH_net=2Dnext=5D_MAINTAINERS=3A_Add_Bj=C3=B6rn_T=C3=B6pel_?=
	=?UTF-8?Q?as_an_AF=5FXDP_reviewer?=
To: Maciej Fijalkowski <maciej.fijalkowski@intel.com>
Cc: =?UTF-8?B?QmrDtnJuIFTDtnBlbA==?= <bjorn@kernel.org>, 
	Magnus Karlsson <magnus.karlsson@intel.com>, netdev@vger.kernel.org, bpf@vger.kernel.org, 
	Stanislav Fomichev <sdf@fomichev.me>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, 1 Dec 2026 at 12:32, Maciej Fijalkowski
<maciej.fijalkowski@intel.com> wrote:
>
> On Tue, Dec 01, 2026 at 12:27:58PM +0100, Bj=C3=B6rn T=C3=B6pel wrote:
> > I'm working on AF_XDP again and can help with patch review.
> > List me as a reviewer so I get copied on changes.
> >
> > Signed-off-by: Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
>
> Acked-by: Maciej Fijalkowski <maciej.fijalkowski@intel.com>

And also:

Acked-by: Magnus Karlsson <magnus.karlsson@intel.com>

> > ---
> >  MAINTAINERS | 1 +
> >  1 file changed, 1 insertion(+)
> >
> > diff --git a/MAINTAINERS b/MAINTAINERS
> > index 9336fa93ce38..bf56122fd3e1 100644
> > --- a/MAINTAINERS
> > +++ b/MAINTAINERS
> > @@ -30570,6 +30570,7 @@ XDP SOCKETS (AF_XDP)
> >  M:   Magnus Karlsson <magnus.karlsson@intel.com>
> >  M:   Maciej Fijalkowski <maciej.fijalkowski@intel.com>
> >  R:   Stanislav Fomichev <sdf@fomichev.me>
> > +R:   Bj=C3=B6rn T=C3=B6pel <bjorn@kernel.org>
> >  L:   netdev@vger.kernel.org
> >  L:   bpf@vger.kernel.org
> >  S:   Maintained
> >
> > base-commit: 02e8a63b4685a4321c60d562edabecc097f4a0d9
> >
>
