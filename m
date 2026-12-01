Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102772;
	b=rHp576AN5Bp+heSEM9s4gwCbAmI4Jwn0NVBesKR22VhRcT+xyjWEnHyhxz5JcWLYOw6f
	 x/3gfC9eylWLW940Bx8+DC7E2wiNM1MrX5MMtkvtWJ3VfidYB5z6oAFzboKuH6rrWInK7
	 bxrOXnXpXLiDxluI5NdcRfpgTRKg33VlQCx4vThIvNI2cLRt+rGdXv7ptwetMBk1zZkxP
	 xaBH/6AYfpDR6wUx/KfJVAY3Rj9XPfRmwkSvg0NS2FGvk+5qRf93VIwHdDOmYMfAmWaqb
	 TIKmjT51shIm9FX65QuhCLA4lMWvDccU9dDQVEda/eM6LAJNitnQCr/zYNDvsQxkYSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102772;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=6mlETx9X90iC+US+uXHU0uhLRbaO5VjbAeG3U0X8nRc=;
	b=Aum74GrfyIqpFqXfibns9/ah9Mw9Pw2SY37s1H7lYejiPG5JA0nbtzlwoAXgMPZh45/4
	 HmnV1ifAzoSXaXqgfaXH6DuI1I4jQ+P+Vu7xbwbX1PBmwMHt24rWX0fGkn6Cm4YsL3516
	 Q0PhEjiU7VDM3gnV1uQtQZVNQyc+jwx7s3G4dwOYxRVBl84caQa5sz/3fXNvwCpRlVHJf
	 iuHN8sDGFdQhFyNjA8MegKeEAKvdHLrMmVC4KG9tEP7jIqloL/LcjRUxEX2mUakORdXTN
	 fo50dnFFGxdlQV9fuY/JtORBT+FMhce6HqiSkh+VLegF4rDfRjeV739C9XIpx387FJA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9Rwa0ck;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6BAD0606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:26:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=J9Rwa0ck
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CCB2A1F00897;
	Tue,  1 Dec 2026 05:26:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102772;
	bh=6mlETx9X90iC+US+uXHU0uhLRbaO5VjbAeG3U0X8nRc=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=J9Rwa0ckGPh+RZn89Cdjz0IMBIDlS5V2lkkPDtGNYJbxEGQejmcTB7YuPw/bnBiwh
	 NA8i2GD4vc+bkf2LFHkkGg+KNjStNDOwUwSWhfg7eRkKaHqRt/1CdCZGKxfF0XjO6r
	 97fyxI781XoJd/q/LeMLVxb1LPTFptfxyv1oj80MazdhWJc1Zt49P6CAzEsJTz8w0g
	 0f126iIimvotLFnTX0FXEFRuGjjl+mPMsmXGaVEltjiVNOXJXFZ1MGgxRS25U2aqH9
	 dIKhVg/n5xf5TiUBrRCTLN6mVRsy+4QeApPKNG69hIadgL7zPUw4gQgXrjmSfD1leJ
	 3y3E7nMhH1spg==
Content-Type: multipart/mixed; boundary="===============0618530129156766541=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <adc9a969e2898a68b416fd7a6da6faca610932e7706ebbdff1f2ebb054144b76@mail.kernel.org>
In-Reply-To: <180df8546fd4e33593235d9d7b327b34ed251768.1796099738.git.memxor@gmail.com>
References: <180df8546fd4e33593235d9d7b327b34ed251768.1796099738.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 69/73] bpf: Tell struct_ops when a program was cancelled
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:26:10 +0000 (UTC)

--===============0618530129156766541==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Tell struct_ops when a program was cancelled

TL;DR:
- The ->cancelled() doc may be inaccurate: with an exception callback, program
  code chooses the returned value after the call, which could mislead
  struct_ops authors
- Commit message example names st_ops->unwound(), not ->cancelled() (nit)

>     bpf: Tell struct_ops when a program was cancelled
>
>     [ ... ]
>     Add a callback, ->cancelled(), to struct bpf_struct_ops. In a program of a
>     struct_ops that sets it, the landing pad that returns to the kernel calls
>     it after all frames have released what they held:
>
>       pad: r1 = r6
>            call bpf_task_release
>       +    r1 = prog->aux
>       +    call bpf_prog_report_cancelled    <- calls st_ops->unwound(prog)
>            r0 = 0
>            exit

This isn't a bug, but the example says bpf_prog_report_cancelled() "calls
st_ops->unwound(prog)".  The patch adds no ->unwound() member, and
bpf_prog_report_cancelled() calls aux->st_ops->cancelled(aux->prog).  Should
this read st_ops->cancelled(prog), to match the "->cancelled()" name used
elsewhere in the message?

> diff --git a/include/linux/bpf.h b/include/linux/bpf.h
> --- a/include/linux/bpf.h
> +++ b/include/linux/bpf.h

[ ... ]

> @@ -2297,6 +2297,18 @@ struct btf_member;
> + * @cancelled: A callback that is invoked when an invocation of a program of
> + *	       this struct_ops, an op or an async callback of one, was unwound
> + *	       up to the kernel, before the invocation returns. No path of the
> + *	       program chose what it returns then: it is 0, NULL for a pointer,
> + *	       or what bpf_throw() was passed. A struct_ops that cannot take

Is this description of the return value accurate when the program has an
exception callback?

In the main program, bpf_pad_insns() emits the call of
bpf_prog_report_cancelled(), and emit_pad() then appends the call of the
exception callback:

    n += bpf_pad_insns(env, plan, s, buf + n, aux + n);
    if (!s && cb) {
        ...
        buf[n++] = BPF_CALL_REL(0);    /* call exception_cb */

The op then returns the exception callback's R0.  For a struct_ops member
returning an integer, check_return_code() accepts any value from it, and the
comment of bpf_cancelled_retval() says "If the program has an exception
callback, the callback gets the value and chooses what the program returns."

So ->cancelled() can be called for an invocation whose result is chosen by
program code after the callback ran.  The same applies to the BPF_SITE_CALL
pad of the main program, which pad_reports() also reports: with bpf_throw()
in the program, the pad returns the R0 that the callee chose.

A struct_ops that relies on this text to treat the result of the op as
meaningless could be wrong.  Could the doc mention that the exception
callback, which runs after ->cancelled(), chooses the returned value?  The
rewrite of this text later in the series (9fda643a105f, "bpf: Let a
struct_ops say what a cancelled program returns") still does not cover the
exception callback case.


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============0618530129156766541==--
