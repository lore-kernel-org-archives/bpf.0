Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798206988;
	b=BnujYoXMu+lCBrcpJubNWcouvKFJ5r91Ydk4fRmtZjBh98zIdskasmPo6SuyP9I0fD6a
	 EmgnGXqQL54+NA01NZeD2HKZ+NgGI8eloWFm++rZeCEM9RMNa3nSS24D0f3FfqO1b3XdA
	 yUUPcrNY5B8ey158SDtGLR9SfF9Cb/tt9FW+D5j1xg9UNXllb424UsujIVNy/eqhHdSyj
	 YplYl2Z6RIp6tZ1oEd2B2OyRXggXCa/ohRdNLnyMh7D6VcZTRP6Wqs7YRGndmIw2Hns+5
	 5evY1k9+5OJg7J0LcG0SiQS4Rx3yhGRxiqNbyi/GYXNjQp+uxm7/N1gOkSJVMHi/dJw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798206988;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=NQyGcV9Wa8+xDNHUD73cuZuxZQ/e4oAMJP+ReHmlUCc=;
	b=iEEzxRDCr3Up3QAm2ousNsN1nlg+WItG4dQZKhfdfQp7UtxZ+WlXIELVjCr7EQVi3jvj
	 6Vm+h2xO+z3O6uZj0ZFdrYDFYnZ8O2jum4PBSMAYCTQi48W0zMcQO5kJerdVV1Vv3ySL4
	 TZTIm4mLHlKbptUgtLiMVJSgCGvYD8/jYkRAISjLAUNka2lTkUL2wVpGIfP49iv68qe1T
	 mgAXWkw9xaZIgR7bLSo7/1aJ7OK+devsBLs6MxbUqzZC8bDYuIS1USBnVsP8I261L34VP
	 271uY14WecHCZyYJa0poz1O7Hv+Yua4CL16zu//T4oEVQ39EQhkaHuYwUMC2W+AKmww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRWaW0QJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A0407606A321;
	Fri, 25 Dec 2026 13:56:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=IRWaW0QJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 26D111F000D9;
	Fri, 25 Dec 2026 13:56:26 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798206988;
	bh=NQyGcV9Wa8+xDNHUD73cuZuxZQ/e4oAMJP+ReHmlUCc=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=IRWaW0QJQt6IiUO7rvyPY3kfoXCBFA/YdR6MLRcpx0fPqEa17Fx1YvORxfHb1YgRM
	 uK63/prdqxpEnmKfSxKhduMCYeR7o2okTgsQWp8CD/rwjlJa2Edl8LNj6nEkqVS/E1
	 AYB1wPnInnEjB1JLTUSlDkaJqARyfT170NTbmwLcDz2REKgQyh7pTJiwJGR9OeHL5R
	 STzoQnc45QGJgQ9ul0ao7Rm+jK1LQT3unnI1AMHaXGGgPJi8mmIWWFkLJs6uvYf0uS
	 wd1GwWk7PIpUH/l97UV4/irEqVOebxZ6+qlXWNt8iXCrapPb1BHJCwzqi3iPC5LeS+
	 aSt1KPj13CZGw==
Content-Type: multipart/mixed; boundary="===============3479583637838934508=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <34c10510a015be63e61da18e7a25e8a29b34c99e5d8100d83ccfa0fa859dd64d@mail.kernel.org>
In-Reply-To: <20261225130949.55536-16-sebastian@sebastiandrazsky.com>
References: <20261225130949.55536-16-sebastian@sebastiandrazsky.com>
Subject: Re: [PATCH bpf-next 15/15] bpf, docs: Describe the length of the packet in the equations
From: bot+bpf-ci@kernel.org
To: sebastian@sebastiandrazsky.com,bpf@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com,martin.lau@linux.dev,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,sebastian@sebastiandrazsky.com,linux-doc@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri, 25 Dec 2026 13:56:26 +0000 (UTC)

--===============3479583637838934508==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, docs: Describe the length of the packet in the equations

TL;DR: Docs only: the verifier.rst sentence saying that without CAP_PERFMON
only ranges count seems inaccurate, since helper call sizes may still be
bounded by equations for CAP_BPF-only programs.

> diff --git a/Documentation/bpf/verifier.rst b/Documentation/bpf/verifier.rst
> --- a/Documentation/bpf/verifier.rst
> +++ b/Documentation/bpf/verifier.rst

[ ... ]

> @@ -625,8 +644,137 @@ largest size do not have to go together::
> +it runs only if the range leaves the whole stack or the whole map value. So
> +``buf[a + b]`` can still be refused if a lock is behind ``buf``.
> +
> +Without CAP_PERFMON only the ranges count: the CPU can go on behind a jump that
> +it guessed wrong.
> +

Is this sentence accurate for call sizes?  It follows the paragraph about
max_of_sum(), which covers both the size of a call and the offset of a
pointer, but the code only applies the limit to pointer offsets and packet
proofs.

Pointer offsets are limited, since bpf_equations_refine_ptr() returns early
when !env->bypass_spec_v1.  Packet proofs are limited too, since
add_distance_equation() returns for "pkt && !env->bypass_spec_v1" and
subs_ptrs() needs ptr_off_is_tracked(), which checks bypass_spec_v1.

Call sizes have no such check:

check_mem_size_reg()
  size_at_max_offset()
    bpf_equations_max_sum()
      max_of_sum()

env->eq_env is allocated when env->bpf_capable is set (see
bpf_equation_env_init()), not only with CAP_PERFMON.  For a stack pointer,
size_at_max_offset() even forces the search with end = S64_MIN.  So a
CAP_BPF-only program can have a helper size proven by the equations and not
by the ranges:

  if (off + len > 64) return;   /* sum <= 64 */
  if (i >= len) return;         /* sym0 < 0 */
  bpf_skb_load_bytes(skb, 0, fp - 64, off + i);

The range of off + i is 0..127, while max_of_sum() finds sum + sym0 < 64.

The sentence also seems to disagree with the capability table later in the
same document, which lists "equations" under CAP_BPF and only "equations of
pointers" under "CAP_PERFMON or no mitigations".

Could the sentence be limited to what the code limits, for example "Without
CAP_PERFMON the equations do not bound the offset of a pointer or prove a
packet access"?  Otherwise, if call sizes are meant to depend on ranges only,
should a bypass_spec_v1 check be added in size_at_max_offset() or
bpf_equations_max_sum()?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/51792296267
--===============3479583637838934508==--
