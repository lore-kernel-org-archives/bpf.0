Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796552373;
	b=VN3F1iaP0gpro01KX9zzYPS8idyBytmfSNR661d7Fzd+W7fhjJqMvlRK5EQR6hgoJ6S9
	 VQ3P32io9CxAxCyy2JPSncWmAm9k7PFhEDohhO2CNaNB1h9Ka1qXDVVLfjb51Cpk9h5mZ
	 LVKg1+pqF9e1o5oB+/kL6uCJdi0KudBrcxu9LFfcK+t/0lq8mJaNwE51DTf7CR8u71nmQ
	 jLX7uPy6I9S6DnD63O+hIS52QkaHiaenlUFIvR9bvDXPULKVec7BB39tkNDA0r+RmF2AQ
	 nA/7ZC6s86272/Mb9i0nlj1MkTtRpel4wSdIbC+UNIueMZ1LwRGyCwoHk0mifWbUr9Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796552373;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=ddksQ+jDKSCvgUcs8KQsijS9L6ywgTeRcGbCGiw569s=;
	b=mR0NlpU+Wj0JbGOrJ4HFkBrp4A3YWjpB+9y/dsej6hLij6KWb+Gc58P264Owjsfr31EJ
	 apGxlwaWcRjQn3l786JHgCDNyZ2WV1GtymflVgQ58h6kG4nXgABARytBdUt320kDloIXl
	 OhlZykcreR5vrxT43ZReAUIaAjH4ag9M7YArX5uqKO560IZabzHZn++D3XVVlCbBLabn1
	 l2ApLseAhFAEo0e/7aYlHpHvzR2SfAUTXhPIY3iB2HGNbntrq9SMJ+DbSrECsF6GFQVGD
	 pLa5cFb9JnXDXdDM5bJOl70SSRCBaMsQjQP/NJPK79lgt8QFo92lrZXV0ldDA6XBILA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OikRCvio;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97D77606A31F;
	Sun,  6 Dec 2026 10:19:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OikRCvio
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 34E721F0092B;
	Sun,  6 Dec 2026 10:19:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796552373;
	bh=ddksQ+jDKSCvgUcs8KQsijS9L6ywgTeRcGbCGiw569s=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=OikRCviomBdfp7oNj49kX/gFjpbI1qBZFQ9XUcYBC2WyLXVgM/GOWtKH5i9fhyPj7
	 lxCC4+tDC0clkQnzOZLAAgMXbpRMMYNALiS0dvSC1U3zGMOxTtLK4LPdapePSGlxnO
	 MFMZGtlW5+yEDC9J5BWFfRH7uma5oN+5XhCLPg6Nv+Hi4Si/CXqPIulP5W7dzUErPo
	 cm1YzLuwKSJrg5EJV+7r4PjXven3OMBbxNih7Z/dKjA+EG1aRjEic6+sLWBSOpWfkd
	 l6m7E7kkBTKgExEbIWKolhShGvrktD6RoH6MXlyDNzU7Qf6cBsx2xzBRtM5ng+BvRF
	 o5mEQlBz/ay0Q==
Content-Type: multipart/mixed; boundary="===============6391529026390771039=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <b22c6b6c5eb4be2a70f0377ac5d7f047c75d2917591c87b83c769a26b8d4e47d@mail.kernel.org>
In-Reply-To: <a20bcab197a77976edcadd53ca00c7f522debc8e.1796545068.git.xukuohai@huawei.com>
References: <a20bcab197a77976edcadd53ca00c7f522debc8e.1796545068.git.xukuohai@huawei.com>
Subject: Re: [PATCH bpf-next 6/6] bpf, arm64: Remove instruction sync when invalidating freed memory
From: bot+bpf-ci@kernel.org
To: xukuohai@huaweicloud.com,bpf@vger.kernel.org,linux-kernel@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,john.fastabend@gmail.com,puranjay@kernel.org,catalin.marinas@arm.com,will@kernel.org,mark.rutland@arm.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Sun,  6 Dec 2026 10:19:31 +0000 (UTC)

--===============6391529026390771039==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, arm64: Remove instruction sync when invalidating freed memory

TL;DR: Nit only: aarch64_insn_set() now has no callers after this change;
consider dropping it or making it skip the IPI instead of keeping both it and
aarch64_insn_set_nosync().

> diff --git a/arch/arm64/net/bpf_jit_comp.c b/arch/arm64/net/bpf_jit_comp.c
> index 7b5519f1159c..605deb44ccff 100644
> --- a/arch/arm64/net/bpf_jit_comp.c
> +++ b/arch/arm64/net/bpf_jit_comp.c
> @@ -353,7 +353,7 @@ static void jit_fill_hole(void *area, unsigned int size)
>  
>  int bpf_arch_text_invalidate(void *dst, size_t len)
>  {
> -	if (!aarch64_insn_set(dst, AARCH64_BREAK_FAULT, len))
> +	if (!aarch64_insn_set_nosync(dst, AARCH64_BREAK_FAULT, len))
>  		return -EINVAL;
>  
>  	return 0;

This isn't a bug, but now that bpf_arch_text_invalidate() no longer calls
aarch64_insn_set(), nothing else in the tree does either.  Should
aarch64_insn_set() be dropped, or changed in place to skip the IPI,
instead of keeping both it and aarch64_insn_set_nosync()?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47636473460
--===============6391529026390771039==--
