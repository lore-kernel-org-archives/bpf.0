Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796872051;
	b=mMS54C0ca6cLrPIPEQpNQr6yPCpgx0OaNsUcu3sUMTzVB0mlKzRnWro1Yp05HAlagfJI
	 NrCw5R4LGSk7moJZE0pj0dOS7S3+VHa50hwYu7uCQupsV9aSZG884aAZhQX7r87DEeCUc
	 lFytmK6RnK6uADQMbXrDFXMEoLESIvkR/QVkvLelWtA8Ekr5foEWNZsZJASgNJiMgeVeU
	 zP5jjUwEmx2UaDPcaPS3w/JSahTAe9E04VS52z22J0ITSNSUZEXFzz3trtDJyZhHjR8sW
	 OiIpRjoKqOlGq62RwHGyl/7fOh/pq4rr+AisRAIcoPGKX3gf6G3jkG3YkfelkS2kxpQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796872051;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=tyhKfOQV3rw4zbcgofSoWrnj6mVVCGdCDjboGAoRqFc=;
	b=dKwEUbB1dpUoSkAhJNGh7hJAxDALw7RNrDB3TX4wLOxv4y/53eJDkK/23kvfTR0u2IE4
	 I/524AecePfdjuP+jlVCr+Yzz2R1B/EtrDUUYDUWTFvQB31yLo4jD/V4GqFuhhLLQ6GE0
	 3zkYYIo3q4iSyUzQndV4b5h7fU3ehVJCvN+TLkSVFiS2lrgpzpfoPWcWnq5hd0yuNXvUp
	 8LIKN3pWUvbrGV+VASY9cb16UwyMLW9gKgjv1fHww9ggvKtnfmA7JrIb70CCVyxNQAepi
	 AgzCmA6zJQhoKqe0P9ybpnA5cDCTOGMha6c4dw7kz5Y1VULtI/2o7fTjlk8P7EzVn6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLpWae1K;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C7ED6606A323
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 03:07:31 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=nLpWae1K
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4990D1F00A04;
	Thu, 10 Dec 2026 03:07:31 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796872051;
	bh=tyhKfOQV3rw4zbcgofSoWrnj6mVVCGdCDjboGAoRqFc=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=nLpWae1K+17J2+CDDg6fsdysSQpltO8yVoNaJseibTcWs7fHjKavUpc+6qkTDGx6O
	 A7+aE4KMvaDGDCyfXPtoznvruogJmCQuqT8/47Ec2ydlwJ8xUuwvezuSMDCN9FWE7w
	 SuE3tvcwLzidFPRtsYPWbrb3TvoyKgOBnFXH3FPnK7uQjwgJwnpmsuy5P3xOxvsCHv
	 77d5BFhP9IJLE4TyhTnM8sW4wlf5//sqJ/6fSzBtmnXRiFkTckg0BTkTLP+xH5BQDq
	 cV4qeDZ3G94AugjJjkTSok6ZSIzUW9URwJ58H0E+ByDor/N+lJP9h/ypzz03ryD1wv
	 YOBUw42FQfSnA==
Message-ID: <sashiko-outbox-260033@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v3 8/8] net: kunit: test unreadable net_iov defrag
 and skb helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Octavian Purdila" <tavip@google.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <7513d6f7d9255f4083973b56343ec9d7f82a18fd.1796769075.git.tavip@google.com>
References: <cover.1796769075.git.tavip@google.com>
 <7513d6f7d9255f4083973b56343ec9d7f82a18fd.1796769075.git.tavip@google.com>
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
Date: Thu, 10 Dec 2026 03:07:30 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: kunit: TOCTOU race with ip_expire() in
  run_ipv4_defrag_pair()
--

commit 4cbd81978f5d38eadf09b918a2c4d9b03f0ffde5
Author: Octavian Purdila <tavip@google.com>

net: kunit: test unreadable net_iov defrag and skb helpers

This commit adds KUnit tests in net/core/net_test.c for unreadable net_iov
handling across IPv4 fragment reassembly, scatterlist conversion,
skb_send_sock_locked(), and strparser.

> diff --git a/net/core/net_test.c b/net/core/net_test.c
> index e8a07ed5a6cbd..003f300b8f0b6 100644
> --- a/net/core/net_test.c
> +++ b/net/core/net_test.c

[ ... ]

> +static struct sk_buff *run_ipv4_defrag_pair(struct kunit *test, u16 id,
> +					    struct sk_buff *frag1,
> +					    struct sk_buff *frag2)
> +{
> +	struct inet_frag_queue *q1 =3D NULL;
> +	int err1, err2 =3D -EINVAL;
> +
> +	local_bh_disable();
> +	err1 =3D ip_defrag(&init_net, frag1, IP_DEFRAG_LOCAL_DELIVER);
> +	if (err1 =3D=3D -EINPROGRESS) {
> +		q1 =3D lookup_ipv4_frag_queue(id);
> +		err2 =3D ip_defrag(&init_net, frag2, IP_DEFRAG_LOCAL_DELIVER);
> +	}
> +	local_bh_enable();
> +
> +	if (err1 !=3D -EINPROGRESS) {
> +		if (!err1)
> +			consume_skb(frag1);
> +		consume_skb(frag2);
> +		kill_frag_queue_ref(lookup_ipv4_frag_queue(id));
> +		KUNIT_FAIL_AND_ABORT(test, "frag1 ip_defrag failed: %d", err1);
> +	}
> +
> +	if (err2) {
> +		kill_frag_queue_ref(q1);
> +		kill_frag_queue_ref(lookup_ipv4_frag_queue(id));
> +		KUNIT_FAIL_AND_ABORT(test, "frag2 ip_defrag failed: %d", err2);
> +	}

[Severity: Low]
Can ip_expire() still free frag1 after KUNIT_FAIL_AND_ABORT() tears down en=
v?

local_bh_disable() only disables softirqs on the current CPU, and the
fragment queue timer is unpinned.  The timeout check in
netmem_unreadable_test_ip_defrag() runs once at test entry, so a concurrent
net.ipv4.ipfrag_time sysctl update can lower init_net.ipv4.fqdir->timeout to
0 and let ip_expire() fire on another CPU before lookup_ipv4_frag_queue(id)
runs:

CPU0                                   CPU1 (<softirq>)
run_ipv4_defrag_pair()
  local_bh_disable()
  ip_defrag(..., frag1, ...)
    -> arms q->timer, unlocks q->lock
                                       ip_expire()
                                         lock(&q->lock)
                                         inet_frag_kill(q, ...)
                                         head =3D inet_frag_pull_head(q)
                                         unlock(&q->lock)
  q1 =3D lookup_ipv4_frag_queue(id)
    -> NULL (q already unhashed)
  ip_defrag(..., frag2, ...)
    -> -EINPROGRESS (new queue)
  if (err2)
    kill_frag_queue_ref(q1) /* no-op */
    KUNIT_FAIL_AND_ABORT(...)
      -> netmem_unreadable_env_cleanup()
         destroys pool and frees env
                                         kfree_skb_reason(head, ...)
                                           <-- use-after-free on env

Because q was unhashed before lookup_ipv4_frag_queue(id), q1 is NULL and the
error path never runs timer_delete_sync(&q->timer).  When ip_expire() later
calls kfree_skb_reason() on frag1 outside q->lock and rcu_read_lock(),
skb_frag_unref() touches the freed env->niov and destroyed env->pool, causi=
ng
a use-after-free.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796769075.gi=
t.tavip@google.com?part=3D8
