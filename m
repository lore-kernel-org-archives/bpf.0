Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797402098;
	b=lk7zOmZe3BB1Xc2PVRacAo6o87Cw5QIQk8YY/LmKwPLc1uabHOU3rj57XSC8iq0MRTGq
	 dxTAyyoKldtc7vMY52X2yGI+Z+xefrTRHkukqUWO2AO678dTl8E3Az9fPggoqK2RPVCTN
	 QkQy0gJZrHWaJNx2LT7jz0GuGHpeODN1tY41JhpecA8LQoX4X3t4fXpzVV5ECn/Z0UYi+
	 nxXrIrVJEsIIbR4MzAS3Quyl/qRhTnwqyQ5gN7l97zgjFL9FN3FQPudXpk/6OK+ZY5Ufb
	 JtG2UUywgmyEVsdK2C/Zr51H/pQHdPk+eGEfYs0UPtcIPdaNQKyV4U+qVQXGbOlGjTw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797402098;
	h=Received:DKIM-Signature:Content-Type:MIME-Version:Message-Id:
	 In-Reply-To:References:Subject:From:To:Cc:Date;
	bh=h5YGrUi2BZQoJAdIO53k42QfLQisuXge7h/B0qDXShw=;
	b=5ovpR7gM6QCIFocPwHsmXUeT0b7WHDMVeuuRIT5aAbfFfWprGMzwHnP7f7UwOsaT9lB1
	 qxuNdwSOmtlqQjOeOR92DTwuzW3rziD5pLRMkd/P8SxqcEfa3dmWxdsXplP6X+chZsinc
	 tKD5qKcT+N29aatijBFUq3v9bjl4WS/8Ah4zzb+ejqys+WA4TNB1JjhUZEAsW/flqPgc9
	 7tDufsGsmwR/7aq7H6DgKoU3UAH0qwAaCa7z6vER7glaF2YbAiQKYcqrDVdDhzie6qhyQ
	 4f4+r5oRmqfsXYlfpWH3OUM00pEHRwNHuZz8ZoU8JHKv1D9kkAy+0FubEyP/FoR+Lew==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqeK6AfF;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CB686606A31D;
	Wed, 16 Dec 2026 06:21:38 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=kqeK6AfF
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 13D991F01562;
	Wed, 16 Dec 2026 06:21:35 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797402098;
	bh=h5YGrUi2BZQoJAdIO53k42QfLQisuXge7h/B0qDXShw=;
	h=In-Reply-To:References:Subject:From:To:Cc:Date;
	b=kqeK6AfF2uN7R1V3QjTtRr2RSHu95nUt3Ro9/2OPyRVV1RoseulIzW+Wm+sfQwxHY
	 iEYij4euuoIx3NumVGY6r0IeF+uCB/3Cf4X4VMNiGCkcn2yhfkwmK2ylNmRSquBREG
	 HAHKeWmSdTx6MOaq8z+GQ2rO2wEoPM8uQI/gVFL4r2c1U2A57Pn1vSBKdathRNzeUC
	 CB+VkGsRYCXTdJ8Sb9tEihcczHFsmG4wU3KAq43HKBJr9Yh6Icm1bDSi6/H3xolp24
	 qjdcy+AyiaK7sEZ3rM32G4kKUhVZMGjecGR4qBNjs0tBRENkSndnR+mG4uHegXZwIf
	 yFo65e3+Zs5Qw==
Content-Type: multipart/mixed; boundary="===============4685393467154227912=="
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Message-Id: <3b275892e0e16971a2c103aba3cafc96243f7e5b3d3314c4d2c7d5caaa5e459b@mail.kernel.org>
In-Reply-To: <20261216054342.1697307-4-kuniyu@google.com>
References: <20261216054342.1697307-4-kuniyu@google.com>
Subject: Re: [PATCH v1 bpf 3/3] selftest: bpf: Parse 3WHS ACK for Passive TFO.
From: bot+bpf-ci@kernel.org
To: kuniyu@google.com,ast@kernel.org,daniel@iogearbox.net,andrii@kernel.org,eddyz87@gmail.com,memxor@gmail.com
Cc: edumazet@kernel.org,ncardwell@google.com,davem@davemloft.net,kuba@kernel.org,pabeni@redhat.com,willemb@google.com,martin.lau@linux.dev,ameryhung@gmail.com,horms@kernel.org,kuniyu@google.com,kuni1840@gmail.com,bpf@vger.kernel.org,netdev@vger.kernel.org,ast@kernel.org,andrii@kernel.org,daniel@iogearbox.net,martin.lau@kernel.org,eddyz87@gmail.com,yonghong.song@linux.dev,mason@kernel.org,ihor.solodrai@linux.dev
Date: Wed, 16 Dec 2026 06:21:35 +0000 (UTC)

--===============4685393467154227912==
Content-Type: text/plain; charset="us-ascii"
MIME-Version: 1.0
Content-Transfer-Encoding: 7bit

> selftest: bpf: Parse 3WHS ACK for Passive TFO.

TL;DR: Test issue: wait_for_estab() polls only ~100 ms, but the client's
delayed ACK may take up to 200 ms, so the new hdr_opt_tfo subtest may fail or
be flaky.

> diff --git a/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c b/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c
> --- a/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c
> +++ b/tools/testing/selftests/bpf/prog_tests/bpf_tcp_ops_hdr.c

[ ... ]

> +static int wait_for_estab(int fd)
> +{
> +	struct tcp_info info;
> +	socklen_t len;
> +	int i;
> +
> +	for (i = 0; i < 100; i++) {
> +		len = sizeof(info);
> +		if (getsockopt(fd, SOL_TCP, TCP_INFO, &info, &len))
> +			return -1;
> +		if (info.tcpi_state == TCP_ESTABLISHED)
> +			return 0;
> +		usleep(1000);
> +	}
> +
> +	return -1;
> +}

Can this loop time out before the 3WHS ACK arrives?  It waits only about
100 ms (100 x usleep(1000)) for the passive TFO child to reach
TCP_ESTABLISHED.

fastopen_connect() does a blocking sendto(MSG_FASTOPEN), and settimeo()
gives it a non-zero SO_SNDTIMEO.  So tcp_sendmsg_fastopen() ends up in
inet_wait_for_connect() with sk_write_pending incremented:

    sk->sk_write_pending += writebias;
    while ((1 << sk->sk_state) & (TCPF_SYN_SENT | TCPF_SYN_RECV)) {
        release_sock(sk);

The SYN-ACK is processed from that release_sock(), and
tcp_rcv_synsent_state_process() sees sk_write_pending:

    if (sk->sk_write_pending || ...) {
        inet_csk_schedule_ack(sk);
        tcp_enter_quickack_mode(sk, TCP_MAX_QUICKACKS);
        tcp_reset_xmit_timer(sk, ICSK_TIME_DACK, TCP_DELACK_MAX, false);
        goto consume;
    }

All of "TFO" went out in the SYN, so the client has no data to carry the
ACK.  The ACK is therefore held until the delayed-ACK timer fires,
TCP_DELACK_MAX (HZ/5, 200 ms) after the SYN-ACK.

accept(), recv() and memcmp() take microseconds, so wait_for_estab() gives
up after roughly 100 ms, before the ACK arrives and before the parse_hdr
hook can run.  Would the subtest fail most of the time, or be flaky, even
on a kernel with the preceding fixes?

The existing fastopen_estab() test in tcp_hdr_options.c doesn't hit this
because it calls shutdown(), whose FIN carries the ACK.

Could the test poll for well over 200 ms (for example 1-3 s), or use
MSG_DONTWAIT or a non-blocking client socket so that tcp_send_ack() runs
immediately?

[ ... ]


---
AI reviewed your patch. Please fix the bug or email reply why it's not a bug.
See: https://github.com/kernel-patches/vmtest/blob/master/ci/claude/README.md

CI run summary: https://github.com/kernel-patches/bpf/actions/runs/49730057614
--===============4685393467154227912==--
