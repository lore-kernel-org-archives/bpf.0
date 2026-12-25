Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207909;
	b=fz1YwDSHwH5yI67ONDUWxarjCA9hyhVybuBZlx/rSu82oPen+yySdwsL2ny3p22umOMp
	 YDVkoyEItWCrk7T0eXBBHTcQVmmrZ2NqCcfHOMAd7jjAwPhxBsKmnEBk7Xf+I5Id8eTnD
	 Xc33geBlecVzWeCq4uTdj/2qB0MtGFmiZGw7rVDkGrOCavINzqTt9AzYfqKjFfHQaxH6Z
	 JH4bmbNN+BhGHvGInVFKuDfdje88106QLIpliJjHak82l+AU/1iAU1+pzdLT68oSa0jjr
	 x+IwMYMCqUY80W6CjrAAKTEednhoz+88KQQ4x6Ox+ewHTha2qqrdHOtlIt2wWOGmxtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207909;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=WQ3cuSsBl8eZjbpe/Ft2GrnxNVBiBRbEBK9wupl6O+A=;
	b=2cP0Dx4+7W7Jmj14DpJn5a1xMQlBiazFuouZ1t9+UbNsencX6QML/WKhIf/W68PsdEHI
	 IXueWFGxPxC6xTD0Uxl3G3+l9Z2eN8GwKJ6u1Jl3W96M+757QfeUMTTtjKpN9Ph9n2MKV
	 5vrdb674wxU/ll9ST0+S6iBC4NVwLmpxMkCuXRptLcpgILIivR72geCqg4DuamGXaFHuj
	 DF/vd4vpjuf9KWLipB16xB7sXNwVi8FyKYtiS+GkEe+Kkh5J3RV1vwKqmViuabGspc2Fg
	 z57ydF9fASe6lQeTBLt9G6oJWpf7Gp9Dn+PanB+iGpo44rCBzwMXPDC1QKAmMGxhspQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDqtwjFx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D2CE606A31A;
	Fri, 25 Dec 2026 14:11:48 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GDqtwjFx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id AB1921F000D9;
	Fri, 25 Dec 2026 14:11:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798207908;
	bh=WQ3cuSsBl8eZjbpe/Ft2GrnxNVBiBRbEBK9wupl6O+A=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=GDqtwjFxTBdEZYANNMhAC628xbH5ZhVfRIC5sPpLfHg0ax2YPYZYHQIn0kL5bnomQ
	 DKOMN9GTMx+1U5gaxqFzCQbmqAnawhkIemrWSSp5H9muAi9xzPgLAnMG822I/bn8Am
	 gsb+UAV7OXr5dfEpn/3+Q6tFXtwKT5IgneM52zY9BPVlrE4PICnlbt59M5LZAMehVN
	 u+bJGWZmLQO0ms9nOY4o8l7Ab5rViWCmrUCJwQFR4xwptIZI8xvkMvAdhAQnQKwvns
	 qBbw2dgUSYUxTwUjepy43JtElreMfHZi6GTb+v1sSPoIkMLTP3RRAWYPIHOzD1azFp
	 wsETYvv1RWqdg==
Content-Type: multipart/mixed; boundary="===============8581134437635466206=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <a1785c8ea42630eb4d32cffbe553684b339a489528e7100d74c8d0af5cf55e55@mail.kernel.org>
In-Reply-To: <20261225130949.55536-12-sebastian@sebastiandrazsky.com>
References: <20261225130949.55536-12-sebastian@sebastiandrazsky.com>
Subject: Re: [PATCH bpf-next 11/15] bpf: Track the length of the packet in the equations
From: bot+bpf-ci@kernel.org
To: sebastian@sebastiandrazsky.com,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,sebastian@sebastiandrazsky.com,netdev@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 25 Dec 2026 14:11:46 +0000 (UTC)

--===============8581134437635466206==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Track the length of the packet in the equations

TL;DR: The new BUILD_BUG_ON() on KMALLOC_MAX_SIZE in kernel/bpf/equation.c may
break the build on valid configs with a raised ARCH_FORCE_MAX_ORDER (e.g.
sparc64). Default configs are unaffected.

> diff --git a/kernel/bpf/equation.c b/kernel/bpf/equation.c
> --- a/kernel/bpf/equation.c
> +++ b/kernel/bpf/equation.c

[ ... ]

> @@ -514,6 +516,20 @@ static bool ptr_off_is_tracked(struct bpf_verifier_env *env, const struct bpf_re
>  	       !(reg->type & PTR_UNTRUSTED);
>  }
>  
> +/* No register has the length of the packet, so its range is made here. It is not inlined. */
> +static noinline struct scalar *pkt_len_bounds(struct bpf_verifier_env *env)
> +{
> +	struct scalar *len = &env->eq_env->pkt_len;
> +
> +	/* The allocation has other data too, or a sk_msg helper checks the length */
> +	BUILD_BUG_ON(MAX_PKT_LEN < KMALLOC_MAX_SIZE - 1);

Can this BUILD_BUG_ON() break the build on valid configurations?

MAX_PKT_LEN is BPF_MAX_VAR_OFF - 1, i.e. 2^29 - 1, while KMALLOC_MAX_SIZE
is 1UL << (MAX_PAGE_ORDER + PAGE_SHIFT).  Several architectures allow
MAX_PAGE_ORDER to be raised through ARCH_FORCE_MAX_ORDER without a range.

On sparc64, for example, PAGE_SHIFT is 13, ARCH_FORCE_MAX_ORDER has no
range, and the only other check is in include/linux/mmzone.h:

    #if (MAX_PAGE_ORDER + PAGE_SHIFT) > SECTION_SIZE_BITS

with SECTION_SIZE_BITS being 30.  So ARCH_FORCE_MAX_ORDER=17 is accepted
there and gives KMALLOC_MAX_SIZE = 2^30, which makes the condition

    (2^29 - 1) < (2^30 - 1)

true and kernel/bpf/equation.o fails to build.  FLATMEM configs on MIPS,
ARC, xtensa, nios2 and arm with a raised ARCH_FORCE_MAX_ORDER have no
section size check at all and look to hit the same failure.  These
configurations built before this patch.  Default configs are not
affected, arm64 with 64K pages gives exactly 2^29.

If refusing such configs is intended, should Kconfig say so with a
dependency or a range?  Alternatively, could MAX_PKT_LEN be derived from
KMALLOC_MAX_SIZE?

> +	scalar_set_unknown(len);
> +	len->var_off = tnum_range(0, MAX_PKT_LEN);
> +	len->r64 = cnum64_from_urange(0, MAX_PKT_LEN);
> +	len->r32 = cnum32_from_urange(0, MAX_PKT_LEN);
> +	return len;
> +}
> +

[ ... ]


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/51792296267
--===============8581134437635466206==--
