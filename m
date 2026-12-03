Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796330525;
	b=aZuvzGLGKU8tys4VctPHmasCsWcVEjpzMkVKQGeE66BqLq530MVpBZXb6pqqs2YeLFLZ
	 7JOwrwOupVSvioMQr5B6inryu1FYACGUhyedFEe+AH/H8JBFUlIYrRELe3xDMCudLy5bY
	 4+WHSD4xjf1cC+yfehiF0Oj3TJw0mj8eiO9XXqZ7fiKe6d9q++9uD7NY3eKDmoQ35u+Pd
	 msIzxtDDsAqgcW0LEDBBwimCzGHYyANSOHP/gqi7naaq/5asHsmRk/x3n7Gc5/tx3zsmv
	 ji+X+A4Pso4eaZ42HSO7i9jhVuoutJwtGJ6Maqq+bkYQf8ZIpqHGuCd00bq8YLAKboA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796330525;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=yd6TZ1GQ3L+ODlrFvsOv3hheWRCNKUrhqyVuFrh6XM8=;
	b=TpsEwJKsl9rdqKcr24+Z4b433fmuZCWzRxq1+3Ot4TLgJEIp34RHLbFJ/ITWRWS5sq04
	 MuRTEuomXvYQxYRa4QG3FveJun5pzxGJLDIDdBWfWytA4Dn2mfRimL4x99xJCP80xTgwV
	 vRLIasxbsI7DRoySliyw4g7TFN1dDoyWtX8kcv/VkL53B8w0FK2VuvDGNXzrBflvchgpK
	 Zw5bq2bkqlFVnj/b7RCG5B3czSB++8M3pHWvoMErbj8NmRJrBZ6Eo0l3jrbAPtU9jXLv3
	 79MiCsiFdpqKHHyPqbIM4lvrddFM9EOnIgXi7esS+46VnhBJCJlDn9jvl7FFTCMe/UQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhcWe97E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85DE1606A322
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 20:42:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=OhcWe97E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 028A01F00933;
	Thu,  3 Dec 2026 20:42:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796330525;
	bh=yd6TZ1GQ3L+ODlrFvsOv3hheWRCNKUrhqyVuFrh6XM8=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=OhcWe97EMj1dO2+EQxd5+2vFmCBSM4C0dvobRbqda6p1wuwPVlA+15I/fYmH3E0gu
	 1z3HyDypzwkvH3odo7Cz2PrK7VbcljPrZqCZRFSG5etfD2v3KA7ZNL2WiC48meZQOd
	 IDo47DJSAtKrmvyKuncD5hnk5J/uWJY+KaXhHRKlNfh+mi/6jnrzwFyd18G35Kl5vz
	 /95RUJkj4zyvprUVEVi/OmQUrgVjsCJLzNDFwNS8V4Ixk0DVVylIhq10Ub9o/hQtFL
	 AgWFicIbCabqDLrJxobMEdVZWMd1GApOKDN5mortkNdSVjBu+1UiJBsrVBGRvzfPIU
	 KZntpSgzf8tLQ==
Content-Type: multipart/mixed; boundary="===============4155551134523468606=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <9eef58d1b1611f1726ee90f69ce019b42ad8570522e4f1392f9e3ff33fdc373a@mail.kernel.org>
In-Reply-To: <20261203195823.4058490-4-alexei.starovoitov@gmail.com>
References: <20261203195823.4058490-4-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH bpf-next 3/4] bpf: Join pointers to values of two maps
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Thu,  3 Dec 2026 20:42:03 +0000 (UTC)

--===============4155551134523468606==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Join pointers to values of two maps

TL;DR: Documentation nit only: the new verifier.rst sentence says values of
two maps are joined, but it may be inaccurate, since values of different sizes
stay apart until the live-types budget is used up.

> diff --git a/Documentation/bpf/verifier.rst b/Documentation/bpf/verifier.rst
> --- a/Documentation/bpf/verifier.rst
> +++ b/Documentation/bpf/verifier.rst

[ ... ]

> @@ -399,7 +400,7 @@ This code is common::
>  If the two states are joined, an error is almost sure, and it costs a pass. So
>  states with two types or two objects in a live xreg stay apart already in pass
>  0, see ``bpf_hash_live_types()``. The same holds for a packet pointer with and
> -without checked bytes.
> +without checked bytes. Values of two maps that have a join to mem are joined.

Is this sentence accurate for values of different sizes?

bpf_hash_live_types() puts the size into the hash for plain memory:

	size = bpf_plain_mem_size(env, reg);
	if (size) {
		size |= (u64)reg->id << 32;
		hash = bpf_hash64(&size, sizeof(size), hash + type_flag(reg->type));
		continue;
	}

So two values of different sizes (say 2048 and 8 bytes) get different
hashes and stay apart in pass 0 until live_types_over is set, even though
join_plain_mem() would join them to the smaller size.  The commit message
and the comment in precision.c both say this ("Objects of two sizes stay
apart until the budget of live types is used up"), but the sentence here
leaves out the size condition.

Would something like "Values of two maps of one size are joined to mem;
values of two sizes stay apart until the budget is used up." be more
accurate?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47192680468
--===============4155551134523468606==--
