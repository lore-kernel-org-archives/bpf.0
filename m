Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796760546;
	b=C1xvJyJdC5VJdfoT5xXaUpJttLFgVlRHf8ETvW/iMwLP98KTuvpSRBMBMhIcVvqDORCc
	 MSOYN/rOP5sY1Plgr4PyBeYx5Msz+FqTuFZykCv5DxBE19tvljb0YgqHyMRDrX73Y+Flx
	 ee3QkfgEJ3K4GdyfFQMr+2PI727ji+LMsEAQY4WVYKYez4VGUSQTuv3/iN/ooQP6PEmYJ
	 k5lNpEhgGJ3ZZpMdS14A1w1hIPw7u5wQ+nPeCj6xiP7nqWku7Kjt/G9bfp4UoWb2Iesr2
	 9tEB4TfnHvuxjLjUalKq1dQZSrPLwxvQFQESP2h6d7Z7MsKKgsUyUEDMfMFkqEtAkWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796760546;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=5PVRmZ/C5pEJtJs0egX+lzQOQEHJ4zQ8h3RB7izSP4s=;
	b=Aq3U+jOJ7Fno3B6AXDbWCOYBcAS9QVCNerKFlrhBWjjzwnHV5AOAuggvReG8kdy/W7/E
	 oka+oG7cSiYY4BoLo4JO1wp7vNc3fRYnui/Nf0x6vK4fq2fprJWD8HRlTCfjSEbPiJJbk
	 +0RD9vBwvW9B3bKbnr0BUW6BwONuo7xi/+5ok3S7aDyKgtrblSbLyXhfqR0w/wjH3AC9c
	 YXIZEZMl4EA41PzRMsdHP4sPEoCC3MOVgk/8UMPfQXNq+lUOplVCawjam4fXhnXaZhoTe
	 KuA2P31UEqutoI5s3jJk6WSbjo0XlM7VvHNWmrtU2a0BMDeCXd1CQnaM+3RU20RCIoQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="X9vnZ/ju";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E7F94606A330
	for <bpf@vger.kernel.org>; Tue,  8 Dec 2026 20:09:05 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X9vnZ/ju
Received: by smtp.kernel.org (Postfix) with ESMTPSA id B424E1F0092B;
	Tue,  8 Dec 2026 20:09:05 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796760545;
	bh=5PVRmZ/C5pEJtJs0egX+lzQOQEHJ4zQ8h3RB7izSP4s=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=X9vnZ/juQgGHOHmOoRq59zmMTHcR/UBYmAWqdlCQLyVQN+5YasNKUKFYXfb1h75dB
	 91rh7TxqIAe9ISI9ZVRHt9nsLetanRu1Qxg0fM/SEeevL0jzQzboDe0E0EHQfz/hFe
	 /tygEaD+pj+6qUMZchjJjERFbXxXteU/0WXta+33CurlWdxANvvnKKi1xjNmTK/5Nn
	 2VL3tX+ewxGesDJ8v/vKVJxCthyquVtwUsADjJmN23THkJCH2hb2+3Ll3sYcvTAnjw
	 oxDSmYNcevycBbkQc5io1w6fnk0uF1U2tDG1JWGo7H1qUrXwEJQotijK7Ws3TK7TaE
	 uA8fxtFCYLV1w==
Message-ID: <sashiko-outbox-257393@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v2 8/8] net: kunit: test unreadable net_iov defrag
 and skb helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Octavian Purdila" <tavip@google.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <084977afaa886f5093df34b3e4eb319710f691a9.1796673102.git.tavip@google.com>
References: <cover.1796673102.git.tavip@google.com>
 <084977afaa886f5093df34b3e4eb319710f691a9.1796673102.git.tavip@google.com>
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
Date: Tue, 08 Dec 2026 20:09:05 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] net: kunit: TOCTOU race with ip_expire() in
  run_ipv4_defrag_pair()
- [Low] net: kunit: unlocked reads racing with do_strp_work() in strp
  test
--

commit 738b0437e7cc75c90e49c79206514afaa465b0fe
Author: Octavian Purdila <tavip@google.com>

net: kunit: test unreadable net_iov defrag and skb helpers

This commit adds KUnit tests in net_test covering unreadable net_iov
handling across IPv4 fragment reassembly, skb_to_sgvec() and
skb_send_sock_locked(), and strparser.

> diff --git a/net/core/net_test.c b/net/core/net_test.c
> index eca578dcfa90d..9540134f3f4c1 100644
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

[Severity: Medium]
Can ip_expire() still race with env teardown here and cause a use-after-free
on env->niov and env->pool?

local_bh_disable() only disables softirqs on the local CPU.  If
net.ipv4.ipfrag_time is 0 or very small (proc_dointvec_jiffies enforces no
lower bound), ip_expire() can run on another CPU between ip_defrag()
unlocking qp->q.lock for frag1 and lookup_ipv4_frag_queue(id) running:

CPU0                              CPU1
run_ipv4_defrag_pair()
  ip_defrag(..., frag1, ...)
    /* arms q->timer, unlocks */
                                  ip_expire()
                                    inet_frag_kill(q, ...)
                                    head =3D inet_frag_pull_head(q)
                                    spin_unlock(&q->lock)
                                    rcu_read_unlock()
  q1 =3D lookup_ipv4_frag_queue()
    /* NULL, q already unhashed */
  ip_defrag(..., frag2, ...)
    /* new queue, -EINPROGRESS */
  if (err2)
    kill_frag_queue_ref(q1)
    KUNIT_FAIL_AND_ABORT()
      /* tears down env */
                                    kfree_skb_reason(head, ...)
                                      <-- use-after-free

Because q1 is NULL, kill_frag_queue_ref(q1) is a no-op and
KUNIT_FAIL_AND_ABORT() runs netmem_unreadable_env_cleanup_action(),
destroying env->pool, exiting env->binding.ref, and freeing env while
ip_expire() on CPU1 still holds frag1 and frees it via kfree_skb_reason().

[ ... ]

> +	local_bh_disable();
> +	bh_lock_sock(ctx->sock->sk);
> +	strp_data_ready(&ctx->strp);
> +	bh_unlock_sock(ctx->sock->sk);
> +	local_bh_enable();
> +
> +	KUNIT_EXPECT_TRUE(test, ctx->rcv_called);
> +	KUNIT_EXPECT_FALSE(test, ctx->rcv_readable);
> +	KUNIT_EXPECT_FALSE(test, ctx->rcv_pull_ok);
> +	KUNIT_EXPECT_FALSE(test, ctx->strp.stopped);
> +	kunit_release_action(test, test_strp_cleanup_act, ctx);

[ ... ]

> +	local_bh_disable();
> +	bh_lock_sock(ctx->sock->sk);
> +	strp_data_ready(&ctx->strp);
> +	bh_unlock_sock(ctx->sock->sk);
> +	local_bh_enable();
> +
> +	KUNIT_EXPECT_TRUE(test, ctx->strp.stopped);
> +	KUNIT_EXPECT_EQ(test, READ_ONCE(ctx->sock->sk->sk_err), EFAULT);
> +	kunit_release_action(test, test_strp_cleanup_act, ctx);

[Severity: Low]
Do the unlocked reads of ctx->rcv_* and ctx->strp.stopped in both subtests
race with do_strp_work()?

If a GFP_ATOMIC skb_clone() or skb_unclone() inside strp_recv() returns
-ENOMEM under memory pressure, strp_data_ready() queues ctx->strp.work on
strp_wq.  Once bh_unlock_sock() releases the socket spinlock, do_strp_work()
can run concurrently under lock_sock(strp->sk) and update ctx->rcv_* in
dummy_strp_rcv() or ctx->strp.stopped in strp_abort_strp():

CPU0                              kworker
netmem_unreadable_test_strp()
  bh_lock_sock(sk)
  strp_data_ready(&ctx->strp)
    /* -ENOMEM -> queue_work */
  bh_unlock_sock(sk)
                                  do_strp_work()
                                    lock_sock(sk)
                                    dummy_strp_rcv()
                                      ctx->rcv_called =3D true;
  KUNIT_EXPECT_TRUE(...,
    ctx->rcv_called)  <-- data race

This causes a data race (KCSAN warning) and potentially inconsistent test
assertions.  Flushing ctx->strp.work or holding lock_sock(ctx->sock->sk)
around the assertions would serialize the reads.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1796673102.gi=
t.tavip@google.com?part=3D8
