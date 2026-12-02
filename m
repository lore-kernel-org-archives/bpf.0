Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796250056;
	b=vbTUntH0a70FE7ex6uNGJnFia8p+P5G/ws91kWHJu7bRsHBhF93Mp8SLk4lO1ZNrJI+4
	 Pw1rlbQsAlC3RCZm3FEX7Ezfwhl4hvts9dtIZeNmzv7P41hkUfHdOv2y8geIaSsP4qboZ
	 NHRlGaPJKyHw2CzeP+tDGEuZkoAY50jiX00VMT80S5bpit800+4aXvNo9sWZsQILpVxOi
	 MF4VDah6c+8glG9lLwoZ+2lkGg1naG1R4zKaXpi7dX1rFqmR71z5p5dpWLuko/G7gkaY6
	 fIjm22n5UNcW/aU+fhrnd1Vg4wXTNHxoAN2e3y/TfA9Y3EGsgOP2cfOnxe6dPrTOBmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796250056;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=wxiMNWmGaaKXIAWMJa1oZqrzQQrJeVGULPTwRH0NzC0=;
	b=GSnAb4OOxjCzmlKEYuvDzf5wyyCoZOtEUAufGhZk4zuHKrk/UpnOiHnOB83yTVOwrECg
	 DRn+YjLwUDAJK7WOH9hauA0fBB6QuC8+4ri9nIs4T9ZXXBzbH/TuymcCSljy6A3kwvRLG
	 nQpl93c2rkQWUw7PTYfrN76yTo6FNts0ZMZAc8TeIKiZ10kHktDvRpAFtNCONzLxu7tA8
	 tXCwmKwzU9jBO22QbqbqB9OMPPjARRqMVaXwqMf+XY+XO2ThbzJODsrkV//d79Al7tLwq
	 pw8nQdJ4Fb2wsHOJeog+6KxmJzUD+BcSnrqtqnAMzcaS5gXTqOKCUcJ1DFYpRWWUbEA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UGM+KUo5;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BF351606A322
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 22:20:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UGM+KUo5
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 271731F000C1;
	Wed,  2 Dec 2026 22:20:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796250056;
	bh=wxiMNWmGaaKXIAWMJa1oZqrzQQrJeVGULPTwRH0NzC0=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=UGM+KUo5H8LsIcIKrBGY890XVgmnZWXr8urJFQwrx5KUF6kN7mRO6krVh54lFQzSr
	 fgNTYd6pgh3kDlryub8n/IMxmkEb5vKj7SOPeOiQtwqRPSpbe71KIvRC/SoBZpbHGa
	 jYrPvyrxNinYKiBXAhSlilh0pR2HFtWukHiocFLaRnETJs3E1JXjPSPIdUJCK/+2bo
	 6k2gnD5hDKFw6LA0RKzTliu28r6AqjqCnsPHpFi3lF0nLq43/yKXirfdOQrAYzsgsq
	 12EeHb8ctVkw0+CwLOmyWNl6puqDlX1ti8HBuc+Hpf+jzcFN/qa61/yL8GNSsaXXJU
	 u/0oRx55pvh1A==
Content-Type: multipart/mixed; boundary="===============2695878024110601382=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <729d9b9e0053dd47890a8de0e76b544071c626243abc619b7ca0004f969b75fb@mail.kernel.org>
In-Reply-To: <20261202212743.647706-2-alexei.starovoitov@gmail.com>
References: <20261202212743.647706-2-alexei.starovoitov@gmail.com>
Subject: Re: [PATCH v2 bpf-next 1/7] bpf: Prepare for many main programs in one load
From: bot+bpf-ci@kernel.org
To: alexei.starovoitov@gmail.com,bpf@vger.kernel.org
Cc: daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  2 Dec 2026 22:20:55 +0000 (UTC)

--===============2695878024110601382==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Prepare for many main programs in one load

TL;DR: Comments in struct bpf_prog_aux refer to enter_main() and
finish_entry(), which only exist in the next patch. Can they be reworded or
moved so this commit stands alone? Comment-only issue.

> diff --git a/include/linux/bpf.h b/include/linux/bpf.h
> --- a/include/linux/bpf.h
> +++ b/include/linux/bpf.h

[ ... ]

> @@ -1913,25 +1914,54 @@ struct bpf_prog_aux {
[ ... ]
> +	u32 subprog_start;
> +	/*
> +	 * Up to recursion_detected: where the prog is attached, all that check_attach_btf_id()
> +	 * writes for types that can have entries. Each entry has its own, see enter_main().
> +	 */
>  	u32 attach_btf_id; /* in-kernel BTF type id to attach to */
[ ... ]
> +	/*
> +	 * Up to cgroup_storage: what the verifier has found in the insns, for those who attach
> +	 * and run the prog. An entry gets it from its owner, see finish_entry().
> +	 */
> +	u32 max_ctx_offset;

These two comments refer to enter_main() and finish_entry(), and to the
notion of "entries".  Neither function exists at this commit:

  git grep 'enter_main\|finish_entry' aeaa4ea2846f -- kernel include

finds only these two comment lines.  Both functions are added by the next
commit in the series, "bpf: Check many main programs in one set of insns".

Can the comments be written in terms of what this commit does, or can the
grouping explanation move to the commit that adds the code relying on it, so
that this commit can be read or bisected on its own?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46979206999
--===============2695878024110601382==--
