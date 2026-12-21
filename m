Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797812761;
	b=1gTmfdnrpqA0pyhKQVQuKi1tIvdLZGJB0UM86vfN57DG0vQnuufDoFEanVlb1xFjhgqZ
	 d1qKVuJSAt8tqHtt+hzPh9UmXnQi8LUsMWB9sziXMHMmyiU+Z55xx/7NtzblRJqT98iEu
	 6idhJKWtqXOBok7CViHCqQjeVmEXV+nPHTfmseyq59qEmeq1ge1Rg2NbnrcPde0nYsfbo
	 RljYZij1zImribJyiJVVX7u16z9GTRxhylkOuUG9vZNMoJAYhqkedCcu/scZ2HisPPfsq
	 Q1AZ+hDVUA0WPXvvJy7mlgZ3yoIhlLExhCsqQp9Qpav9e7NOAqTj4hN1XFV+Lx1mOnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797812761;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dghWHsyBteX6Ns+rm/8bdy73bmSy1ZKYk39VaHs8YXA=;
	b=udG9IT7KPrGK+LWctb1is3zsnhh1KjxZlg2iw7tD6EKfq2lwh6kgStyYxZIvB9FT/XBQ
	 IaRxjVXrC1a88b5gBY94IbgpULLKlmTxE5U6HIMkEequWQobfxn5+WbX8focVF3mw49ZO
	 NvPAupf4eAWptWrKD2OiiqDH4UE1fPeEVuAIcf6X+UfrvqUQAn9bbejfR8CajEpzJzgqm
	 OaIMy8DYcw1n7f0jJi2a4J3k0um3bTCEKsGgMofy1jSqm7uDBWzY2L4QEZ4L2SkEvM1S4
	 Ji2r/aNdEIX7eu2slLaPkOo+PhTX7da58tVLlqBG9nrKDKIT7YDxcdi38h0n2ZDgh1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="Ra/NsESJ";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1D1E606A31A
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 00:26:00 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=Ra/NsESJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 8A57B1F000D9;
	Mon, 21 Dec 2026 00:26:00 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797812760;
	bh=dghWHsyBteX6Ns+rm/8bdy73bmSy1ZKYk39VaHs8YXA=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=Ra/NsESJSI9ihMTg8YEqWxKFwaxkDUgP0jAV2P271BDXwtbvkJkhPvdG6jhLopRgd
	 bqcb7T3p7j+L+Tnmldp1jkE7G0aZvoEvI7VnV7MD2gxg40tZYyFPgmuNiO1TJNKluC
	 0BLFvnPNJ+wTOAxcUbGGSvb7g3h4HnayVthXSTGjr3j1ctf7+hMc2tiNJF6b41sQtO
	 1RNe+7q4mKisCwEBZr1jB43R4V/nMU9EUY+p6EPOUc9D84G6dovODpnuX2L6WpggND
	 22dDsA5GenC2KJHNETcVEZJhKfVQJi9Q4WhC/7tX1oIXSPrQBuAUOE2G1Tgs3Uh9oB
	 vX6JD9Mq22UMQ==
Message-ID: <sashiko-outbox-280747@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net] tcp: fix race with a child's owner in
 inet_csk_listen_stop()
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261220002537.114902-1-jiayuan.chen@linux.dev>
References: <20261220002537.114902-1-jiayuan.chen@linux.dev>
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
Date: Mon, 21 Dec 2026 00:26:00 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] tcp: obsolete has_current_bpf_ctx() guard left in
  inet_csk_listen_stop()
--

commit 138974910831523e92a7ee14040edef0d5a54368
Author: Jiayuan Chen <jiayuan.chen@linux.dev>

tcp: fix race with a child's owner in inet_csk_listen_stop()

This commit takes the child socket's lock with lock_sock_nested() in
inet_csk_listen_stop() before closing or migrating unaccepted children, and
defers calling inet_csk_listen_stop() from tcp_abort() to
bpf_iter_tcp_seq_show() when invoked from BPF context.

> diff --git a/net/ipv4/inet_connection_sock.c b/net/ipv4/inet_connection_s=
ock.c
> index 1404f2132e84c..395fdad0a6216 100644
> --- a/net/ipv4/inet_connection_sock.c
> +++ b/net/ipv4/inet_connection_sock.c

[ ... ]

> @@ -1574,6 +1581,7 @@ void inet_csk_listen_stop(struct sock *sk)
>  		reqsk_put(req);
>  		bh_unlock_sock(child);
>  		local_bh_enable();
> +		release_sock(child);
>  		sock_put(child);
> =20
>  		if (!has_current_bpf_ctx())

[Severity: Low]
Can this has_current_bpf_ctx() guard around cond_resched() be removed now?

With tcp_abort() deferring inet_csk_listen_stop() to bpf_iter_tcp_seq_show()
after the prog returns, inet_csk_listen_stop() no longer runs in BPF contex=
t.

The loop also calls lock_sock_nested() unconditionally, so the guard added =
by
eaab8cab451b ("tcp: Skip cond_resched() in inet_csk_listen_stop() under BPF
context") is now dead code and contradicts the sleeping requirement.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261220002537.1149=
02-1-jiayuan.chen@linux.dev?part=3D1
