Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796875366;
	b=cvI6Opo/3UlJlRbV2TQMhB0o7sNHXgo2jQdWVkbAXKFlmQ2K2eZ5u3j9AZPQNM+6cFY2
	 8jkuqykhlRydtUMbBcUWYrZIEMfF4lcKzKom43krHHoUC28aUe1RPM0I8iqksAdkaZ8Lc
	 QucC+oOS+OWWBAaNGMI5sS62GiD4qRwDWBusrmvUZ0moJ/mdCzOq+hBA13E6exgAJJUaK
	 Nb/41JUXjPJQKjapaYHJ+oHUNtbJv4+9oMOpdSqdJY9nOPEZZNU+BO7xkCD/u+OAT8Fuk
	 f7z5ZlVyUjefnU9uBLxwATiXF5SW+TTWJY/ZmyyielZeFONf3u55fkKfIucTeuq7hHQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796875366;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=QQErZ/fNd0zs07+b4E2d/LcIUQ9wUbPUPxtgNtCfLH4=;
	b=ZYcrKm5cnGpwT5v3BgUxiOjKKlOrusKNKReVZYBEQJOEehwSd0E7tbaM7tW8/vp36ohj
	 +q/0A7CbOXlbpi2SskfewgwBE5k7ycvd5hjsSKeGSR1b5evmJQ6TfvWiVJQGSxk42q+ek
	 7kE/cyaDZxVUv1g4qu8Xsrxw9wuY7vKZRewdBTkMt4hnt0iz1ut/zI8GbEKnB5mfnBqR7
	 mquMVRIOC/ZJt7dj42rvZPSg6c2H4Z80924UavGa2qW1g1cKV1BAwyY54xn3PRiRaiOR7
	 jgRgrwsbvyyEGyy6Ql/dVXHz4wSM0d5hYAizKkgttIV0b9ZqhfcV5Fu1QbXkveYOQsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsDgKNnK;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 85823606A31A
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 04:02:46 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=bsDgKNnK
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0C0201F00936;
	Thu, 10 Dec 2026 04:02:46 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796875366;
	bh=QQErZ/fNd0zs07+b4E2d/LcIUQ9wUbPUPxtgNtCfLH4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=bsDgKNnK5422nJCtiNsqsOo1Jt2gqYdO72tj0Vuyrdm1ssNKdIMR6ygK4kRiXGYCw
	 jPpYIWdWo/P04kh8tUk8Z/nONTBbvWxKGNizWNkqq2UQJV+IrqS4pycP88Bj2Mt3Yy
	 bXX9jOK6eyE2gDxcwUUnA6uxdHuyGohm5VpugVUeBlzrlyqJbTJD44gepiqBvrFsn3
	 fSGNvvgXXXsfo+dUQRe3KwY0K/qcZFI0AKfLln28pSjSlJqHBCzHSfjGe+X2eNQIHi
	 DD/U+bM2YtWX6kqM9wmoDw77CM+7MeW4IQnlw15fO8J+otzSqPWc6shBh1fvnphWMc
	 u/EW2UqEe0puQ==
Message-ID: <sashiko-outbox-260127@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2] bpf: Do not trust arguments of
 post-callback tracepoints
Reply-To: sashiko-reviews@lists.linux.dev
To: "Sanghyun Park" <sanghyun.park.cnu@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261210034842.2983439-2-sanghyun.park.cnu@gmail.com>
References: <20261210034842.2983439-2-sanghyun.park.cnu@gmail.com>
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
Date: Thu, 10 Dec 2026 04:02:45 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpf: Fixes trailer cites trace_qdisc_enqueue commit instead of
  BPF commit
--

commit a6e64f9b26a184141c5240e406bb1146a3e38f24
Author: Sanghyun Park <sanghyun.park.cnu@gmail.com>

> bpf: Do not trust arguments of post-callback tracepoints
>
> Some tracepoints fire after a callback which may free one of their pointer
> arguments. qdisc_enqueue and net_dev_xmit expose an skb after the qdisc or
> driver callback; workqueue_execute_end, timer_expire_exit, and
> hrtimer_expire_exit likewise expose work and timer objects after their
> callbacks. Their normal probes only record addresses, but tp_btf programs
> receive trusted typed pointers.
>
> For qdisc_enqueue, CAKE consumes the original skb when it splits a GSO
> packet, and a BPF qdisc can free it before returning success. A tracing
> program can then pass the freed skb to bpf_dynptr_from_skb(), which reads
> skb->len.
>
> Mark these arguments untrusted. The verifier blocks calls that require a
> trusted pointer, turns direct field reads into probed loads, and marks
> pointers read from the argument untrusted. This uses the raw_tp_null_args
> 0x4 bit added by commit 2c517088d2ef ("bpf: Do not trust the neighbour of
> tp_btf/neigh_create"), which is also required for backports.
>
> Fixes: 70713dddf3d2 ("net_sched: introduce tracepoint trace_qdisc_enqueue=
()")
> Signed-off-by: Sanghyun Park <sanghyun.park.cnu@gmail.com>

[Severity: Low]
Should the Fixes tag cite 838a10bd2ebf ("bpf: Augment raw_tp arguments
with PTR_MAYBE_NULL") or 3f00c5239344 ("bpf: Allow trusted pointers to
be passed to KF_TRUSTED_ARGS kfuncs") instead of 70713dddf3d2
("net_sched: introduce tracepoint trace_qdisc_enqueue()")?

70713dddf3d2 ("net_sched: introduce tracepoint trace_qdisc_enqueue()")
only records the skb address and predates PTR_TRUSTED and
raw_tp_null_args[], and the other four tracepoints predate it as well.

Pointing Fixes at that 2021 networking commit directs automated stable
backporting to kernels that lack the BPF infrastructure this patch
updates.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210034842.2983=
439-2-sanghyun.park.cnu@gmail.com?part=3D1
