Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797128977;
	b=Pl0DIjpHknIZEpm7GE3xDLnmkXxYoYbAAEr9Q7A+5CSG0VFzv2Si8qZ22W7l3mJNuB92
	 XVHJB3d3t2a/MZzJJLcKIAxcY4uPBcSIczk9N5Z81S/2754JEyUDZgqZjSc9dUjtIuAFE
	 wZZbjOkMpNf1hq5FBe0Ezk/WQDkkY5f7UhZBJxA7dqo6erCwqJcsaDBTTN4IVmWmBsTcL
	 dIAmLlQbWZ0ALmE8zqKHKcF6WzlmaZnlLsLqxkzgQYpy359o02LFd9uJMPCYwC121EumB
	 umh8NrObh2NcioN2zp3REIj6ZlnnWVWbA06iAyEo45Ut1/+5n6jiH5gbtk5HGGDar5Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797128977;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=EgKLlPrF8FWdOIGYoQiEN1oKlQApJ6SB9bHe5xcyC2o=;
	b=rTqB2LA5sumJ0xun/Q4/t2kFTX45J6ejjrgVrqrSCfCb/jJihz52WJO6G4OaT9wszB3s
	 kRnvp+o7bx91Di9YU+NQMuwzYou960ONVLyM4ZEhUp7qH/yxtEmh1H1DNCBxn0g1JPSsN
	 IEWW0rKgCefFybSC10bGXaXPwmWvwacR+P2JuTOYFKu++4ZhP9pGjBIj4gmhzYlZG76k3
	 GNZKqiOMeH/0YZb+nY+suw3psOnyhHfFdHOTd2znCAmRk3ZzpGZVHsMgIVvSQD+kWVqkD
	 mM6EGZGg5zJp9iB8XLBYo12E5QsRPEgZiXu6ULA+PTR9mS1aXpHRqOoGd253Rap9OLw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="a3C4bi/w";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA824606A334
	for <bpf@vger.kernel.org>; Sun, 13 Dec 2026 02:29:37 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=a3C4bi/w
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 4B7191F00936;
	Sun, 13 Dec 2026 02:29:37 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797128977;
	bh=EgKLlPrF8FWdOIGYoQiEN1oKlQApJ6SB9bHe5xcyC2o=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=a3C4bi/wx2b/IPQ+XlwdaHLFclM4zF15UWpXVBkMPzVuOUP7ygTzI9wli6EuvhlLv
	 mz9YtLi6dluMVKSH+nZaK9ZAvRnHC3KqHx54OIGERNGcFsuMYRgZPW39ji/F45clDR
	 ei1EWW0GT3xiOd40vkG6AQgEBRWbupBAWV/+azCkF7ZJayR5BjLGDAyheIgco2c8mr
	 QNC+yy27veklwhBxlE6FvbctP17Yf0NbYV4wURoSEp2+Nt0qm7M2w8X9o/JQdpiKDq
	 0WZc6wdf9gKrjQFtuwYNxQRH9cOqIoeP3pUxIY5g0A2wSgrri5cJyTwCR16smpiAY5
	 32O5XApPL/cbQ==
Message-ID: <sashiko-outbox-266230@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net v4 9/9] net: kunit: test unreadable net_iov defrag
 and skb helpers
Reply-To: sashiko-reviews@lists.linux.dev
To: "Octavian Purdila" <tavip@google.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <ba53c9ca2277696c8bf1f2748543a1e1f3e8f69a.1797037761.git.tavip@google.com>
References: <cover.1797037761.git.tavip@google.com>
 <ba53c9ca2277696c8bf1f2748543a1e1f3e8f69a.1797037761.git.tavip@google.com>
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
Date: Sun, 13 Dec 2026 02:29:36 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] net: kunit: TOCTOU race with ip_expire() in IPv4 defrag helpers
--

commit 1ba13deb6d8413ef18e2c21ac09af3e1893ec43b
Author: Octavian Purdila <tavip@google.com>

net: kunit: test unreadable net_iov defrag and skb helpers

This commit adds KUnit tests in net_test for unreadable net_iov handling
across IPv4/IPv6 fragment reassembly and fragmentation, skb_to_sgvec(),
skb_send_sock_locked(), skb_try_coalesce(), and strparser.

> diff --git a/net/core/net_test.c b/net/core/net_test.c
> index 2b087c0e0919a..84f300980586b 100644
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
Can ip_expire() race with lookup_ipv4_frag_queue() here and free frag1
after env is torn down?

local_bh_disable() only disables softirqs on the current CPU, and the
entry check on init_net.ipv4.fqdir->timeout in
netmem_unreadable_test_ip_defrag() does not stop a concurrent
net.ipv4.ipfrag_time sysctl write from lowering timeout to 0.  If
ip_expire() fires on another CPU between ip_defrag(frag1) and
lookup_ipv4_frag_queue(id), it unhashes the queue before freeing frag1:

CPU0                                CPU1
run_ipv4_defrag_pair()
  ip_defrag(&init_net, frag1, ...)
                                    ip_expire()
                                      inet_frag_kill(&qp->q, ...)
                                      head =3D inet_frag_pull_head(...)
  q1 =3D lookup_ipv4_frag_queue(id)
    /* NULL: already unhashed */
  ip_defrag(&init_net, frag2, ...)
  kill_frag_queue_ref(q1) /* no-op */
  KUNIT_FAIL_AND_ABORT(...)
    netmem_unreadable_env_cleanup()
      page_pool_destroy(env->pool)
                                      kfree_skb_reason(head, ...)
                                        <-- use-after-free

Because lookup_ipv4_frag_queue() returns NULL once the queue is unhashed,
kill_frag_queue_ref(q1) skips timer_delete_sync(), leaving ip_expire() to
free frag1 against a destroyed env->pool and freed env.
run_ipv4_defrag_expect_reject() has the same race when q1 comes back NULL.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/cover.1797037761.gi=
t.tavip@google.com?part=3D9
