Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796366711;
	b=BnCTOm1IIFD2hY0FkCkmxefjNaJY8NT/biuIXZGmdop3T32YU1MqVqkQydPXWM/gv90a
	 fEKYl1eP1Dk5MYjLgoYVjHrFq6MkSluL9Wghfx2wKeW5LMO8L7bk1AGSkNRmBMUrK/Bxt
	 vz4VY13FiaK0PlYD/Mju/m6ILShXJ2jGU+UekyD9KUlFOte4W7S+XDYMepnoXcPD8uHnM
	 l0a2f8GFdRMbtIVRGDso0mRGtLLocfvSNXjjnL307GNcuE79z9JZuX5E4b8MKBbCWp91+
	 eZcAZKD1wRZBvJTWPcg91A7qdStLz8j8BM+HheuqLkQmAi+T1TXS0SD16OImLjLQEFQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796366711;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=nCiJKUwftFMZmCkJHDo/7Vhd/AhVQfvMYdGYJR+djjs=;
	b=U82qDsj56DPwu0rxzOnYDxJcnTVFeMhGkRbvpCd9lmoAaS59ffSPvQhRt/IK8TC2dVYZ
	 lp5/Nd9j6wJPgLONW0Txo9PEH20nxeLURFqFSvqhA2dxnswNyWNnakzF0R8AcHx3nyCTw
	 gOTQHGq0JSuWAp8ZEO5ljdTVhWGi2WZmU5lnBCadDw32NvKdBRCMXJcrWjBXVBCfKEkoD
	 sQLbPeGpsBD2ASGIiQnxZk5QmsaaZWeGd4r1ZMNRrpyRYKVzxMTTwdTuurhGOsoGICR5G
	 UCtSX75EAABdIE5Q8ilwoL0FUMCnF/De3apq1GYduCujnVH4ANNI6ByYcbD+C9HdIpQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pvv2eQBu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D659D606A322;
	Fri,  4 Dec 2026 06:45:11 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Pvv2eQBu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E41CF1F00897;
	Fri,  4 Dec 2026 06:45:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796366711;
	bh=nCiJKUwftFMZmCkJHDo/7Vhd/AhVQfvMYdGYJR+djjs=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=Pvv2eQBuRykktwvgB/Ye9X4/1D0Bh0iYD40P7VAY5bvGRSwL1wveiJkInbfS4mftM
	 Ovx408q5TDqSM/9H5IkvfIMVn4S6D5Ga9IMOr1/eG4N/02MgNTm3dUyN+lcOIBQW9z
	 /3Tw1KpjoUkhauPFP9YxUOJWkpjmrzbGj6r6RxBg70mTJ87pICxsrDPJb+RZwgXPU7
	 rLmCCO4Keftwo7Z5dSd+shZx1j+Xakz9L3ATwdFFSNbL2p5oBZAbsX8tTxZiCFda4G
	 VelP9RhhYcd7Dd8KCwk/O/zzdnbj1qCAM4gwtgwGzJxZ0a3lk9W4+evEDLC8KBozC8
	 3ZsPFxhJFlvyg==
Content-Type: multipart/mixed; boundary="===============1441812569693825970=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <825d2b9ca8c1b6d1d38c0f2e67577bbdc0800209b03e67abe36f765252200399@mail.kernel.org>
In-Reply-To: <20261204061110.1929596-2-rhkrqnwk98@gmail.com>
References: <20261204061110.1929596-2-rhkrqnwk98@gmail.com>
Subject: Re: [PATCH bpf v2 1/2] bpf, sockmap: Reject a ULP on a socket with a psock
From: bot+bpf-ci@kernel.org
To: rhkrqnwk98@gmail.com,bpf@vger.kernel.org,netdev@vger.kernel.org
Cc: ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,martin.lau@linux.dev,john.fastabend@gmail.com,jakub@cloudflare.com,jiayuan.chen@linux.dev,sd@queasysnail.net,kuba@kernel.org,edumazet@kernel.org,ncardwell@google.com,kuniyu@google.com,pabeni@redhat.com,davem@davemloft.net,horms@kernel.org,willemb@google.com,eddyz87@gmail.com,memxor@gmail.com,song@kernel.org,yonghong.song@linux.dev,jolsa@kernel.org,emil@etsalapatis.com,ihor.solodrai@linux.dev,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Fri,  4 Dec 2026 06:45:08 +0000 (UTC)

--===============1441812569693825970==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> bpf, sockmap: Reject a ULP on a socket with a psock

TL;DR:
- Publishing icsk_ulp_ops before init may let a listener clone of the mptcp
  ULP hit a NULL pointer dereference in softirq
- Fixes: tag looks wrong

> diff --git a/net/ipv4/tcp_ulp.c b/net/ipv4/tcp_ulp.c
> --- a/net/ipv4/tcp_ulp.c
> +++ b/net/ipv4/tcp_ulp.c

[ ... ]

> @@ -147,11 +139,26 @@ static int __tcp_set_ulp(struct sock *sk, const struct tcp_ulp_ops *ulp_ops)
>  	if (!ulp_ops->clone && sk->sk_state == TCP_LISTEN)
>  		goto out_err;
>  
> -	err = ulp_ops->init(sk);
> +	/* A ULP and a psock exclude each other. sk_psock_init() checks
> +	 * icsk_ulp_ops and sets the psock under the same lock.
> +	 */
> +	err = -EBUSY;
> +	write_lock_bh(&sk->sk_callback_lock);
> +	rcu_read_lock();
> +	if (!sk_psock(sk)) {
> +		icsk->icsk_ulp_ops = ulp_ops;
> +		err = 0;
> +	}
> +	rcu_read_unlock();
> +	write_unlock_bh(&sk->sk_callback_lock);
>  	if (err)
>  		goto out_err;
>  
> -	icsk->icsk_ulp_ops = ulp_ops;
> +	err = ulp_ops->init(sk);
> +	if (err) {
> +		icsk->icsk_ulp_ops = NULL;
> +		goto out_err;
> +	}
>  	return 0;
>  out_err:
>  	module_put(ulp_ops->owner);

Can a listener clone observe icsk_ulp_ops while icsk_ulp_data is still
NULL here?  icsk_ulp_ops is now published before ulp_ops->init() runs, and
it is cleared again if init fails.  Previously it was only stored after a
successful init.

The listener clone path runs in softirq without taking any lock on the
listener:

tcp_v4_rcv() (TCP_NEW_SYN_RECV)
  tcp_check_req()
    tcp_v4_syn_recv_sock()
      tcp_create_openreq_child()
        inet_csk_clone_lock()
          sk_clone()   /* copies icsk_ulp_ops and icsk_ulp_data */
            inet_clone_ulp():

	if (!icsk->icsk_ulp_ops)
		return;

	icsk->icsk_ulp_ops->clone(req, newsk, priority);

This looks reachable with the built-in "mptcp" ULP.  subflow_ulp_ops has
.clone, so the "!ulp_ops->clone && sk->sk_state == TCP_LISTEN" check lets
it through on a listening socket.  subflow_ulp_init() then fails with
-EOPNOTSUPP because the socket is not a kernel socket:

	if (!sk->sk_kern_sock)

In the window before that failure, icsk_ulp_ops == &subflow_ulp_ops while
icsk_ulp_data is NULL.  A connection that completes on that listener in
the window gets a child with those values, and subflow_ulp_clone() runs:

	struct mptcp_subflow_context *old_ctx = mptcp_subflow_ctx(newsk);   /* NULL */
	if (!tcp_rsk(req)->is_mptcp || ...) {   /* is_mptcp = 0 from tcp_conn_request() */
		subflow_ulp_fallback(newsk, old_ctx);

mptcp_subflow_tcp_fallback() then dereferences ctx->tcp_state_change, which
looks like a NULL pointer dereference in softirq context.

A possible trigger is, on a CONFIG_MPTCP=y kernel, looping
setsockopt(lfd, IPPROTO_TCP, TCP_ULP, "mptcp") on a userspace TCP listener
while connecting to it.  The same clone happens for syncookie and TFO
children, and write_unlock_bh() can run pending NET_RX softirqs on the same
CPU inside the window.  Before this patch, a failed init never made the
mptcp ops visible.

The commit message explains why the ops must be set before ->init(), but
other lockless readers of icsk_ulp_ops rely on a non-NULL ops implying an
initialized ULP.  Would it work to refuse clone-capable ULPs on a listener
before publishing, to publish under sk_callback_lock only after init and
recheck for a psock there, or to make the clone path tolerate a NULL ctx?
The later commit 343621ae291f in this series only updates selftests and
does not address this.

> bpf, sockmap: Reject a ULP on a socket with a psock
>
> A socket in a sockmap can't get TLS keys since commit 460e6486617c
> ("tls: reject the combination of TLS and sockmap"), but it can still
> get the TLS ULP. When the socket then leaves the map, sk_write_space
> is not restored. If the map has an sk_skb program, sk_prot isn't
> either, and close() spins in sock_map_close() forever.
> Reject the ULP with -EBUSY on a socket with a psock. A BPF program can
> add the socket to a sockmap without lock_sock(), so set icsk_ulp_ops
> before ->init(), under sk_callback_lock and only if there is no psock.
> sk_psock_init() checks for a ULP under the same lock.
> Remove tls_update(), tcp_update_ulp() and the psock check in TLS,
> which are now dead.
> Fixes: e34a07c0ae39 ("sock: redo the psock vs ULP protection check")
> Suggested-by: Alexei Starovoitov <ast@kernel.org>
> Signed-off-by: Sechang Lim <rhkrqnwk98@gmail.com>

The Fixes: tag points at e34a07c0ae39 ("sock: redo the psock vs ULP
protection check"), but that commit added the inet_csk_has_ulp() check in
sk_psock_init() for the ULP-then-psock order, plus a WARN_ON_ONCE in
tls_update().

The bug fixed here is the opposite order, where a socket already has a
psock and then gets the TLS ULP via setsockopt(TCP_ULP).  Was that path
introduced or changed by e34a07c0ae39?

The commit message ties the problem to 460e6486617c ("tls: reject the
combination of TLS and sockmap"), which also does not look like an obvious
Fixes: target.  The tls_update() ctx branch appears to date to 95fa145479fb
("bpf: sockmap/tls, close can race with map free").  Could the Fixes: tag
be re-checked against the commit that introduced the psock-then-ULP
restore problem?


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/47281082845
--===============1441812569693825970==--
