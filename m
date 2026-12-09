Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796809750;
	b=0uWjJ14zbDJPg4jJq+FSMhTKnhKRbZe8UJoU0Bh+zNEMgoVS3zqtblavRL0g6AasewoF
	 FjMV/TVLNQ2X/8Ytl3FW/za8uI+HaWVyjXV95sX963/1OqN6PYx5N2gCXVxbIzDJs9jDO
	 QkBiLnUVnXUbJ6RmkUZcOFKWnoCW8GgyRwuvyvdR/mmEptRGNZS4SybHN/PBkMFCGlJY6
	 18/M0MT1BreGdGJnB4yckqcYjr7QYs2StKYcdN4DiXPWitJzJM4jK9XNGNHiJCOQSywxH
	 N+n4hT7ybb83vw0E80OlGA9hzBj/ymHzojcaNvL0jJhd2/rC90IrFQb5ter8aBrdO6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796809750;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=f6Yb0FQkZ4yVBACZlyWaoS3urMYxVUnfRdp6bNZS1xs=;
	b=Hq7xCVChEMxxtTasIGWoVAwdE10gaUNXMjFmj8No6VXmYPISPN2xu8XYKQmYlZgGqZry
	 /quWoGCs20g4dq4dsHHqB5cmJRY0lGPqWiux1/1abPZ55hfCMmISQRZ4/Ft0agK6VSiDZ
	 xMCtfGZLgiNIFU+tM6RRZKPaCAWmIcxNIVWMXoJiLpob7rkJvYjnV+VhuuJV096oXrZjG
	 MF03ZrK9hBBkeQ9weIC8D+mexH7msfRqfdduuc35xeffJ09zbQC6gT4nvfPsvmTN+zIFw
	 ShFFqx93g4f8XfvxAo0guS+le2rabZKf8gsMUXCwsyfbFS7iPDmOA3BpgxaRW10Hkkw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VED3T6Hu;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B1282606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 09:49:10 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=VED3T6Hu
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 41F551F00936;
	Wed,  9 Dec 2026 09:49:10 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796809750;
	bh=f6Yb0FQkZ4yVBACZlyWaoS3urMYxVUnfRdp6bNZS1xs=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=VED3T6HuuVUKEGZxDuNx4ljevBrsHh1ELOrNz0sDJQ0l1Y3ey7O4ShDKKqFzcEzmq
	 9/BJ36Txozt8CXQzxG0D5xXsjoaoMA4yN0odVlw8hLlTqzLB3c0iW+UTiGDnkdHNTR
	 uiun6KozOTPgarcVVFbtAdqZ8ihecaIK3LQmFMpSqwF+5kFgcBkabLBoDVMb8nwVgG
	 DS96msA7rhYQ+pQfq6d/NYQASCCi679EqAEJakhu6um4MfzQPOdwN6C9V5f6o7nvac
	 VylkGbSDl5kmqK1rMcDRjN8HsabDTNasniyGbRAnz58K1+2zVWfFzp35XfOoLgDB5c
	 Q1So9N442FQow==
Message-ID: <sashiko-outbox-258438@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH 1/3] bpf, sockmap: Fix recvmsg() stall on an empty UDP
 datagram
Reply-To: sashiko-reviews@lists.linux.dev
To: "Feng Yang" <yangfeng59949@163.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261209093013.813650-2-yangfeng59949@163.com>
References: <20261209093013.813650-1-yangfeng59949@163.com>
 <20261209093013.813650-2-yangfeng59949@163.com>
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
Date: Wed, 09 Dec 2026 09:49:09 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [Medium] bpf, sockmap: redundant ingress_lock in udp_bpf_recvmsg() hot
  path
- [Medium] bpf: udp_bpf_recvmsg() loops forever on empty UDP before
  backlog fix
--

commit 45285e13dbc716ca90ac9c85cba664ed30d447fc
Author: Feng Yang <yangfeng@kylinos.cn>

bpf, sockmap: Fix recvmsg() stall on an empty UDP datagram

This commit checks for a zero-length sk_msg at the head of
psock->ingress_msg in udp_bpf_recvmsg(), dequeues and frees it unless
MSG_PEEK is set, and returns 0 instead of letting sk_msg_recvmsg() fail
with -EFAULT.

> diff --git a/net/ipv4/udp_bpf.c b/net/ipv4/udp_bpf.c
> index ad57c4c9eaab6..83f46cb39ec8a 100644
> --- a/net/ipv4/udp_bpf.c
> +++ b/net/ipv4/udp_bpf.c

[ ... ]

> @@ -83,6 +84,17 @@ static int udp_bpf_recvmsg(struct sock *sk, struct msg=
hdr *msg, size_t len,
> =20
>  	lock_sock(sk);
>  msg_bytes_ready:
> +	msg_rx =3D sk_psock_peek_msg(psock);

[Severity: Medium]
Does this add a redundant spin_lock_bh(&psock->ingress_lock) round-trip
to every udp_bpf_recvmsg() hot-path call?

sk_psock_peek_msg() takes and releases psock->ingress_lock, and for every
non-empty datagram execution immediately calls sk_msg_recvmsg() ->
__sk_msg_recvmsg(), which peeks the queue again.  This increases
contention on ingress_lock with RX softirqs in sk_psock_queue_msg().

Checking for an empty head sk_msg only on the copied =3D=3D -EFAULT path
after sk_msg_recvmsg(), as tcp_bpf_recvmsg_parser() does for FIN
messages, would avoid the extra lock acquisition on the non-empty path.

> +	if (msg_rx && !msg_rx->sg.size) {
> +		if (!(flags & MSG_PEEK)) {
> +			msg_rx =3D sk_psock_dequeue_msg(psock);
> +			kfree_sk_msg(msg_rx);
> +		}
> +		release_sock(sk);
> +		ret =3D 0;
> +		goto out;
> +	}
> +
>  	copied =3D sk_msg_recvmsg(sk, psock, msg, len, flags);
>  	if (!copied) {

[Severity: Medium]
Can consuming the zero-length sk_msg here turn an empty UDP datagram into
an unkillable infinite loop in udp_bpf_recvmsg() before the backlog fix
is applied?

When an empty UDP skb is queued on psock->ingress_skb (for example via a
BPF_F_INGRESS redirect), sk_psock_backlog() currently treats the 0 return
from sk_psock_skb_ingress_enqueue() as EPIPE, clears SK_PSOCK_TX_ENABLED,
and exits without dequeuing the skb.

Previously, udp_bpf_recvmsg() returned -EFAULT cleanly.  Once this patch
dequeues the empty sk_msg, the next blocking udp_bpf_recvmsg() sees
psock_has_data() stay true for the stuck ingress_skb, skips sleeping in
udp_msg_wait_data(), and spins at msg_bytes_ready holding lock_sock(sk).

That loop never drops lock_sock(sk) or psock->refcnt, so SIGKILL cannot
stop the task and close() deadlocks, causing soft lockups on
non-preemptible kernels.

Commit "bpf, sockmap: Do not stop forwarding on a skb without data" fixes
this later in the series, so ordering it before this patch would avoid
breaking git bisect and standalone -stable backports.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261209093013.8136=
50-1-yangfeng59949@163.com?part=3D1
