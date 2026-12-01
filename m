Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796103696;
	b=Wu6ZjFjCmerOnZak7qkv14WQPTxO2UBEUXieI2F8m9QQYer+FVFB82MVx1H6LJquwQLR
	 KL8zsuuFdzvKCRyaM3jLWTNUqsvMHtldZlDGVU6BA0Yl+14LzCZHH6U0nrmdICGQG5j69
	 NzVFfeJTJAtkz9UnYFS4Gb5mwN80HCJzrZ39B3jMMqMGhE7L4RYYGj+08W6friYjTowDz
	 9pTGGbPcZhWm6J+A+ANHThwybwsBGLZcPDRBsVffhCK+uBzHnHA/1/WR5xHrCEojrioOA
	 C1Dd9K72LZWKBiw3MXeuGOcMdDep/Pc6Dp92CipxE3GFXJ1g7g3T7Kg047hdc/xrhcg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796103696;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=LVrDD/b9z7gkJnSoKLNKQPpwnOKdMvrgJFbYSqnUqMA=;
	b=meinx6qRi1yA5aI+DY4XFLYCitqp3ptoauH/tvfxF55JCcCQM5xeEs8XB27Xyu7dopvt
	 G1gnobCfj0KsbGHZf79cYfQrvUsW/PWlF46oC7F8rfVJHaUkvXOEEwl+bOue2QfwBjusS
	 tuAi47MxCZKbc/HObrkBNV9zzXzZj6dK7IvOFe31JintOWBI2oW1o8RE/EF1U6QH4tqla
	 sopLcuBIjfuqghXyrSZmJPWNgk4aoHgMdAApGMGIEHO8GwiWKZ5+n+tgS12Exc/nRQBqy
	 wx3T8Fz/uTlWI5rM9TjuF+ONQuw8VNtOTJL0e0N7r4c37e01OeWkDeX438dOyg4MJVg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7ITuhuK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4B2F606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:41:36 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=S7ITuhuK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 37F8C1F000C1;
	Tue,  1 Dec 2026 05:41:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796103696;
	bh=LVrDD/b9z7gkJnSoKLNKQPpwnOKdMvrgJFbYSqnUqMA=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=S7ITuhuKMJ33gCNEXWJUzqfA6pPu00Rt4YHl2TwDgkk3wWPmeKXSmiYmp8I+il3tP
	 oPWUPxZqrocUN7kWt04CJxY2yWtS7DQ69pCNTXvT7mQ3JI9zJUQHUkM8Z+wRnxB74/
	 b5kXplWbTRLfPZpEYK9xyCBmJmS66O8oIhX/qfW4cq1B1/pMtZg58diALKhnjsL6uV
	 Spp8swHGWm6hFSvBtmvjN77EfA5QVknMAR0WRnRxvucCo5BcVu6BrhIGXvnk2i8mcg
	 kDxPIgklI6TtpthWNIfjubqcEz6UHvahiKDCrL/kgtDE8XRDq9XtiHSNpHsxZm0rcf
	 MaIDD1UICRNig==
Content-Type: multipart/mixed; boundary="===============3368872132230885371=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <d2f313e2320451063916769ad850f29ef81aa2de13bf4b3fc3bd5d32c69f63fb@mail.kernel.org>
In-Reply-To: <cdd0d9363bab572b864d410ecf77c6e83af94e31.1796099737.git.memxor@gmail.com>
References: <cdd0d9363bab572b864d410ecf77c6e83af94e31.1796099737.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 37/73] bpf: Share one landing pad among accesses to arena where nothing is held
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:41:35 +0000 (UTC)

--===============3368872132230885371==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Share one landing pad among accesses to arena where nothing is held

TL;DR: Nit only: comments in insert_unwind_gotos() and bpf_insert_sites()
still describe an unwind_goto after every arena access, but accesses with
fault_unwinds now use the shared fault_pad instead.

> diff --git a/kernel/bpf/fixups.c b/kernel/bpf/fixups.c
> --- a/kernel/bpf/fixups.c
> +++ b/kernel/bpf/fixups.c

[ ... ]

> @@ -747,7 +761,7 @@ static const struct bpf_pad_plan *unwind_goto_plan(struct bpf_verifier_env *env,
>  	const struct bpf_pad_plan *plan;
>  
>  	plan = bpf_pad_plan(aux, BPF_SITE_CALL) ?: bpf_pad_plan(aux, BPF_SITE_FAULT);
> -	return plan && bpf_site_is_used(env, i, plan) ? plan : NULL;
> +	return plan && bpf_site_is_used(env, i, plan) && !aux->fault_unwinds ? plan : NULL;
>  }

This isn't a bug, but the comments around this code still describe the old
layout.

The header of insert_unwind_gotos() says unwind_goto is added "after the
accesses to arena that are" sites, and the header of bpf_insert_sites()
still says "unwind_goto after calls and after accesses to arena", with a
diagram showing "call foo / or an access to arena" followed by
"unwind_goto pad" and "pad: the releases  each site has its own pad".

With this change an access with fault_unwinds gets no unwind_goto and
shares prog->aux->fault_pad, so a reader would expect an unwind_goto after
every access that cancels.

Could these comments be updated to say that accesses with fault_unwinds
get no unwind_goto and use the shared fault_pad instead?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============3368872132230885371==--
