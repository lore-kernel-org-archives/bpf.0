Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796891168;
	b=iRGmDN8WqeSzUZLJmGYpGbaxTsZ79eizr0MLfPU7l3R8xtmptXkC+jaqWmRJ2Kh9kn+Z
	 f+EfIsozmI7LkVR69MQCYHnNGQ4QBdzYuHQYhuA+f9JMG++iL0f17I2T8GiwHjRbd15n8
	 4QOZLnkEUzTHvvUXvBI1ikrI9bJaq6n7udnCs7Z/V5+DrIQD+Ym2yen2EPZQds0XDqlXd
	 sx0tvKf++21k8nCGpLXzyVoOwWP0Zocg6ZgrmZb+Soww3K3wCFZAsfOEooI/7T5PSikzW
	 xHmNi+MPz9bmCnmjcAP4sjsaI8+C0I41E4alfphdmGkOmY6aWVS/uHcS5sgFkk94j7g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796891168;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=dTNWCWeY5c2vrCs8DsPH7HxkAaJW28KxmLb3C6Ym3yk=;
	b=BHv/yONfj3PWM4e5jKHz7liXucl0wDyNfCibzS/Vo5s24KxGP3KBarS43fgHVJUlqf1P
	 W1BJhdydxbZ9BHc6DR1Dcxyf4wAQwzCTAk4wWsdxIMjHjadx5XtwsyReFWiSsVwIhL4uo
	 8/IHKcEWIPepLa+cOKsZNAb10ChdXgZtPovyfMaTwnBgCZVK7OjdN0/wbKM6XVAt8oAga
	 h7MFfZ8d5vtWaVkpYSifR0P7AN2vadwyxLwj4iM1SHdgxsbGYfiFEd8efwR01gTmCSjNJ
	 smDuJ1xgNlVASenC4ksvGqmwM9XahtjTfoWK6YlsnoMR+29FcenthJdXGYO23pNGBcQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRblDOsJ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AA558606A331
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 08:26:08 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=gRblDOsJ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 752601F00A04;
	Thu, 10 Dec 2026 08:26:08 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796891168;
	bh=dTNWCWeY5c2vrCs8DsPH7HxkAaJW28KxmLb3C6Ym3yk=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=gRblDOsJ2Srb1+3Iz1jD1ck8Uqp7ANqK/GJxSjJBQmmkseVvdi8s4lMFHM+U5xJh1
	 YgwqS6twHk9ogkuyuNEiN6YNNf8keATd1yOvpDIeDyWeghjiv0NwhZ9gtTGcAZ8HN3
	 b7HZLPPbHWr3gyMFncs9eqXVt3rgDKyN81ILF5lKRNUooTKZao58dk5Fs6lSdipEhU
	 r1FNIo4sstfpHELKSdAnV/IMK5+4GBIfahNij8HVu3pm8c0SAS74aU1GiH9B8rt+un
	 DhP7g08onHb1W2ttcSA/gK7Cw1WGWTvfuPdWn7NALH81Ph8SFQfyl+DkrDwy42sUe9
	 8+GpiHJIs56hQ==
Message-ID: <sashiko-outbox-260525@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v2 1/3] bpf, sockmap: Do not stop forwarding on a skb
 without data
Reply-To: sashiko-reviews@lists.linux.dev
To: "Feng Yang" <yangfeng59949@163.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261210080717.714793-2-yangfeng59949@163.com>
References: <20261210080717.714793-1-yangfeng59949@163.com>
 <20261210080717.714793-2-yangfeng59949@163.com>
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
Date: Thu, 10 Dec 2026 08:26:08 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [High] bpf: sk_psock_handle_skb() enqueues unconsumable 0-byte ingress
  sk_msg
--

commit 82a5bc5605a4fa21f29ceacb008b892bf79a5c4b
Author: Feng Yang <yangfeng@kylinos.cn>

bpf, sockmap: Do not stop forwarding on a skb without data

This commit skips egress sending for zero-length skbs in
sk_psock_handle_skb() and updates sk_psock_backlog() to treat a zero
return with len =3D=3D 0 as completed instead of reporting an error and
clearing SK_PSOCK_TX_ENABLED.

> diff --git a/net/core/skmsg.c b/net/core/skmsg.c
> index 4089901a95812..bb90e873d2bdb 100644
> --- a/net/core/skmsg.c
> +++ b/net/core/skmsg.c
> @@ -651,6 +651,8 @@ static int sk_psock_handle_skb(struct sk_psock *psock=
, struct sk_buff *skb,
>  			       u32 off, u32 len, bool ingress)
>  {
>  	if (!ingress) {
> +		if (!len)
> +			return 0;
>  		if (!sock_writeable(psock->sk))
>  			return -EAGAIN;
>  		return skb_send_sock(psock->sk, skb, off, len);
> @@ -732,6 +734,8 @@ static void sk_psock_backlog(struct work_struct *work)
>  						schedule_delayed_work(&psock->work, 1);
>  					goto end;
>  				}
> +				if (!ret && !len)
> +					break;
>  				/* Hard errors break pipe and stop xmit. */
>  				sk_psock_report_error(psock, ret ? -ret : EPIPE);
>  				sk_psock_clear_state(psock, SK_PSOCK_TX_ENABLED);

[Severity: High]
Can leaving zero-length ingress skbs enabled here wedge psock->ingress_msg
and grow psock->ingress_skb without bound on non-UDP sockets?

sk_psock_handle_skb() only skips len =3D=3D 0 on egress, so a zero-length
AF_UNIX or UDP datagram redirected with BPF_F_INGRESS into an AF_UNIX or
TCP socket still queues a zero-length sk_msg via
sk_psock_skb_ingress_enqueue() and returns 0.

In __sk_msg_recvmsg(), sge->length =3D=3D 0 leaves copy =3D=3D 0 and returns
-EFAULT without dequeuing msg_rx, so every later recvmsg() returns
-EFAULT.

Commit "bpf, sockmap: Fix recvmsg() stall on an empty UDP datagram" fixes
udp_bpf_recvmsg(), but unix_bpf_recvmsg(), tcp_bpf_recvmsg(), and non-FIN
paths in tcp_bpf_recvmsg_parser() still leave the empty sk_msg stuck at
the head of psock->ingress_msg.

Because sk_psock_backlog() now keeps SK_PSOCK_TX_ENABLED set, subsequent
redirected skbs fill ingress_msg past sk_rcvbuf; sk_psock_backlog() then
spins rescheduling psock->work every jiffy on -EAGAIN while
sk_psock_skb_redirect() appends skbs to ingress_skb without bound.

Should zero-length ingress skbs be skipped for non-UDP sockets, or should
the other protocol recvmsg paths dequeue zero-length sk_msg entries too?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210080717.7147=
93-1-yangfeng59949@163.com?part=3D1
