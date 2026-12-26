Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798325488;
	b=MGy82J5VmI4Dso5Ri79NKvYf++Lwsjk47HAzQIroYGi6v0vxbjpSz8j8juwu8gkTUil5
	 v2RYr+lf0mWbEfWeRTstlG4ryqWWh6br4hPwhTdaRcCLQ2OpkL99zMwgzsWMaWf9NeXcQ
	 7kmS10knSG/Z3G9uUmrrSnkeyk1/WFPhrpNFwKCWWzIK7T1+US7dcI6Ji6mtPAuGx78b3
	 ppEU+Tq6WkgTzQweO2J3Dwle027pTzEAKr5fTAFmK6P7vaN6xckSpbwedNw7suAGi+98v
	 7aHJI1tabrWssBDgptUcAznY5K5qLZhwKmPdeXp9/BfTOMV8AvQ0/bhB3STFRcWN8iQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798325488;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Transfer-Encoding;
	bh=GvBRSI0PsxPfXLU0TE6cAPkoT1q5XyftAdKyHgeRNuc=;
	b=LBavcSIYY9k8Tt3wC3q1r6jlYWImZ1R/f+toxGHeezws7bJ8V/NTq/nqOwzFB5ZGbJ6i
	 DyRzW5b5+MPlO0wnDqjqjGJZplWaB3YY++Hxz5Ym6QZ6V3Cbwi02GlRdDy8IDuZPG1xQ9
	 FGQQllKehBFTCcOIuGeftfY/H6Sd7wKed67dELa7nIU/xjI7lc2nJX+nwz8E5r3q7MzPD
	 XPoZ7HFOvepAQekah0RFBFiqrGwRKmPZGnvM8XvHxsRPlM1ZdLohQY8E3Tya1iA/x6Rlu
	 4/6kapLYJbpM1Ns4y1XUhAD31FA4DKatFtKeyBcUyotaxe75T5YecYnhgoAaNDh2tWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5V6URrJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 67B94606A31A;
	Sat, 26 Dec 2026 22:51:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=X5V6URrJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id A9CFC1F000D9;
	Sat, 26 Dec 2026 22:51:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798325488;
	bh=GvBRSI0PsxPfXLU0TE6cAPkoT1q5XyftAdKyHgeRNuc=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References;
	b=X5V6URrJupTeWQ6DZo+2ilfYVMHnV40vTkim64zbNTW2IbDT0qhJAfgGPjsqttdPg
	 gnQWoks3dQfgH5q1DcvP42oBVeTjwFw/jCgCl/sLzrj+KVA87fmtj5PWOR17XGXDHX
	 l1ifNFA8eqFBbjoq8/Kuw7pPJ3HYVJvDBqa3sZ/vcnNp3rcHKrZvGNxSmX3gS3jAcY
	 jmd2C+DkBvWnj6CCZkvcOWYc/FjvneIO+TVVRt5oYv1ddmGIwxpP7WnELQ2EJScQ0n
	 xvBaPHtMT+UTLBqDl8nCcH3x1ruPYyAjOhDNIS3lvoJiDh3EOlrwWXhvrdxWahMnTj
	 uzJ3mb1uWOmBw==
From: Jakub Kicinski <kuba@kernel.org>
To: jiayuan.chen@linux.dev
Cc: Jakub Kicinski <kuba@kernel.org>,
	netdev@vger.kernel.org,
	edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	davem@davemloft.net,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	lorenzo@google.com,
	aditi.ghag@isovalent.com,
	martin.lau@kernel.org,
	bpf@vger.kernel.org
Subject: Re: [PATCH net] tcp: fix race with a child's owner in inet_csk_listen_stop()
Date: Sat, 26 Dec 2026 14:51:18 -0800
Message-ID: <20261226225117.1256451-2-kuba@kernel.org>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261220002537.114902-1-jiayuan.chen@linux.dev>
References: <20261220002537.114902-1-jiayuan.chen@linux.dev>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

This is an AI-generated review of your patch. The human sending this
email has considered the AI review valid, or at least plausible.
---
tcp: fix race with a child's owner in inet_csk_listen_stop()

This patch makes inet_csk_listen_stop() take each child's socket lock with
lock_sock_nested() before bh_lock_sock(). It now waits for an existing
owner instead of destroying the child underneath it. BPF context can't
sleep, so tcp_abort() skips inet_csk_listen_stop() when
has_current_bpf_ctx() is true. In that case bpf_iter_tcp_seq_show() calls
it once the iterator prog has returned.

> diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
> index 1404f2132e84c..395fdad0a6216 100644
> --- a/net/ipv4/inet_connection_sock.c
> +++ b/net/ipv4/inet_connection_sock.c

[ ... ]

> @@ -1537,10 +1543,11 @@ void inet_csk_listen_stop(struct sock *sk)
>  		struct sock *child = req->sk, *nsk;
>  		struct request_sock *nreq;
>  
> +		sock_hold(child);
> +		/* The child is in ehash and can have an owner, wait for it */
> +		lock_sock_nested(child, INET_CSK_CHILD_DEPTH_NESTING);
>  		local_bh_disable();
>  		bh_lock_sock(child);
> -		WARN_ON(sock_owned_by_user(child));
> -		sock_hold(child);
>  
>  		nsk = reuseport_migrate_sock(sk, child, NULL);
>  		if (nsk) {
> @@ -1574,6 +1581,7 @@ void inet_csk_listen_stop(struct sock *sk)
>  		reqsk_put(req);
>  		bh_unlock_sock(child);
>  		local_bh_enable();
> +		release_sock(child);
>  		sock_put(child);
>  
>  		if (!has_current_bpf_ctx())
> diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
> index f4a0afa862ba9..4375d2d680c9e 100644
> --- a/net/ipv4/tcp.c
> +++ b/net/ipv4/tcp.c
> @@ -5174,7 +5174,9 @@ int tcp_abort(struct sock *sk, int err)
>  
>  	if (sk->sk_state == TCP_LISTEN) {
>  		tcp_set_state(sk, TCP_CLOSE);
> -		inet_csk_listen_stop(sk);
> +		/* bpf_iter_tcp_seq_show() does it after the prog */
> +		if (!has_current_bpf_ctx())
> +			inet_csk_listen_stop(sk);
>  		listener = true;
>  	}
>  

[Severity: Low]
With this guard in place, and with bpf_iter_tcp_seq_show() calling
inet_csk_listen_stop() only after the prog has returned, does any caller
still reach inet_csk_listen_stop() with a BPF run ctx set?

The remaining callers are inet_csk_listen_start(), __tcp_close(),
tcp_disconnect(), tcp_abort() (non-BPF only), bpf_iter_tcp_seq_show()
(after bpf_iter_run_prog() has reset the run ctx), mptcp_check_listen_stop()
and mptcp_listen(). None of them appear to run with a BPF run ctx set.

If so, this check at the end of the loop in inet_csk_listen_stop() is now
always true:

net/ipv4/inet_connection_sock.c:inet_csk_listen_stop() {
    ...
		if (!has_current_bpf_ctx())
			cond_resched();
    ...
}

It also suggests that BPF context is still supported, while the same loop
now calls the sleeping lock_sock_nested() on every child. Should this
guard be dropped?

Two comments further down in tcp_abort() also look stale now that
inet_csk_listen_stop() takes the child's owner lock:

net/ipv4/tcp.c:tcp_abort() {
    ...
	/* Don't race with BH socket closes such as inet_csk_listen_stop. */
	local_bh_disable();
	bh_lock_sock(sk);

	/* An unaccepted child might have been closed by
	 * inet_csk_listen_stop() while we were not holding its BH lock.
	 */
	if (!listener && sk->sk_state == TCP_CLOSE) {
		ret = -ENOENT;
		goto out;
	}
    ...
}

The re-check came from commit dbd62ad55a4c ("tcp: avoid double destroy in
tcp_abort() of an unaccepted child"). It covers inet_csk_listen_stop()
closing the child while holding only the child's BH lock.

With lock_sock_nested(child) added, inet_csk_listen_stop() now waits for
the owner. That owner is tcp_abort()'s own lock_sock(), or the lock_sock()
in bpf_iter_tcp_seq_show() in the BPF case.

If inet_csk_listen_stop() gets the lock first, tcp_abort() already sees
TCP_CLOSE at the earlier "Avoid closing the same socket twice" check and
returns -ENOENT.

Can the window described by that comment still be hit? The commit message
mentions dbd62ad55a4c as the alternative approach. It doesn't say whether
this re-check is kept on purpose as a defence.

Should these comments and the re-check be updated or removed?
