Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796859718;
	b=LP7RH33Uy8V7tx/ETqCCmMfK65x9tYOYNPOydwnl33Mvg7mQejm7QzN/YQ9baPaWG3eD
	 tEKPZQ7QRac2sIzwNRi4HXAwwjUgI+vES3nPQvkM8myJoFkzzPkt9ph7gMpeaBDpW4wYC
	 DYHKKUqBJbV7F7W4bzh5JRFHU8OU8IfujWcWiPHyW2AOuLZjqTG7fbr0uhpdsjVRpq01K
	 UuIPyBZdGf0vEDekmpovPOqS3Tgck+flzhXDJ2u8g/uBDutbDlhLK2Q1vC1PB0VMqFwb8
	 /Az41HeboPNNEADbaBAoV8Hoxb4vCpEvHKyWpDtXHpaJ2xAYkVwFvkQPpBSf1mYUDoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796859718;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=pQKrDtsdbyGpNCCDhbABF2iDVHTs2R97GYIBjkKyCdA=;
	b=mGlboR4hulpMNPr3SlSWqAZ8hz9sC9/gbnv5u7+RdzlKuWyR8zbBDsrkqAbX/BJ2MJcP
	 voMyVjn28klnr/sX/nuDbZYZwHEv/T/bmrzX9EEZWKelX+O9EZmH94OWDocwiP+KJO5tq
	 8i1cpYEMwG56crkjzydm64rEcS6XGoARde6TAb5iZ0awrO0zHYxL7DEPQvaZHa448zRe+
	 JhSVJ+/FQr73QlexsMehpQJX6WSVD+JDWsbJfK2sq/akAmxpeKNRxsQ3qbSEpJrhKwQ6f
	 hnVNzWkej5vq1MyPUgBccIzMlgtniOnkJTkSpkgrsMFwLUXY3xKyujpdm8hr600oMYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ix7qAT72;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 54044606A31D;
	Wed,  9 Dec 2026 23:41:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ix7qAT72
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 839271F00A07;
	Wed,  9 Dec 2026 23:41:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796859717;
	bh=pQKrDtsdbyGpNCCDhbABF2iDVHTs2R97GYIBjkKyCdA=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=ix7qAT72AffyvuFwgQ2O2a43kp03G7XrbuYJfPohu4sEsZrl7EvhWTRh2p++lyr4L
	 xNL3PhdY2HW1TKHh+LsGgbKarT8EuNtkfcDrSRxC2kiqd+kd19YTPOSyJfiShWJu8Y
	 7KfXq2Qk/nRr5+gMqdcoWSRP0kZqNrFre7brfxzRRXE95T32c9saNCP70JeBWJFE3y
	 nEEeTOmAl1DW+emIqADOQ6kju4FAETEtoocOV18azcFHEhS8mDr8udoBY+jnv1Enx1
	 OmUDb4f3k+i9rC7PBcJgjt6ZcNjFkCMXGdwHTp/JIPGrNP4M8XOJFOBWKfm+p4AHNp
	 JW1Hak4JELcvQ==
Content-Type: multipart/mixed; boundary="===============6897185756730243761=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <3f1b05e2bc2a24575909b5671deafc2545ce8c8569e9340c1045ed9652a460d6@mail.kernel.org>
In-Reply-To: <20261209230556.3989384-1-weihsu@google.com>
References: <20261209230556.3989384-1-weihsu@google.com>
Subject: Re: [PATCH bpf v2] bpf, btf: allow pointer-sized ctx loads for bpf_iter on 32-bit kernels
From: bot+bpf-ci@kernel.org
To: weihsu@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com
Cc: martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,bpf@vger.kernel.org,linux-kernel@vger.kernel.org,weihsu@google.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed,  9 Dec 2026 23:41:57 +0000 (UTC)

--===============6897185756730243761==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, btf: allow pointer-sized ctx loads for bpf_iter on 32-bit kernels

TL;DR: Commit message only: it says btf_struct_walk() validates against
btf->ptr_sz, but the kernel's struct btf has no such field (that is libbpf's);
suggests saying sizeof(void *) instead.

>     bpf, btf: allow pointer-sized ctx loads for bpf_iter on 32-bit kernels
>
>     BPF iterator context structs (struct bpf_iter__*) wrap pointer fields with
>     __bpf_md_ptr(), an 8-byte-aligned union placing the native pointer at
>     offset 0. When a 64-bit CO-RE BPF iterator program is relocated against a
>     32-bit kernel's vmlinux BTF (ptr_sz == 4), libbpf rewrites context pointer
>     loads from 8 bytes (BPF_DW) to 4 bytes (BPF_W).
>
>     btf_ctx_access() currently rejects any pointer-argument load whose size is
>     not sizeof(u64), failing with "func 'bpf_iter_dmabuf' size 4 must be 8" on
>     32-bit kernels even though btf_struct_walk() already validates against
>     btf->ptr_sz and BPF_LDX_MEM(BPF_W) zero-extends cleanly into the 64-bit
>     BPF register.
>
>     Permit sizeof(void *) non-sign-extending loads for BPF_PROG_TYPE_TRACING /
>     BPF_TRACE_ITER pointer arguments in btf_ctx_access(), leaving 64-bit
>     kernels, BPF_PROG_TYPE_STRUCT_OPS, and all non-iterator program types
>     unchanged.
>
>     Verified on 32-bit ARM (armv7l) running both iter/dmabuf and iter/bpf_map
>     BPF iterator programs.
>
>     Fixes: 659b9ba7cb2d ("bpf: Check size for BTF-based ctx access of pointer members")
>     Signed-off-by: Wei-chung Hsu <weihsu@google.com>

The commit message says btf_struct_walk() "already validates against
btf->ptr_sz".  Is that the right field?

The kernel's struct btf has no ptr_sz member; that is a libbpf field.
btf_struct_walk() compares the access size against msize, which comes
from __btf_resolve_size() and uses the kernel's compile-time pointer
size:

    case BTF_KIND_PTR:
        size = sizeof(void *);
        goto resolved;

and then:

    if (msize != size || off != moff) {
        bpf_log(log, "cannot access ptr member %s with moff %u in struct %s with off %u size %u\n", ...);

The point of the message holds, since struct-member pointer loads are
already checked against the native pointer size.

Could the message say sizeof(void *) (the native pointer size) instead
of btf->ptr_sz, so a reader does not look for a field the kernel does
not have?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/48429518180
--===============6897185756730243761==--
