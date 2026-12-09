Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796815332;
	b=Tlnqh615B0JULqk1S4H1GG0ScvDk/f9TKNQUJQyE00xHP0AAe/ygG6bAw7rqVvGzadLw
	 skGYfFyg5bgQK8WmWJqi+Isyfj1wPkiwu30uuiP1oAClw65r+5ynYf68k/FrTEtz99tGZ
	 emOGF3mdcBergyCxfjOQCfsTq/+uk63OiQQMpS0Lp+EvbC5nT8HUGWRDVnzYFjmZ+A5pg
	 CH1wVM2+r0Qu6xMrT6CB8O7ZWrQsg6WexPteQVV0vX00n43r2M1r2v3LVv6Ws0YZjV0Hp
	 KEuTks8deVi95B/m4nPcgMleaqc30/7cU1EiNbGVoMi1CxsECX0IVh0waPlN3YPLPsQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796815332;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=YS7B8eMO1wK51Tc3F0VKpgxhnBYq41pg79EC7h6v5Kw=;
	b=siRiATkoWSUlcN22t/HqiCfl2XGMyD7V4EJgRPwcq10wD0J+8sioP/uQ4IJMonbH23FZ
	 UimGVC9Tagg2zSxB54A7YCKs0rL32zZxd7PJzZsQHh9UlnySAgVzvkSc0Si7znaH2rgqw
	 dDJ8vmwTIih9R1acv3XeNIQm1OQhLwQvbOOkkcec4Im8D3Iuf4wEscneyrc4fSRxPafdw
	 qIUfU9MNR62nEC55VjiTlt6/v+hLb849MzNr7R9bG4wsoK9WRyYini4oAOxeKzXxsASFn
	 WcpbST4e4QgqAf3r+XdoJpWsK6YWmbgrwDOaUrludy1C7APaJo8gdX/yEsFT0vxY0OA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KNBuqICP;
	arc=none smtp.remote-ip=209.85.221.43
Received: from mail-wr1-f43.google.com (mail-wr1-f43.google.com [209.85.221.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D7E0606A32F
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 11:22:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D7E0606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KNBuqICP
Received: by mail-wr1-f43.google.com with SMTP id ffacd0b85a97d-4deb7e5518aso514029f8f.2
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 03:22:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796815330; x=1797420130; darn=vger.kernel.org;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=YS7B8eMO1wK51Tc3F0VKpgxhnBYq41pg79EC7h6v5Kw=;
        b=KNBuqICPwI4dwgAlTLgxg5kqUAJOzzH9/2z+Im1Y0w6+kPGDjmoopl8ot0VzNfedQ3
         LtgOKC3e7PPc7CfFj7GN47nAcxZbuh+SbglklUHYTS+Ut7hd7bpkmAzXRLA98IZ6jFQ6
         zBVNHqudA/4nklvAqBeuG+SPFxfqotZWh9qJpgC1jJjJI9Y8y3R/rmoNUHmMsJnE6J8+
         5QYCZVXmBlmtenlej2W6N/cWCTqLyhYHhOShcA8/NZ3iAvPgGkFIY57ypGEf87roEpyK
         9gqav2AGJcKrlbSDad83onYieF/lNxjzHO+TkXSU/F3bOqs7jrY9N1hTVv30iNISdOaa
         /6pg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796815330; x=1797420130;
        h=in-reply-to:content-transfer-encoding:content-disposition
         :content-type:mime-version:references:message-id:subject:cc:to:from
         :date:x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=YS7B8eMO1wK51Tc3F0VKpgxhnBYq41pg79EC7h6v5Kw=;
        b=AfUxtIA/k7Grzy13tqMKYVpDwlct7USW8+CbYwbsmKtMcW0TpxWEN2y+qL+NbgLfYq
         YdZLEyIlJpxmXcBSs5b6AbCKO9WNpABM95r5eH4t9vP7nnZhbvn9QjQLiAF6pj2njBmd
         LFvbHjXsKSEewXjmwxpBjAW0Ty4tyU3GV9XGzHjQyflV6avzCmz1uiH5coS17zvCPgEJ
         lZLjat0P/EDSflHYvTpo+RaJB+U+6g09cOBtpR1eGf711No3eDIpCObVj0bsEMuYXmfp
         6mauUWjDrhVsZJPgXxeznc+ecvOP5/IWZA4rD9gkSyetUrMvwZyrc7qvq9WAaKY9Glit
         uvlw==
X-Forwarded-Encrypted: i=1; AL+hErElYGZ5s2FAH0c9Z4j5TOSmuZdmmYUSMrGNmYlowf700yQ1ULIqvnnN6yA8NnjYWClAGF4=@vger.kernel.org
X-Gm-Message-State: AB4q+uGlCPGMpDzI/vbcr1fKTkuX5+3VYES3U2ttCrcAQBbt6gGW2ss8
	gkdNibgbDsmyLjZGeNs28oR8+nROokKXctobUqnGg1KLAj718UA+IkEGOIJ/6VzP
X-Gm-Gg: AZFdTZd6selIFA0JuZwrq/+etQP9LHNPP+Nl4huGvSo8mHuB5EOb9z9WO28j3lUizAn
	tSlFHuxPpYEI9W40NsVrmJ7kQ6O8QpQGai4XfYPPFMjSLXsBMZBnBmKrNcBFjBLrOwPNYftK0Nk
	NAGeC+bSAEglJc7sMpjXX9JHUnu7ykmaKtooU1qFK3jjbfv7adZLJQX1P68MzBgpCdSFdLvkHnU
	bvTZLB2PMY+GzrkOUo/rvvmidcXBUMJZDARL8SBXoADqVe9ceXnwBie83XpiYnbTh7EwIW6Ru7a
	D1lOqDE3rixwomaCF6G0ZuAtx5ri/tQ97KEiO2rdM0xmORVqilMeoHnmCKk+g1YNHQ90mC1pVOB
	WQK0Oagf2dfvZnPC6peNoisxyTJnV4WDwwTLWT5j8gvX74J57CjgTJL0z8fXdoh47q5eDSAOE5Q
	ZyuuETADBVDSWR3irI9EYA2lYuv3C80ukAs+0XaJMih4DZeH175apNQpXNVcOUNVJ9q5tVn6KZs
	h3Xr7Pb3sjq5Oje2vtE1DZaQpV6XjYcFT3Okxq9K227LCR8MVYNsQg6jO8a2fJMRqvT2Tb3avJg
	DZ89krHaDfDe/lCVeoc3cefxpqHx0HPW+P5RQxbXWztP8zj9j8Zg5pv+nA==
X-Received: by 2002:a05:6000:2586:b0:4a6:b87:d799 with SMTP id ffacd0b85a97d-4e048b6f76emr4235099f8f.17.1796815330301;
        Wed, 09 Dec 2026 03:22:10 -0800 (PST)
Received: from mail.gmail.com ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e02a0584cfsm6011132f8f.54.2026.12.09.03.22.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 03:22:09 -0800 (PST)
Date: Wed, 9 Dec 2026 11:34:00 +0000
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: sashiko-reviews@lists.linux.dev
Cc: Martynas Pumputis <martynas@pumputis.org>, bpf@vger.kernel.org
Subject: Re: [PATCH bpf-next 4/4] selftests/bpf: Test the BPF program iterator
Message-ID: <axk8qKqh08YQNqW-@mail.gmail.com>
References: <20261209103133.599935-1-martynas@pumputis.org>
 <20261209103133.599935-5-martynas@pumputis.org>
 <sashiko-outbox-258538@kernel.org>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <sashiko-outbox-258538@kernel.org>

On 26/12/09 10:43AM, sashiko-bot@kernel.org wrote:
> Thank you for your contribution! Sashiko AI review found 1 potential
> issue to consider:
> - [Low] selftests/bpf: non-atomic 64-bit store to async_result in
>   walk_in_wq()
> --
> 
> commit a32cca4729d786a89dcbf74096a2f58a253fe500
> Author: Martynas Pumputis <martynas@pumputis.org>
> 
> selftests/bpf: Test the BPF program iterator
> 
> This commit adds BPF selftests for the BPF program iterator, covering
> program traversal, calling bpf_sys_bpf() during iteration, capability
> checks, bpf_wq callbacks, and verifier failure cases.
> 
> > diff --git a/tools/testing/selftests/bpf/progs/iters_bpf_prog.c b/tools/testing/selftests/bpf/progs/iters_bpf_prog.c
> > new file mode 100644
> > index 0000000000000..4aba0440f4656
> > --- /dev/null
> > +++ b/tools/testing/selftests/bpf/progs/iters_bpf_prog.c
> > @@ -0,0 +1,109 @@
> 
> [ ... ]
> 
> > +/*
> > + * The callback publishes new()'s return value in the low 32 bits and the
> > + * number of programs walked in the high 32 bits with a single store, so
> > + * userspace needs no ordering between two variables. A release store is
> > + * not available with -mcpu=v2. ~0 means the callback has not run yet.
> > + */
> > +__u64 async_result = ~0ULL;
> > +
> > +static int walk_in_wq(void *map, int *key, void *value)
> > +{
> > +	struct bpf_iter_bpf_prog it;
> > +	__u32 nr = 0;
> > +	int ret;
> > +
> > +	ret = bpf_iter_bpf_prog_new(&it);
> > +	while (bpf_iter_bpf_prog_next(&it))
> > +		nr++;
> > +	bpf_iter_bpf_prog_destroy(&it);
> > +	async_result = (__u64)nr << 32 | (__u32)ret;
> > +	return 0;
> > +}
> 
> [Severity: Low]
> Can this plain 64-bit store to async_result tear against the concurrent
> __atomic_load_n() in subtest_bpf_prog_iters()?
> 
> Because async_result is neither volatile nor written atomically, the
> compiler is allowed to split the 64-bit assignment of two 32-bit values
> into two 32-bit stores.  Even with a single BPF_DW store in BPF bytecode,
> 32-bit BPF JITs such as emit_str_r() in arch/arm/net/bpf_jit_32.c lower
> BPF_DW into two 32-bit stores.
> 
> Because the ~0ULL sentinel has 0xffffffff in its low 32 bits, which
> matches (__u32)-EPERM, a torn store where the upper 32 bits become visible
> first produces a false pass if bpf_iter_bpf_prog_new() returns an
> unexpected value with nr == 0:
> 
> kworker (walk_in_wq)              userspace (subtest_bpf_prog_iters)
> async_result = (0ULL << 32) | ret
>   store high 32 bits (0)
>                                   __atomic_load_n(&async_result, ...)
>                                     reads 0x00000000ffffffffULL
>                                     != ~0ULL, exits poll loop
>                                     (int)(__u32)res == -EPERM <-- false pass
>   store low 32 bits (ret)
> 
> In the opposite order, userspace observes a torn upper half (0xffffffff).
> Writing with __atomic_store_n(&async_result, ..., __ATOMIC_RELAXED) or
> WRITE_ONCE() prevents compiler store-splitting while remaining compatible
> with -mcpu=v2, and publishing a 32-bit value or using a sentinel that does
> not collide with -EPERM avoids 64-bit tearing on 32-bit JITs as well.

I think you can either safely pack nr|ret into 32 bits.
Or just remove nr, is it really needed?

Otherwise, LGTM.

Reviewed-by: Anton Protopopov <a.s.protopopov@gmail.com>

> -- 
> Sashiko AI review · https://sashiko.dev/#/patchset/20261209103133.599935-1-martynas@pumputis.org?part=4
