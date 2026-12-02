Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796223650;
	b=lOucu0jmWqbW6xJALIY1xZgRIYUXkcDCumiguid3MK3d5dVOxK5x6YKc5c7lP3UbKq2T
	 OeVOdkoxRoNuYUWpO3xshpKGTjWhGediefZOyXGcYwP8J45EQO9jjOQGlXExqMHXDq/h8
	 PV+VsmQ74Rp0X0LCaq92tpWZd+jiyBx0yL5wHQeF+3P+5tfT6nKcQGkhWZwID0dPVnlg6
	 FIoUG+1cJ/q1Vi8i8Sy1x6WVY4DKGnjYIKqIDfZT4GZiOnvGDjY2/+ZBsmi4E43xOoSL3
	 WBi0VD54P3a9gSsZvpXGq1e7SUMrj/eXfcViDro12nknHvL0As8kF9dpgo7vfTLGSog==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796223650;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:Date;
	bh=8qL24At3/pCYf2pmFThL1IavX9FT2On16xLJd/MmGts=;
	b=xh9EFv+1a/7sLdx8h9tQCKtzzBGj/2ZWMddI8RcZpLELhAxE3MxRjB2hPTH/Q4RLkzQ9
	 llQjrJ7y90+Inld8qLLpeGOklvaWVwcFeYqr4WO9v4efE6qsIUQYjfUZiYHZY3iF3rfpl
	 5lsLOMi8SjxS6RuJlcOPI7EAws2iLRI3bw3FsZmLBd69sr2vja+K4+k2EQJK2zAzEib0t
	 7B46l0q4AXj7SpFgTk3KZWgYF0JGRxBPWBH3iXsEQZGVwrbB0tI7k17JdFPcmXn4XrJ14
	 RHrs9DmQONWemhjorAeIkX3gKvvWiBzoqXXYSfvZJNNwc3jD1rg2fHBuNC3MlSmB/Ww==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9DibMJe;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8A21606A325
	for <bpf@vger.kernel.org>; Wed,  2 Dec 2026 15:00:50 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=e9DibMJe
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 39F581F000C1;
	Wed,  2 Dec 2026 15:00:50 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796223650;
	bh=8qL24At3/pCYf2pmFThL1IavX9FT2On16xLJd/MmGts=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=e9DibMJemp/stzrudnW4ZBZdrLn9x7/6FNEV6hpXpGQ1GxvudQuIdmpDxsF4+eRk/
	 2EjFsuvuvoysoR8oTnBejpjRGi0fQjgtKyFb3TRpZIP8fkjCd1bOl3CQLEXWTsF2nd
	 sPBIV8LbbfcKy4J12oy4VKdgRI4wyEC1wZLMIfpRi7fX3/EcLprMgfXcRRKsDSDvOs
	 biPr0forRXv5M3TwKAw51juMHuIq0k2Q7dPz72gWxqMPS6d2bOU+BGWlHnBtJfoVOX
	 lpAbetoVnkzVuhe9l6YryIwvuV1RUnYsJkUEn2xowX7h7xNMmyWE0+lRo7iy5F9saf
	 beWWEVEHWA9LA==
Message-ID: <sashiko-outbox-246031@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf v3 1/9] bpf, sockmap: Fix copied_seq updates with
 strparser
Reply-To: sashiko-reviews@lists.linux.dev
To: "Jiayuan Chen" <jiayuan.chen@linux.dev>, bpf@vger.kernel.org
In-Reply-To: <20261202143337.400831-2-jiayuan.chen@linux.dev>
References: <20261202143337.400831-1-jiayuan.chen@linux.dev>
 <20261202143337.400831-2-jiayuan.chen@linux.dev>
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: quoted-printable
Date: Wed, 02 Dec 2026 15:00:49 +0000
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf, sockmap: double tp->copied_seq update in
  sk_psock_strp_read() on drop
--

commit be2f7daeee373229683cdb43d95e41c6b5f12935
Author: Jiayuan Chen <jiayuan.chen@linux.dev>

bpf, sockmap: Fix copied_seq updates with strparser

This commit updates tcp_bpf_recvmsg_parser() and tcp_bpf_strp_read_sock()
to advance tp->copied_seq by per-call deltas, restricts psock->ingress_bytes
accounting to sk_psock_skb_ingress_self(), and adjusts error and drop paths
in skmsg so strparser skbs are not double-counted.

> diff --git a/net/core/skmsg.c b/net/core/skmsg.c
> index 4089901a95812..5c730eb56bc06 100644
> --- a/net/core/skmsg.c
> +++ b/net/core/skmsg.c

[ ... ]

> @@ -1061,8 +1074,9 @@ static int sk_psock_verdict_apply(struct sk_psock *=
psock, struct sk_buff *skb,
>  	case __SK_DROP:
>  	default:
>  out_free:
> -		skb_bpf_redirect_clear(skb);
> +		/* tcp_eat_skb() checks the strparser bit, clear it after */
>  		tcp_eat_skb(psock->sk, skb);
> +		skb_bpf_redirect_clear(skb);
>  		sock_drop(psock->sk, skb);
>  	}

[Severity: Medium]
Can this double-count a dropped strparser skb in tp->copied_seq when
psock->progs.stream_verdict is NULL?

sk_psock_strp_read() only calls skb_bpf_set_strparser(skb) when prog is
non-NULL:

net/core/skmsg.c:sk_psock_strp_read() {
	...
	prog =3D READ_ONCE(psock->progs.stream_verdict);
	if (likely(prog)) {
		skb->sk =3D sk;
		skb_dst_drop(skb);
		skb_bpf_redirect_clear(skb);
		ret =3D bpf_prog_run_pin_on_cpu(prog, skb);
		skb_bpf_set_strparser(skb);
		ret =3D sk_psock_map_verd(ret, skb_bpf_redirect_fetch(skb));
		skb->sk =3D NULL;
	}
	sk_psock_verdict_apply(psock, skb, ret);
	...
}

If the socket is removed from a sockmap while strparser work is running,
the two paths race because they synchronize on different locks:

CPU0                                  CPU1
do_strp_work()
  lock_sock(sk)
  ...
  tcp_bpf_strp_read_sock()
    tcp_read_sock_noack()
                                      sock_map_delete_elem()
                                        ...
                                        write_lock_bh(&sk->sk_callback_lock)
                                        sk_psock_stop_verdict()
                                          psock->progs.stream_verdict =3D N=
ULL
      ...
      sk_psock_strp_read()
        prog =3D=3D NULL
        sk_psock_verdict_apply(..., __SK_DROP)
          tcp_eat_skb()
            tp->copied_seq +=3D skb->len
    tp->copied_seq +=3D psock->copied_seq - seq  <-- counted twice

Because BPF_F_STRPARSER is not set on skb when prog is NULL, tcp_eat_skb()
does not return early and adds skb->len to tp->copied_seq.
tcp_bpf_strp_read_sock() now adds its delta to tp->copied_seq instead of
overwriting it, advancing tp->copied_seq twice and pushing it ahead of
queued receive data or past tp->rcv_nxt.

Setting skb_bpf_set_strparser(skb) in sk_psock_strp_read() even when prog
is NULL (or before sk_psock_verdict_apply()) would ensure tcp_eat_skb()
skips the skb.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261202143337.4008=
31-1-jiayuan.chen@linux.dev?part=3D1
