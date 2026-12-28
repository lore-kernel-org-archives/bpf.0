Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798490238;
	b=RfuxwH1CJ4Ps5udCk40hYSf85nT13mXv5vClQytYNL2V1E1gny0pNItaysVXhZIm/Qmv
	 q6aDJ21FTzRpnF5aT0tobFMuW4TvbzPcVC+pbQyto3Lu5sx4hykGNH8TnUwM7kh6zmmCZ
	 XbwrrgZonNuytKsHhoXSB5g+qupmr2uofRjAmd5Nnn9xt3O1jndJzsrAY4xFlUJeu6B6V
	 OvW5LIIiIEKIyLQCmUBQZuL0kTs8Qg5cQSS+jHiexciyFaKspiNl/CM33323sCzw74wKU
	 zpWt1QXwNS56pYWpxZdB4NOI4nvnXTbeYhXQ/7lD7tzAx5JBhfWYgIUbBEUeftwqlxQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798490238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=N+2mYKzOPA7N6aITUe54G3CEMYxNk0PrWG0Twn8q3ZI=;
	b=wa5EhJZP/Qo6ZK3vXYgwjTA4glU115Ah7Lr8EkVgHEI4DW1Zonz+cMgORHiGPzGS9cpM
	 3TULrN/QpcRR1xOoMT8E96OfnivkOj70cuJKPfT4taYbLVZkiYgXlB7nqzlbfyr2xGYfh
	 8tVSp/IzcVIMaaV0PLjnc5LY5s5E7uSWWvygnPyV3r4TuEnsAxyMFubhwDky96KjvKr38
	 kSsrD7U+uzx/BwqZ5Xwgl4tUtb1Va7qMwuAFQPKX0+9Bt1zhwogd4YESrRn68p36HHKM6
	 mXhFGaR5w5LYk7ypie+XGlqt0cbFGy2002Efveu9kM1SB9znjJXPEOAVI3Nw69Ry4EA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PjNuXnCQ;
	arc=none smtp.remote-ip=209.85.128.170
Received: from mail-yw1-f170.google.com (mail-yw1-f170.google.com [209.85.128.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 66C80606A335
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 20:37:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 66C80606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=PjNuXnCQ
Received: by mail-yw1-f170.google.com with SMTP id 00721157ae682-8b8f515db4bso47508437b3.3
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 12:37:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798490237; x=1799095037; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=N+2mYKzOPA7N6aITUe54G3CEMYxNk0PrWG0Twn8q3ZI=;
        b=PjNuXnCQscNCSZ+Aaa94dcELyAJl2FB+yetMIaXdloDmgEDRuDS/NdjOyUi5tTGMeT
         LxhWg/JZRMc4SsdqlJ8SxCVzkDahWp16ERGGDsAqZ5wDsM2TuEah5cq632MO2QnxMtqG
         vC9UECz2CFoHtI/X1r5noDQDndbZGrud/w03x2VC7XHuPkL2Rl1/r6DTWHzKIdnq6qLp
         eCYBttX3Pp5Pr2oOeoC9Y1oUY0RpO5Ea15hpUjXyI6vS47km6qgrCb0oq3PAIckOIaPR
         jqgtPLeJ9tDrCgQ7nyO7+PP/5h6262/C6hfGMb+sDXw8UPqi86rIlRoNrda3IbP2jlqc
         HJ4g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798490237; x=1799095037;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=N+2mYKzOPA7N6aITUe54G3CEMYxNk0PrWG0Twn8q3ZI=;
        b=FdcQA1fj6rpdieyTGcesLLvmgaD2bT9mqv3M+ng9v/agRnnb2nCWQBW4uT8oJS3aHZ
         3uFzGRE20sBYo22/9BIf/pbJmOi53TgjgdHAu/W5O+vIBptETj13C6tmxhJIPQNQQ13y
         SJ4apYHy3tpNxjbNvPKjm0XNr48jPpugfv8Hr7v3AYl6eEQb7v1Bw+4PIu+hj6yHqkYq
         mByoyNRvHAoKDPoGLSsoHSyci8WAwfniEkv/J22K81zqrKLQ15i1XJemXLHpJ2oRYOml
         TIvUwaFMOSTmT/JbVaIevUxNCr9KvAmYFQzaen1pZsj36GNCu3EuIXH4+9tzJ3QQe1f0
         KziQ==
X-Forwarded-Encrypted: i=1; AL+hErHbdJtZw78nYWWvM0rDx/0bZpKCp5nwoRRkLtAhSKsI2IXn36AK8VzGY/F+ivM5eoww3xU=@vger.kernel.org
X-Gm-Message-State: AB4q+uHKAXUeg6p4oiWlWvoNAVmSLi+ZKFJ9/oSx7KVEgkwiLn+zmQBM
	4EPs589lmSeVhR14I2HgAe/n4sgJkjWL3pUwfIskGKK3z+3g2dN27n4U
X-Gm-Gg: AZFdTZdzRrjHZDPIV0JJVf59AJoHPWRjrZ5K9LwwLZQGOvhe3SnV7PpwtnkmxJWL1Pu
	DbcLRyxPJK7jrrH0eWSLWYuIEqSP+Xe269/pzfR3QmhoIsNlwsG9yh8geUGXRqqOxRSjRFLY7R1
	kXG8jaYmjhMPEFgtRxzeJg5foA9+ZutZmQZV3t3iAcsHcA2+uDmdRQHB7QoYSK7qdBeJ024lsV2
	eDmd1I6n+8l0tYlB2cY73VRm1AEPcqDAkRHZf8dxPkT87/YWIHIPDwys10FSKRFd4wO4xBHvtY3
	99Mok/svIAMwKz+G3/IVG183TjownOMUgkdcQ8jo+oWoqIh17p9Gn4Wvq8cCSuxsXIgjfY2kHNt
	yxnAQzvVZxJZ4XHgMenrX9O5ygYPHDZjGf8wZBGibvcVdtfIzRCOIUmlwHNdveFcEdV7xC+l0z/
	wVJZzLmyVfNvFLe6qHvRmPRq+UNf1UqTj4scgT4KQdqlVbIjjb4C31dgAPrgwY8KM9iZ8AQfK1X
	uEvWiLtKrd4e45W4k1/uQTVdYPh7WGMAmAh7xws/48vBKSHIXoQ1bZIwf1I0gOV61Ri6pLNs9QK
	tZTMcthaupFgJ/Hb9AlHZ46ZluEDs/CXxAelF7cD1vjcEWPMuwUrephAtmXOjoHi8gIEJ++Mx/w
	=
X-Received: by 2002:a05:690c:a1d8:b0:8b7:e3ee:a9e7 with SMTP id 00721157ae682-8b9193c025emr45399847b3.103.1798490237283;
        Mon, 28 Dec 2026 12:37:17 -0800 (PST)
Received: from VPN-156-211.vpn.usf.edu ([2607:fe50:0:f802::4046])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e2eac80fsm127587187b3.24.2026.12.28.12.37.13
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 28 Dec 2026 12:37:16 -0800 (PST)
From: Juan Agustin Niccolini <juanagusnicco@gmail.com>
To: jiayuan.chen@linux.dev
Cc: netdev@vger.kernel.org,
	bpf@vger.kernel.org,
	edumazet@kernel.org,
	ncardwell@google.com,
	kuniyu@google.com,
	davem@davemloft.net,
	kuba@kernel.org,
	pabeni@redhat.com,
	willemb@google.com,
	horms@kernel.org,
	lorenzo@google.com,
	martin.lau@kernel.org,
	aditi.ghag@isovalent.com
Subject: Re: [PATCH net v2] tcp: fix race with a child's owner in inet_csk_listen_stop()
Date: Mon, 28 Dec 2026 15:37:08 -0500
Message-ID: <20261228203708.209-1-juanagusnicco@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261228083526.298306-1-jiayuan.chen@linux.dev>
References: <20261228083526.298306-1-jiayuan.chen@linux.dev>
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

On Mon, 28 Dec 2026 16:35:24 +0800, Jiayuan Chen wrote:
> A child is in ehash before accept(), so its socket lock can be owned
> while the listener is closed. Three owners are known:
>
> - the bpf tcp iterator, lock_sock() on every full socket
> - tcp_abort() from SOCK_DESTROY
> - sockmap, sk_msg redirect to a child added by a sockops prog
>
> The first two have been reported a few times already, and sockmap hit
> it recently as well.
>
> In all of them inet_csk_listen_stop() does not take the child's socket
> lock. It only takes bh_lock_sock() and then disconnects and destroys
> the child under the owner:
>
> WARNING: net/ipv4/inet_connection_sock.c:1539 at inet_csk_listen_stop+0x7ad/0xc80, CPU#3: lsw/1027
> CPU: 3 UID: 0 PID: 1027 Comm: lsw Tainted: G        W           7.4.0-rc5+ #2 PREEMPT
> Tainted: [W]=WARN
> RIP: 0010:inet_csk_listen_stop+0x7ad/0xc80
> RSP: 0018:ffff88811130f8e0 EFLAGS: 00010202
> RAX: 0000000000000000 RBX: ffff8881083e4e00 RCX: 0000000000000001
> RDX: 0000000000000000 RSI: 0000000000000000 RDI: ffff8881083e4fc0
> RBP: ffff88811130f970 R08: 0000000000000000 R09: 0000000000000000
> R10: 0000000000000000 R11: 0000000000000000 R12: ffff888113a0bc28
> R13: dffffc0000000000 R14: ffff88800d0fce00 R15: ffff888113a0b2b8
> FS:  00007ff673761740(0000) GS:ffff888164074000(0000) knlGS:0000000000000000
> CS:  0010 DS: 0000 ES: 0000 CR0: 0000000080050033
> CR2: 00007ff673762060 CR3: 000000010daf2004 CR4: 0000000000770ef0
> PKRU: 55555554
> Call Trace:
>  <TASK>
>  __tcp_close+0xb64/0xee0
>  tcp_close+0x24/0xf0
>  inet_release+0x10a/0x240
>  __sock_release+0xaf/0x270
>  sock_close+0x18/0x30
>  __fput+0x360/0xa90
>  fput_close_sync+0xe6/0x1d0
>  __x64_sys_close+0x80/0xe0
>  x64_sys_call+0x2680/0x27e0
>  do_syscall_64+0xe7/0x630
>  entry_SYSCALL_64_after_hwframe+0x76/0x7e
> RIP: 0033:0x7ff67387a724
> RSP: 002b:00007fffa5bb9198 EFLAGS: 00000202 ORIG_RAX: 0000000000000003
> RAX: ffffffffffffffda RBX: 0000000000000005 RCX: 00007ff67387a724
> RDX: 0000000000000000 RSI: 0000000000000000 RDI: 0000000000000005
> RBP: 0000000000000040 R08: 0000000000000040 R09: 0000000000000000
> R10: 0000000000000000 R11: 0000000000000202 R12: 0000000000000006
> R13: 000055ccaf7303a0 R14: 0000000000000000 R15: 0000000000000040
>  </TASK>
>
> Wait for the owner: take the child's lock with lock_sock_nested()
> before bh_lock_sock(). The callers hold the listener's lock, and the
> order, listener then child, is the one the comment in tcp_fastopen.c
> describes. Destroying a socket with its lock owned and releasing it
> afterwards is what tcp_close() does.
>
> BPF is the exception, it can't wait. bpf_sock_destroy() on a listener
> gets here from tcp_abort(), inside the iterator prog. So skip
> inet_csk_listen_stop() in tcp_abort() in BPF context and call it from
> bpf_iter_tcp_seq_show() once the prog has returned, the listener's lock
> is still held there. No child is lost in between: accept() needs the
> listener's lock, and inet_csk_reqsk_queue_add() drops a new child once
> the listener has left TCP_LISTEN.
>
> Other options:
> 1. Fix the owners one by one. This was done for one race in
>    tcp_abort() by commit dbd62ad55a4c ("tcp: avoid double destroy in
>    tcp_abort() of an unaccepted child"), which notes that the WARN can
>    still trigger.
> 2. Let the owner do it from tcp_release_cb(). It needs a new deferred
>    flag, and the listener and the req must stay around until then.
>
> inet_csk_listen_stop() no longer runs in BPF context, and it can't
> close a child under tcp_abort() any more. So drop the
> has_current_bpf_ctx() check in front of cond_resched(), and the
> re-check in tcp_abort() from the commit above.
>
> Fixes: c1e64e298b8c ("net: diag: Support destroying TCP sockets.")
> Fixes: 4ddbcb886268 ("bpf: Add bpf_sock_destroy kfunc")
> Signed-off-by: Jiayuan Chen <jiayuan.chen@linux.dev>
> ---
> v2: Drop dead code.
> v1: https://lore.kernel.org/netdev/20261220002537.114902-1-jiayuan.chen@linux.dev/
> ---
>  net/ipv4/inet_connection_sock.c | 15 +++++++++++----
>  net/ipv4/tcp.c                  | 19 ++++---------------
>  net/ipv4/tcp_ipv4.c             | 11 ++++++++++-
>  3 files changed, 25 insertions(+), 20 deletions(-)
>
> diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_sock.c
> index 1404f2132e84..c703051fc9c2 100644
> --- a/net/ipv4/inet_connection_sock.c
> +++ b/net/ipv4/inet_connection_sock.c
> @@ -1515,6 +1515,12 @@ struct sock *inet_csk_complete_hashdance(struct sock *sk, struct sock *child,
>  	return NULL;
>  }
>  
> +/* MPTCP locks the listener subflow with SINGLE_DEPTH_NESTING */
> +#define INET_CSK_CHILD_DEPTH_NESTING	2
> +#if INET_CSK_CHILD_DEPTH_NESTING == SINGLE_DEPTH_NESTING
> +#error "The child requires its own lockdep subclass"
> +#endif
> +
>  /*
>   *	This routine closes sockets which have been at least partially
>   *	opened, but not yet accepted.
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
> @@ -1574,10 +1581,10 @@ void inet_csk_listen_stop(struct sock *sk)
>  		reqsk_put(req);
>  		bh_unlock_sock(child);
>  		local_bh_enable();
> +		release_sock(child);
>  		sock_put(child);
>  
> -		if (!has_current_bpf_ctx())
> -			cond_resched();
> +		cond_resched();
>  	}
>  	reqsk_fastopen_purge_rst(queue);
>  	WARN_ON_ONCE(sk->sk_ack_backlog);
> diff --git a/net/ipv4/tcp.c b/net/ipv4/tcp.c
> index f4a0afa862ba..55d9f35782df 100644
> --- a/net/ipv4/tcp.c
> +++ b/net/ipv4/tcp.c
> @@ -5137,8 +5137,6 @@ void tcp_done(struct sock *sk)
>  int tcp_abort(struct sock *sk, int err)
>  {
>  	int state = inet_sk_state_load(sk);
> -	bool listener = false;
> -	int ret = 0;
>  
>  	if (state == TCP_NEW_SYN_RECV) {
>  		struct request_sock *req = inet_reqsk(sk);
> @@ -5174,32 +5172,23 @@ int tcp_abort(struct sock *sk, int err)
>  
>  	if (sk->sk_state == TCP_LISTEN) {
>  		tcp_set_state(sk, TCP_CLOSE);
> -		inet_csk_listen_stop(sk);
> -		listener = true;
> +		/* bpf_iter_tcp_seq_show() does it after the prog */
> +		if (!has_current_bpf_ctx())
> +			inet_csk_listen_stop(sk);
>  	}
>  
> -	/* Don't race with BH socket closes such as inet_csk_listen_stop. */
>  	local_bh_disable();
>  	bh_lock_sock(sk);
>  
> -	/* An unaccepted child might have been closed by
> -	 * inet_csk_listen_stop() while we were not holding its BH lock.
> -	 */
> -	if (!listener && sk->sk_state == TCP_CLOSE) {
> -		ret = -ENOENT;
> -		goto out;
> -	}
> -
>  	if (tcp_need_reset(sk->sk_state))
>  		tcp_send_active_reset(sk, SK_RST_REASON_TCP_STATE);
>  	tcp_done_with_error(sk, err);
>  
> -out:
>  	bh_unlock_sock(sk);
>  	local_bh_enable();
>  	if (!has_current_bpf_ctx())
>  		release_sock(sk);
> -	return ret;
> +	return 0;
>  }
>  EXPORT_SYMBOL_GPL(tcp_abort);
>  
> diff --git a/net/ipv4/tcp_ipv4.c b/net/ipv4/tcp_ipv4.c
> index ab0943e4fb2c..57b0e2003978 100644
> --- a/net/ipv4/tcp_ipv4.c
> +++ b/net/ipv4/tcp_ipv4.c
> @@ -3289,6 +3289,7 @@ static int bpf_iter_tcp_seq_show(struct seq_file *seq, void *v)
>  {
>  	struct bpf_iter_meta meta;
>  	struct bpf_prog *prog;
> +	bool listener = false;
>  	struct sock *sk = v;
>  	uid_t uid;
>  	int ret;
> @@ -3296,8 +3297,10 @@ static int bpf_iter_tcp_seq_show(struct seq_file *seq, void *v)
>  	if (v == SEQ_START_TOKEN)
>  		return 0;
>  
> -	if (sk_fullsock(sk))
> +	if (sk_fullsock(sk)) {
>  		lock_sock(sk);
> +		listener = sk->sk_state == TCP_LISTEN;
> +	}
>  
>  	if (unlikely(sk_unhashed(sk))) {
>  		ret = SEQ_SKIP;
> @@ -3319,6 +3322,12 @@ static int bpf_iter_tcp_seq_show(struct seq_file *seq, void *v)
>  	prog = bpf_iter_get_info(&meta, false);
>  	ret = tcp_prog_seq_show(prog, &meta, v, uid);
>  
> +	/* The prog may have aborted the listener, see tcp_abort().
> +	 * Close the children left in its accept queue here.
> +	 */
> +	if (listener && sk->sk_state == TCP_CLOSE)
> +		inet_csk_listen_stop(sk);
> +
>  unlock:
>  	if (sk_fullsock(sk))
>  		release_sock(sk);
> -- 
> 2.43.0

Reviewed-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
Tested-by: Juan Agustin Niccolini <juanagusnicco@gmail.com>
