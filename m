Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798563188;
	b=RpMRj0N2JWWlcZHyhlXsZAj+DpNepwgnQ65MEhmxVU8pj9oClOgAVW0cklKlqZQLrZSC
	 EfxS4M/ZGPl0m/hj8AurzguCBwBdM2nbdLidTYSJ7ErtfD4jDrOOdAVMCfGdq58lLMY54
	 6gaHcs0T2d6L4EjRCLvzgRQNGQgJ8cMay3LOGk3GKmCwxk2ZEnXvD9wDHZcht1cLvlv3y
	 kn3i0Ap3wCPNnLAkVyUrfuhcwenu6PzFCKRwHC8vTPlkg8TgHU5F86FIrQLpTa2ly3Hnf
	 mtxx6Qxzar2rFt9xxiGiWgAXo/KpiOWZokzvwI6JlSSkMe9g12GEMbcK+I4KXIjuDqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798563188;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=xDzWSlBsG9UgrTVTGFvr3eKMdMTvJAdTZVT7igu1Bl8=;
	b=HUwKN6dnQMFtlnahw5ALt15FwT33eO0oJDWOe1oXJcH0zQ74xb7WFRTcdY+A6ArQEfGJ
	 kIwzW4p6qZkzwELaqeLEJiMavEur0QqjxcAglBUcmHq1sYtVFhrjPuuEwbXdKl2u84TqQ
	 7Bc8stF+B3wdL9yDb9tm94AQnNqgHIcBPmoVP6cQxhMuvJKwl0SzwHR3Je8f7PYDhFgXJ
	 69q3EXwdRnHKMHBAQRTu6H3WCvtIT/h0fSlU9pdXIfVwGhycS4Kar8wCFEZDa0FUgfQ2b
	 c1ZeCMVG+sxAvzLIInp59IgzgxMbguo00bORrDkSfEThqV9c+bI8CHceQr5hSWcPfKw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1EsbCbx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D36EF606A31F
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 16:53:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=m1EsbCbx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 501F21F000D9;
	Tue, 29 Dec 2026 16:53:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798563188;
	bh=xDzWSlBsG9UgrTVTGFvr3eKMdMTvJAdTZVT7igu1Bl8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=m1EsbCbxIGeVC6mcXXCAbjsl1lVuT1V8WkjROhXjFZ7yiUXAb103I/1PPEkPmy4bJ
	 NlRnUPUh2Mi+8MsdSNQMAvLXgpF75ph3aZKnnurm9m8l2okwJrrzg2ZamNsCVCCYPQ
	 BwhMCLNMctzGn3+tlTKo2+4sfmbXM/HY6FSrr5QN9OuGIKlhe3093WaQUwrCKvn7Lv
	 FDs9cOQEWBmm+LWEwdsOYYbdSCcoPTZQ7W0m3wqgzeci6qK/CVdOzKFCGrQ+jOWs0f
	 rG8lwi3mZ3bF3guH+v4LMIFmU1Jpi+gttvnUEvv0d318mJUGHeUMQ9cwDY4jUKPgHR
	 Evpzl4zqmtLFA==
Message-ID: <sashiko-outbox-291856@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf] riscv, bpf: Do not count a NULL-slot tail call in
 the RV32 JIT
Reply-To: sashiko-reviews@lists.linux.dev
To: "Utku Erol" <utkuerol71@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261229164742.1027948-1-utkuerol71@gmail.com>
References: <20261229164742.1027948-1-utkuerol71@gmail.com>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 29 Dec 2026 16:53:07 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] riscv, bpf: Fixes trailer cites wrong commit instead of
  ebf7f6f0a6cd
--

commit 7076a1285796b991312c6d9e80a19f3422197719
Author: Utku Erol <utkuerol71@gmail.com>

> riscv, bpf: Do not count a NULL-slot tail call in the RV32 JIT
>
> emit_bpf_tail_call() decrements the tail call counter before it checks
> whether the target slot is populated, so a tail call to an empty slot
> still consumes one of MAX_TAIL_CALL_CNT.  The interpreter checks the
> limit first but only counts a tail call once the target program is known
> to be non-NULL (see commit 3733f4be2870 ("bpf: Do not increment
> tailcall count when prog is NULL")).
>
> As a result, after MAX_TAIL_CALL_CNT tail calls to empty slots the JIT
> refuses a subsequent valid tail call that the interpreter still runs.
>
> Check the counter without consuming it before the NULL-slot test, and
> decrement it only once the target program is known to be non-NULL, so
> the counter matches the interpreter.
>
> Fixes: 5f316b65e99f ("riscv, bpf: Add RV32G eBPF JIT")
> Signed-off-by: Utku Erol <utkuerol71@gmail.com>

[Severity: Low]
Should the Fixes: tag point to ebf7f6f0a6cd ("bpf: Change value of
MAX_TAIL_CALL_CNT from 32 to 33") instead?

In 5f316b65e99f ("riscv, bpf: Add RV32G eBPF JIT"), emit_bpf_tail_call()
decremented into RV_REG_T1 and only updated RV_REG_TCC after the NULL
check.  The in-place decrement before the NULL check was introduced by
ebf7f6f0a6cd ("bpf: Change value of MAX_TAIL_CALL_CNT from 32 to 33").

Citing the earlier commit can misdirect automated stable backports to
trees that are not affected.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229164742.1027=
948-1-utkuerol71@gmail.com?part=3D1
