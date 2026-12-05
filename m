Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796492509;
	b=zQgEvkYrCKijkQDrmvGhLGxrGeY2DFEU4U7DVCvaP6AagPns+kcP70ukug1CIoPalWrD
	 8f7SB4U5Zikzeh+AtWrx8WFbv+pzAqPUHBgvuOSSMprnbvrIrQdLBBhRSiQXxp1YWJTGz
	 F6Nh2FynTd+uxZ811MwBrwW1ZrHHJ2H5ohwp/ZG7xrEWiPyNLJA2ktv3jNyA0jr/ErFnI
	 pyktRLjorahr3A0Z9/vsXmykGtZ7Dj2j2Q6gNErVphXYzXBxe5UMZf1e4Cbw1dvQebWMX
	 IfMX66jqGsYMeDgWWK9Bm9DvU+ADGA6tcK8LldzJ6gyJmgnRV1rxneJzfZy3Byv7YKg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796492509;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Mime-Version:Content-Transfer-Encoding:Content-Type:Date:Message-Id:
	 Cc:Subject:From:To:X-Mailer:References:In-Reply-To;
	bh=tsZWriQDXTxwengdwQkUg8yKlqF45s50gTti3idXd00=;
	b=dEUFagAKGF+J+o+RcAwZXekZl64yGOCbro7VhfhzyCVtb2yie4lYU9Ib96rPXmjKMM8r
	 hVk84EL97k4KdQr4QiuA9PDWSe286EBTT/Doq90s1dHPcafdWt33OToOl/I2IrfNew1Ue
	 /Rz8gXUUB8muBUq8Bn3PnhPJwExlTvgm9YXj9rJEmr/D7JrstYNgBrvHCGfbO3U2bFpZM
	 Mle1wC2J8UuC1gPg+a/POFhho6Mx2ZisCWcPXYA2mqxCW2YMbfIp1jYl43P2q+N2GVl8t
	 W4oRH3rqrFnoN4Ifd5iI0rnReR45/U9rFHrKL1CnFthBe/dj1FeIuiu94s+tow448Ng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BHIPfLNW;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F145A606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 17:41:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F145A606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BHIPfLNW
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8a9f9473029so1266442b3a.2
        for <bpf@vger.kernel.org>; Sat, 05 Dec 2026 09:41:48 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796492508; x=1797097308; darn=vger.kernel.org;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tsZWriQDXTxwengdwQkUg8yKlqF45s50gTti3idXd00=;
        b=BHIPfLNWofVYgKM5SnChp0N6TciyNgauQR1IlHEuMgA+MFxRMs46I8WwCTSbrGgGke
         PrtGqkyf+GXyHUunbFrAhEta7d0xgKPPBbdTV39asxSWS1CoMTFF+mlIefs1PtZHy1fN
         c3Sjp0fOzSzPPLMPo8oNEndhuD7nxAqWfc21g8rhhr1D4R5+mGQfABlw/uHGGUw9O+Ut
         MkHQoPR5xpqiFNRQWpndWjKGwwU8aHOncPkdrAe5WAqhsHIc87Em+os4A2/+I7wc+Qe4
         IdPsUtXe0MSFdQ2kFwLBdz3dEZAP9o/9bYfECL2Gi262HwNYVKZ+iTgsAQMwxVqGvSmd
         iJvA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796492508; x=1797097308;
        h=in-reply-to:references:to:from:subject:cc:message-id:date
         :content-type:content-transfer-encoding:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tsZWriQDXTxwengdwQkUg8yKlqF45s50gTti3idXd00=;
        b=lO7706pAiUh4yRA6dnPs1Y3yN+KIy/4m9GqEUD6v45pf636Mt3p8ZE8jHBp17KVmBu
         CJI01mj1C5seGGgSRoYqrhUaLWOlbdT2vaBNlG/Z3TKQzYQ1y0dlAHNhohIcZ7Xb/Uj2
         yrDc0HF7uXFWpQzQEdDxB+ZGMLWLbdkkCjm8aBzo12/5a8IBOPfuHwDqYLe7Fper0BGl
         SkDiU/QAriF9tSBSIGcCgiQvKHRBWmL5M5lSbhRM+JuppYSv1hfvIoXwTbrbEiq86YEC
         XTcNhrrqhZJ1PZuLXaBSWY4OOpxUz1xHyxAKYu/VAAJxTIQhUuBmeMEpMlNfBGRp8G5I
         RuPQ==
X-Forwarded-Encrypted: i=1; AL+hErHDtpz5GEUxJAkCHHxYlI7XiMMxC71hX89OSWsrkQBksUnjinrvzcih9PkF+Ghg5mSuJbQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uEY4SupesTrniVymZZDeLmO03i3UhpUjOSHXTIsNWlpnnwp0gWA
	m0Myr2n12cM9r5kN9xmGmceZq1jy8+7+9TvR4uHNrupYozVwOyKBTNMM
X-Gm-Gg: AZFdTZcWjpK/NM3lFtFae6NKLy93XpFa13ONbGs6zjiybVofNekZH3wKOPelHgNmTqI
	1r8W3wvbaiscJlEyNxXit6PsoYvyYbDkEkgVbSwACB5ZFxaW+gOqyBfTsRCPp5iKKTmMEgRz8u2
	qKTB2Tl+MnxqBpH06ukMcm1gJNjJYGlDS4ANnrz3lNSZVWEpUjG4y3QejsPT8ym65y771Ob0qtc
	Q7LqKfse5OqH2Mr4PnBUpY5fNjPcIZ/igAV4eGyqyWusnbjtI9pm7/lB63+tNGhe9OZviJkVbt3
	TCm7uQRQwofF9Dk59kyXWCxcTaPeDRKI5MwV5yAH5ILZQJjNQ9bvRIy9jrwfk3FiPqOTyHC1luT
	V6nOgE5SUkR/iI4FsG8zELJ97gYwdMGf27XNzvMZ+95ttvU6H7AM9wcGW0LmO4Vbk+NcIUa2DoU
	R00FWbTrrww+tLeD4OzNtrbJxMwPR4GWOEclZ33TolJFgO9W9Rw3MXuikbvD3CGJaR1BS+2HgWp
	mx5cApQHYiHOGhe2gfBmGcyEvGMJHDSX/DhM9zjbNRJtdhPhdgBeMH6FNKfpDpAj4yRVp/Pctu/
	Hpuf8cpA2B3vH5y9OVfHfBL5nDy90mjYipMrPPAlORKHCCVRHNZUG74f09yryqYf/X46JkKyYqs
	oWZ0ta+5O2xKEnYR99nkELk4q/cJdkWTghp6h83+5zeQ7BsoJUsvpflXz
X-Received: by 2002:a17:90b:5886:b0:3b0:d0c5:c110 with SMTP id 98e67ed59e1d1-3b5e0699913mr5502984a91.56.1796492508175;
        Sat, 05 Dec 2026 09:41:48 -0800 (PST)
Received: from localhost ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b6166af840sm2629213a91.2.2026.12.05.09.41.47
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 05 Dec 2026 09:41:47 -0800 (PST)
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Sat, 05 Dec 2026 17:41:47 +0000
Message-Id: <DNCZG0FYOXH5.QSJMLYZN0LS2@gmail.com>
Cc: <varunrmallya@gmail.com>, <kc@kcsrk.info>, <ngs@cse.iitm.ac.in>,
 <ast@kernel.org>, <daniel@iogearbox.net>, <andrii@kernel.org>,
 <eddyz87@gmail.com>, <yonghong.song@linux.dev>, <memxor@gmail.com>,
 <netdev@vger.kernel.org>, <linux-kselftest@vger.kernel.org>
Subject: Re: bpf: tail-call targets bypass max_ctx_offset checks (OOB read,
 KASAN splats)
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Pragyansh Chaturvedi" <r41k0u@ubuntu.com>, <bpf@vger.kernel.org>
X-Mailer: aerc 0.20.1-357-ga8fcb8d99360
References: <axPUDKyHAFXUXdp_@x1c>
In-Reply-To: <axPUDKyHAFXUXdp_@x1c>

On Sat Dec 5, 2026 at 9:06 AM UTC, Pragyansh Chaturvedi wrote:
>
> [sources attached]

this is not the way to submit patches to the mailing list.

pw-bot: cr
