Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400779;
	b=GHHVPjv5ZJqE+2nXUa5+YDDsXjAHl2Z+QWxxtkIUm48eq6/kuc1tRtyEvvrEMlocRU98
	 o3F2kqViNPXb/YJqXKPkaIkjNUoeR9AA8ZJLWd+u+0Wx37ZkuK+F3v8ZV+9Uvchn4YRrz
	 nvw3LwdmTTCaPqCuMRQtMHQWEMzW4ehqkpF9PS6WoBxnV5X8eoip7jm71j1G4tQ+nWFqS
	 5CLSBs3oSICwopJxOo6dUQYorJBbrIjrPhhOP7SjIkD1jWzIsKESdSbcg+5UzyObS3or6
	 z6otNHCW6qQk0+prf15vZDKL0zw/l9QT+4pcW8JgWJQ4v3/wFbbGdZ07jdeDcYOBRvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400779;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=GvmPzLoVGcXkHipAAnvc6//WsXeGXLxr7QNWKPP3P1g=;
	b=MOThi4LMnW5e6D1H8gVhPSj9z0P4CFeHRdDDUPM+xEbd0ko8f9yL5ouokL641lqLMKo+
	 Z3fO2pZxQWl/WwAnli8dX0gvDmHxtugGRBVg7qwbBhXEKzjHjwBA4HY66m5cO4EmKBlmw
	 xF6wLXslKolhfgrK54ueWsZ+fCGJaOPhAKn0O5FD0+YfmXz1l0BP39XQuQkCMT7zg3519
	 TvEeKecc91HXls1IMk/F4x89hoC/86gAWuJUqS2tZfAQiOHVaP0tJ35lPx3/x+/slQ/iD
	 Ielm6Bjrca+iFG5j1Rdjj+NLJy2nDjN0OC/l8d0RVHZ2i8mDmrmRGuVUGT/BokMLBpg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T4Glr24z;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9E7B3606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 05:59:39 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T4Glr24z
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 23DCD1F00936;
	Wed, 16 Dec 2026 05:59:39 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400779;
	bh=GvmPzLoVGcXkHipAAnvc6//WsXeGXLxr7QNWKPP3P1g=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=T4Glr24ztveOSUDRK5x2SJsp6pNoAgRd21h3Nos14dyllMoQkVcmOhlC9wXi7SleP
	 h1e84N/vA7SARY9lRn8BMPwgCtw/ZqLhikP0aONmkPSMa6V6H6yfvzEaE8Al57MwcO
	 ZT7bGZt5FO1Iv/IqafBTsR24QoR6rtTfKDc1JyOEql/o2SG4+dA6uEDSUnXDPbRJUF
	 DQt4yKQe7AxvK/8eHVZVi/+JrpL0UqzvpvUqYGzPTaiyVNOlt3HWkNt25vKTbk5zkg
	 er3J59tlwc4GfOxKRUk6+/6aleorouDNAqimHtIV0ero/er26mXtlgn9XP97x0TYfo
	 zvdwd21SSr8FA==
Message-ID: <sashiko-outbox-272231@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 bpf 1/3] bpf: tcp: Don't skip bpf_skops_parse_hdr()
 for 3WHS ACK of Passive TFO.
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuniyuki Iwashima" <kuniyu@google.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261216054342.1697307-2-kuniyu@google.com>
References: <20261216054342.1697307-1-kuniyu@google.com>
 <20261216054342.1697307-2-kuniyu@google.com>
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
Date: Wed, 16 Dec 2026 05:59:38 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: tcp: bpf_skops_parse_hdr() runs before tcp_ack()
  validates TFO ACK
--

commit fb9615dc425d4343a99b172d0e40c7250cffc5b7
Author: Kuniyuki Iwashima <kuniyu@google.com>

bpf: tcp: Don't skip bpf_skops_parse_hdr() for 3WHS ACK of Passive TFO.

This commit stops skipping bpf_skops_parse_hdr() in TCP_SYN_RECV when
tp->fastopen_rsk is set so that the 3WHS ACK on a passive TFO socket can be
parsed by BPF sock_ops programs.

> diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
> index 61f42203dd296..1c6dfd73d9ec0 100644
> --- a/net/ipv4/tcp_input.c
> +++ b/net/ipv4/tcp_input.c
> @@ -165,6 +165,9 @@ static void bpf_skops_parse_hdr(struct sock *sk, stru=
ct sk_buff *skb)
>  	 */
>  	switch (sk->sk_state) {
>  	case TCP_SYN_RECV:
> +		if (rcu_access_pointer(tp->fastopen_rsk))
> +			break;
> +		fallthrough;
>  	case TCP_SYN_SENT:
>  	case TCP_LISTEN:
>  		return;

[Severity: Medium]
Can this invoke BPF_SOCK_OPS_PARSE_HDR_OPT_CB on an unvalidated ACK before
tcp_ack() rejects it?

For passive TFO, tcp_check_req() skips ack_seq validation, and
tcp_rcv_state_process() calls tcp_validate_incoming() ->
bpf_skops_parse_hdr() before tcp_ack().  An in-window segment with a bad
ack_seq runs the callback before tcp_ack() rejects it with an RST.

Programs following test_tcp_hdr_options.c treat BPF_SOCK_OPS_PARSE_HDR_OPT_=
CB
as proof that the SYN-ACK reached the peer and clear their header-option
callback flags.  A bogus ACK can then cause retransmitted SYN-ACKs to omit
BPF options and the real 3WHS ACK to go unparsed.

Could bpf_skops_parse_hdr() be called after tcp_ack() validates the ACK,
such as in tcp_rcv_synrecv_state_fastopen(), instead?

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054342.1697=
307-1-kuniyu@google.com?part=3D1
