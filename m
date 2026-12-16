Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797400781;
	b=KZxuDIsX6YYNB66VXslu4K2Y+amZglho8FSWZ4Klm+NHRR6xjzrPPkTgUX+UjHF0ECNv
	 aVkwVcF1CZVyYqumU+fSC1XSUKADzGOuLzOv/sBgY6OnMcj4WM0w+RGXMbhlYAXODlPZj
	 C/B0OTh8YoG/sU8ItWNOVULEwtjNFl7o8f9vnb8sGsK1bsXGflxFeBLQ5Pr4YUSGPzLjs
	 Ncdq7le5wdgfsESnhxu+0i6t2h/o9qDOX8Fk/IqSaKuGA1mjWCHuEug/sk2yiRC24uciB
	 YSGkheCvWPAijUb3zPyBxwMOurjZvXP6qU/jEZXMniwKTn2oQ0kCn4f1foLpBuZSTVg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797400781;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=qJMIGdnI9WQDN6IxGTlORvthaQzdT4+RNLaPrFPtDhI=;
	b=hBOvHCQW6kJaQHV+rFErSC9SZLOtZeBCAwgurZuEb4pGWMPV6o9Bh+o7LBk02rEcN9nh
	 z2ZVo3kq0bkjGKx0ANednhst14Yoyg04zFKZU95OBID18afZ7JOEO2xN2TMt8TOtCL8mq
	 h955tK4tOQyNTbeB9YQ+ZHa3V9qhTfhvaGYtGjcbyzaa0IfeIj35hyFe0Reu2svxjzN7k
	 Iuu0EWAQyFvirBRY1jwsQ1z5/zTLW2xyOczGiUq16YnW3+r9GD+wzln2YAIfjY11qBAfX
	 wbF7oZjlPc9zRbwpChIIokoyJcjnUY0t1ixs+nCwfF+Kdz8Snf0u/K3/1eN/xS8N2QA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="iQ4/fKG7";
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 29658606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 05:59:41 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=iQ4/fKG7
Received: by smtp.kernel.org (Postfix) with ESMTPSA id C66AE1F00936;
	Wed, 16 Dec 2026 05:59:40 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797400780;
	bh=qJMIGdnI9WQDN6IxGTlORvthaQzdT4+RNLaPrFPtDhI=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=iQ4/fKG7IH9F2WbUn8cD6q9d+3KphomE7EpKn0bpvaiueg69gQ+C3Ii6ZllDmUBEN
	 QrWSk+PGdUMiLC657Vw0G107iw5xxttTB5v5T0LkYRcsDili78JbCsJOXCNjVGsNIN
	 hESze29/kOlcK0iisI/oz92AYG3+QlaJa4GxSOLFErzG3HdXGJlAvBLpy2MRDkMZGs
	 Oh2WxcFAewUWSBqLihmHm0sJgye7jkvmIR7D73O8I69FwbTFZipJ74J/BzjlUm2nwk
	 T8c1nu1gIspOMsss/PdVhtGgT3aWlj9+M+zlTzD+if6QEg/vCuEMrYv3788y/zqb7n
	 4hut4mswpd+lw==
Message-ID: <sashiko-outbox-272232@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH v1 bpf 2/3] bpf: tcp: Don't skip bpf_tcp_ops_parse_hdr()
 for 3WHS ACK of Passive TFO.
Reply-To: sashiko-reviews@lists.linux.dev
To: "Kuniyuki Iwashima" <kuniyu@google.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261216054342.1697307-3-kuniyu@google.com>
References: <20261216054342.1697307-1-kuniyu@google.com>
 <20261216054342.1697307-3-kuniyu@google.com>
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
Date: Wed, 16 Dec 2026 05:59:40 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: tcp: parse_hdr() runs before tcp_ack() on passive TFO
--

commit cb58dd1832564d7dfc5293e8d70dd3c51cdf58b0
Author: Kuniyuki Iwashima <kuniyu@google.com>

bpf: tcp: Don't skip bpf_tcp_ops_parse_hdr() for 3WHS ACK of Passive TFO.

This commit updates bpf_tcp_ops_parse_hdr() so that it does not return
early in TCP_SYN_RECV when tp->fastopen_rsk is set, allowing the
parse_hdr hook to run for Passive TFO connections.

> diff --git a/net/ipv4/tcp_input.c b/net/ipv4/tcp_input.c
> index 1c6dfd73d9ec0..1041f6bbee2da 100644
> --- a/net/ipv4/tcp_input.c
> +++ b/net/ipv4/tcp_input.c
> @@ -224,15 +224,18 @@ static void bpf_tcp_ops_parse_hdr(struct sock *sk, =
struct sk_buff *skb)
>  	if (!cgroup_bpf_enabled(CGROUP_TCP_SOCK_OPS))
>  		return;
> =20
> +	tp =3D tcp_sk(sk);
> +
>  	switch (sk->sk_state) {
>  	case TCP_SYN_RECV:
> +		if (rcu_access_pointer(tp->fastopen_rsk))
> +			break;
> +		fallthrough;
>  	case TCP_SYN_SENT:
>  	case TCP_LISTEN:
>  		return;
>  	}

[Severity: Medium]
Can this invoke bpf_tcp_ops.parse_hdr on an ACK with an invalid ack_seq
before the 3WHS completes?

For a Passive TFO socket in TCP_SYN_RECV, tcp_check_req() skips ack_seq
validation when fastopen is true and returns sk for any in-window ACK.
tcp_rcv_state_process() then calls tcp_validate_incoming(), which runs
bpf_tcp_ops_parse_hdr(), before calling tcp_ack().

If tcp_ack() then rejects that packet with an RST, the socket stays in
TCP_SYN_RECV after parse_hdr has already run.  A BPF program that clears
WRITE_HDR_OPT or PARSE_HDR_OPT_ALL in parse_hdr will stop writing
options on SYN-ACK retransmissions and miss the real 3WHS ACK.

Calling bpf_tcp_ops_parse_hdr() only after tcp_ack() succeeds in the
TCP_SYN_RECV fastopen path (around tcp_rcv_synrecv_state_fastopen())
would avoid running it on rejected packets.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261216054342.1697=
307-1-kuniyu@google.com?part=3D2
