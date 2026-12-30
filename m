Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798606520;
	b=weMuT0VmSFQLyyJ8/BekLnADyW631RrRnsgfGEWTvcIBPGvHpyGEWsoaSYh0G1MZ1UPP
	 kCwULfZbybiaZBskSBuAst/+t3deITRtmXGL53y0pqNxECJ8qWNmwDWFB1VSeYPEErdAP
	 CfuS+LtpAuSZjG4Nz3NFxpDM9opsr/Q1/FEy+5dGoIehaLxMUZmUhllCibkfNJ8w4Uzv5
	 usJ5As8/h5Kbzj3DCqQ3J69yv1+B+yuQPxA/jiyr+z+LHBeXFtrLkqnoa+aMqybmyO/vc
	 Wj26fWLKX5u0efQjILtehLWoTFxHnKjPGANyA0P3j2SSVsnxKJlmA8OK4bt5rI+vF9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798606520;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=maoJ88t4PBdpvMn246A1nkww6GrN2DRfPo427WRIeKI=;
	b=McWN0Ikio906uJNkZQczY3BjhA6FSWn13nzh5ZUXWhcuJfkA5A/F9d91RPge207v1g2Y
	 vQeTY9afA8xmT2iWvuD1lCn+98BJdaClKQci2vtgsDg+X2loJfQFaARNqvRRBxnl9VDrY
	 Qx+D5E8GFk0rQmvjbXmW1jajRvScS5G00sMbTOGBcmd92yZMMihUp2+We2YJiLOptCLPj
	 qfUxdRU6V65jWiBy8e8m6tTVEGXT2/IfSdHTvjtcqJ3SZjRYU/iEwuDP+yJYYm41LbR0+
	 i2XzlBCMTXrPh1lJ2MlwHHCUvd+mTcSyREjE5NIjewQlDOu+EEiBVHVcfV4VBflw19Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YhMK7jvK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E6AFB606A31F;
	Wed, 30 Dec 2026 04:55:19 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YhMK7jvK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 2B93B1F000D9;
	Wed, 30 Dec 2026 04:55:17 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798606519;
	bh=maoJ88t4PBdpvMn246A1nkww6GrN2DRfPo427WRIeKI=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=YhMK7jvK7YnoUqwpTfX82SW4fu8ueBJJ1iY4IbIW80ndsMVJU2fgfpa43KY+bmph3
	 2TfF7jROzV8YLVITBT1CdrjTWcwpDJ+juDC/qnjJGj0bxaQ2Dd3VOJTqV2+5RDkOBa
	 SKAn0lAtur6VvrTZjUrFVz/diwgeCQCVP+4nymorWwb1YzPaYanEFRVoJQAK31HBMe
	 Xtz5p+83kNBxcA2GhQ5074df52NBAbuGncbE61O9OaaBVFHIFqPQ/fvAkXwB8iGkG9
	 e7JmQfVJXUKvPh7JgXX78F6P74dfI3+ayEiruCE/CdLnbbbToPI2qWqqm3CAQn9dOE
	 gUte1QqShzgcQ==
Content-Type: multipart/mixed; boundary="===============2992256716996430120=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <0012390311fa4445c7de0beabea8b4d267819fbb483640603ae45b5a865dce12@mail.kernel.org>
In-Reply-To: <20261230040459.1171-2-augustocesarperin@gmail.com>
References: <20261230040459.1171-2-augustocesarperin@gmail.com>
Subject: Re: [PATCH bpf 1/2] bpf: Use smax for the largest offset of a memory access
From: bot+bpf-ci@kernel.org
To: augustocesarperin@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,eddyz87@gmail.com,memxor@gmail.com,daniel@iogearbox.net,andrii@kernel.org,martin.lau@linux.dev,john.fastabend@gmail.com,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,shuah@kernel.org,linux-kselftest@vger.kernel.org,priya13swarn@gmail.com,augustocesarperin@gmail.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 30 Dec 2026 04:55:17 +0000 (UTC)

--===============2992256716996430120==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Use smax for the largest offset of a memory access

TL;DR: Nit only: two comments in adjust_ptr_min_max_vals() still describe the
packet range in terms of umax, though check_packet_access() now uses smax. The
code itself looks fine.

> diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
> --- a/kernel/bpf/verifier.c
> +++ b/kernel/bpf/verifier.c

[ ... ]

> @@ -5351,14 +5351,14 @@ static int check_packet_access(struct bpf_verifier_env *env, struct bpf_reg_stat
>  		return err;
>
>  	/* __check_mem_access has made sure "off + size - 1" is within u16.
> -	 * reg_umax(reg) can't be bigger than MAX_PACKET_OFF which is 0xffff,
> +	 * reg_smax(reg) can't be bigger than MAX_PACKET_OFF which is 0xffff,
>  	 * otherwise find_good_pkt_pointers would have refused to set range info
>  	 * that __check_mem_access would have rejected this pkt access.
> -	 * Therefore, "off + reg_umax(reg) + size - 1" won't overflow u32.
> +	 * Therefore, "off + reg_smax(reg) + size - 1" won't overflow u32.
>  	 */
>  	env->prog->aux->max_pkt_offset =
>  		max_t(u32, env->prog->aux->max_pkt_offset,
> -		      off + reg_umax(reg) + size - 1);
> +		      off + reg_smax(reg) + size - 1);
>
>  	return 0;
>  }

This isn't a bug, but check_packet_access() now checks the packet range
against smax, and two comments in adjust_ptr_min_max_vals() still describe
it in terms of umax.

The first one:

	/*
	 * The range is what umax of the pointer may get to, see
	 * check_packet_access(). umax of the addend was added to it
	 * and the pointer moved by that much at most, so the range
	 * holds. ...

and the one before the reg_bounds_sync() choice:

	A packet pointer that keeps its id or range is checked against a
	range set from the checked pointer's umax, so var_off must not
	tighten its umax

The code looks fine, since the clear condition
"!known && (smin_val < 0 || reg_umax(dst_reg) >= dst_reg->range)" is
conservative and umax equals smax when smin is not negative.

Should these two comments be updated in this patch to describe the range
in terms of smax, as pkt_bytes_left() and bpf_trim_pkt_range() already do?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/52678122417
--===============2992256716996430120==--
