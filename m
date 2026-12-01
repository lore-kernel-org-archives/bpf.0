Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796102744;
	b=ecW1sR0OlyEC5HG+yOJf6ir8i5LMJYWxqlqztmGcTWRNKdWJ24y07THiXo4YKzYzA3NF
	 88EndrnOAjqjsfZIVpwK9cctgalCGT9Tcdp8UIEU1lx8g9R45xj7ysY/v30RhLeY80izI
	 ZXgEGcDW+uPr4YApgrpXAY6kjQK3D9ADZldRzyDQHF/aktvKoJHWwY7hRbh2fHj4+z4sw
	 jho+nhhRZfDyoZ7eYQtaGnP5NCjJxpUZ5ZkEjVKKL0ur53NTHbYlBKJ+nKruJsHWxg722
	 wWB7ZN/u3+TTR3CXhA4TWhNt0TetjK1KPqLWtXtKaKNCCcjAaD+LnBhE08QhRRKn/Uw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796102744;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=fEiGvY4AaQQuFpcrJ5gpKIolfnYAlLnbRrhPji/AMjc=;
	b=JcCq4PL2IFrfkBngeQe7X0DtV6vt7WJjc5mxCKYdnprWcAVLbigQwdcVqO7dSMt5i/0s
	 09ZLf39bcFbDDboXKu1B9kmioYNZhOBKNmuc6fALWyxbeeLYII2E9FPWCC2RC6eiRYuAh
	 k7Es6kuED1ihZrg7ePt3awEXtG6qqbtYF7QlCcy4af+grXZ2bceAFFkg/cm7KurbQ/cGV
	 +islJh8va+j89AiWOnN02QimVpkC9AvNOP4Znq92GlWWFiX22BoJUcTM/qPIRN3yKFuwx
	 VENtIC2qCeRZRl8yqOK4cLYlED6RNVcGL95zO8m4H4ngnQhmeWFPkOHk16zjrEFNnjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtC2Hrvx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E283D606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 05:25:43 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=mtC2Hrvx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 356661F000C1;
	Tue,  1 Dec 2026 05:25:42 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796102743;
	bh=fEiGvY4AaQQuFpcrJ5gpKIolfnYAlLnbRrhPji/AMjc=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=mtC2Hrvxf/InmFdO8NTp7NtAHfiFsy/cj4zOrum3pO3Sdj6RelOg57BqFWd517HdP
	 iOQcBu3HdjUEKvAWNumn5lCIkUmW9Jt2ARFHBMJ0FSGP4ExE/2DsJ9tdu2ju52Lc7w
	 bX7FbucqylNvM6RAm1nvGwKiSIrKrRTejlT1HU05tKl/6hziNflN9fHEb2p1RSPuPZ
	 N/Ja1ynvu2QF3pQ7GieNLGfdb4w9OhJheJPw8lUJ4PWkDJs4EKLdtTcVOAllGB4sfJ
	 OI8PJ4VWt7qvgivnDJ6wOi2QKq0OwSsTO3x4klF3eQGiDVBxqat1klKKc9MKTCmoH9
	 yINS0GIbaRTpw==
Content-Type: multipart/mixed; boundary="===============0313057738562721191=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <f4ea6e82aa45bc09a1d55c7c0188f0741733bec1ec080654985b56eea39a1d62@mail.kernel.org>
In-Reply-To: <cb007f163bf69529d824f96a66358f60e2e309d2.1796099738.git.memxor@gmail.com>
References: <cb007f163bf69529d824f96a66358f60e2e309d2.1796099738.git.memxor@gmail.com>
Subject: Re: [PATCH bpf-next v1 71/73] bpf: Let a struct_ops say what a cancelled program returns
From: bot+bpf-ci@kernel.org
To: memxor@gmail.com,bpf@vger.kernel.org
Cc: ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,eddyz87@gmail.com,emil@etsalapatis.com,ihor.solodrai@linux.dev,kkd@meta.com,kernel-team@meta.com,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Tue,  1 Dec 2026 05:25:42 +0000 (UTC)

--===============0313057738562721191==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf: Let a struct_ops say what a cancelled program returns

TL;DR: Commit message claim that a cancelled hid_bpf program returning 0
behaves as without a program looks inaccurate: hid-core may get a
half-rewritten descriptor or event. Fix the changelog, or return a negative
errno for hid_bpf?

> bpf: Let a struct_ops say what a cancelled program returns
>
> Currently a cancelled struct_ops program returns 0, or NULL for a pointer.
> The verifier chooses the value by the program type, and all struct_ops
> programs have one type. What 0 means is up to the member. For
> Qdisc_ops::enqueue() it is NET_XMIT_SUCCESS, so the sender is told that
> the packet is on its way. A cancelled enqueue() did not queue the packet,
> and its landing pad frees the packet if the program still holds it.
> Add a callback, ->cancelled_retval(), to struct bpf_struct_ops. The
> verifier calls it at load time with the program, and the callback returns
> the value for the member that the program is attached to, or 0. The value
> becomes a constant in the program, so it must depend on nothing but the
> member.
> The verifier does not run check_return_code() on the value. So it asks
> only about a member that returns an integer, for which every value is
> accepted. A member that returns nothing or a pointer keeps 0, and so does
> a struct_ops without the callback.
> Implement the callback for bpf_qdisc:
>   enqueue()   NET_XMIT_DROP
>   init()      -ECANCELED. With 0, qdisc_create() would attach a qdisc
>               whose init() was cancelled halfway. With the error it calls
>               destroy() and frees the qdisc, as for any init() that fails.
> The other struct_ops in the tree keep 0 for every member:
> - For hid_bpf, 0 lets hid-core handle the event or the request as it does
>   without a program.
> - bpf_tcp_ops, smc_hs_ctrl and io_uring have no member that returns an
>   errno.
> [ ... ]

The commit message says that for hid_bpf, 0 lets hid-core handle the event
or the request as it does without a program. Is that accurate for
hid_bpf_ops::hid_rdesc_fixup()?

call_hid_bpf_rdesc_fixup() in drivers/hid/bpf/hid_bpf_dispatch.c copies the
descriptor into ctx_kern.data, which the program rewrites in place, and then
does:

    ret = hdev->bpf.rdesc_ops->hid_rdesc_fixup(&ctx_kern.ctx);
    if (ret < 0)
        goto ignore_bpf;
    ...
    return krealloc(ctx_kern.data, *size, GFP_KERNEL);
  ignore_bpf:
    kfree(ctx_kern.data);
    return rdesc;

If a cancelled rdesc_fixup returns 0, for example from a bpf_for() loop that
ran out of time halfway through rewriting the buffer, hid-core receives the
half-rewritten copy as the report descriptor.

A negative value such as -ECANCELED would take the ignore_bpf path and keep
the original descriptor, which is what happens without a program. This is
the same kind of case that this patch fixes for Qdisc_ops::init().

hid_device_event() looks similar: with 0, hid-core processes the program's
partly modified copy of the event (ctx_kern.data) rather than the original
data.

This patch does not change hid behaviour, and no later commit in the series
adds a hid_bpf callback. Could the changelog state this correctly?
Alternatively, should hid_bpf return a negative errno from a cancelled
hid_rdesc_fixup()?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/46579809730
--===============0313057738562721191==--
