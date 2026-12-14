Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797258929;
	b=wHtNVb1qkq3Y1qMwh7q7a/VutX/TiSJr50RlSWXgZEcClIMzMKfbBdZim8r1U3CnwvYJ
	 UbH6q2EpHWCpr+FA1v5xkbq5H2wZEPA+7+RRGinU6Fm7YwknIGfdZhqBMIrMGHYgZM4ay
	 /UvY9MUnAjKLM4e3QVFR7LRkjzZ4jdi2NPo1VhWiVuz83bD4L4S5xhp11MTOUnUoGT2/N
	 7R8Ht8cDgbgveAr+jNZUE10YIb+LVtpBdOdzgYYojmIOxYhSnDqOGwPj0IiUsWuBhSMR2
	 +Ek97HnkYBxjV0GQIWgrMn8o4j3kjV8qtXob3uIYBHmA4F1iURp9kb4rUZ0CE6O+bfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797258929;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=9TsPfpXqJlzbqmjZXc1nZ8GEJBjBnRiMiwLlelJcdk8=;
	b=CV8vEYm3DmCm6otg+fsvxByl6zWSns2nHQYeIloTPdf5n2rAuWxoepcOYeqtbG9RniDL
	 0RE//cLWUbXoQDtAROJYWdbIgyFymSR+oDu0b7sCJcCQBKbQX6xFqRq4rmkFgJ7eFxgR7
	 i3pfhlEi1sxcQKXREeJo98/UpGSB7twRdizk6wX9n4nRw67qge+zZfHkN1dx7+6IfeaU7
	 OAPE42XwdxCH/LgCmCWD1Q9b8rbWq+jeDbBshGdtqdzVmvP8JWjabvXLfoHUJV7W1fyOD
	 rFBXMYJavsjeWNg1lzErIABNyByMC9Q3kuMnJb1JRGSPIkarfWdQfp8bzVDOe6yfxIw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ov5FiPjx;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3817D606A334
	for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 14:35:29 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=ov5FiPjx
Received: by smtp.kernel.org (Postfix) with ESMTPSA id CE0F41F00936;
	Mon, 14 Dec 2026 14:35:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797258928;
	bh=9TsPfpXqJlzbqmjZXc1nZ8GEJBjBnRiMiwLlelJcdk8=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=ov5FiPjxDvPMSBjbUO1AveKmtPbyWKum3owYyPjvB7sdK3gzozTqThHpPxogY6dVO
	 l39jzruABnHvin0rY0K7JxrOEk6vcktMftgQaT2c50KBh0sSYY5Vq33UUfys6c9QWZ
	 TcCRORlKGM2vlMIbA7opQGeA+Crn5W+mbvfi9qVqHTmT8uDB7RHyd8ut9h690jfAEK
	 QBzdr7XlOG6D+6RWPtA8kHEJuLvJbOlhbROEAWLTcpPFtUirxhZfP2lddwTveo1BgA
	 ilc42+AFwk2t/MxWOo3aR9zNEUybEQsj6hVQJAvsMnYhq/hna0+Kke7Rtry8Hw8xZR
	 nHNmgYyi13TVQ==
Message-ID: <sashiko-outbox-268712@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH net-next v5 06/16] ipv4: udp: split IPv4 specific logic
 into udp_ipv4.c
Reply-To: sashiko-reviews@lists.linux.dev
To: "Fernando Fernandez Mancera" <fmancera@suse.de>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261213142444.4623-7-fmancera@suse.de>
References: <20261213142444.4623-1-fmancera@suse.de>
 <20261213142444.4623-7-fmancera@suse.de>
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
Date: Mon, 14 Dec 2026 14:35:28 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] ipv6: udp: missing CONFIG_IPV4 guard in udpv6_pre_connect()
--

commit 1e77bf897841b3c4393b3c9c712ba1c6f8410ad4
Author: Fernando Fernandez Mancera <fmancera@suse.de>

ipv4: udp: split IPv4 specific logic into udp_ipv4.c

This patch splits IPv4-specific UDP functions and udp_prot out of
net/ipv4/udp.c into net/ipv4/udp_ipv4.c built under CONFIG_IPV4, and adds
CONFIG_IPV4 guards for IPv4 call sites in af_inet.c, udp_bpf.c, and
net/ipv6/udp.c.

> diff --git a/net/ipv6/udp.c b/net/ipv6/udp.c
> index 83268f92b06c7..f9f80fea76166 100644
> --- a/net/ipv6/udp.c
> +++ b/net/ipv6/udp.c

[ ... ]

> @@ -1534,7 +1536,7 @@ int udpv6_sendmsg(struct sock *sk, struct msghdr *m=
sg, size_t len)
>  			msg->msg_name =3D &sin;
>  			msg->msg_namelen =3D sizeof(sin);
>  do_udp_sendmsg:
> -			err =3D ipv6_only_sock(sk) ?
> +			err =3D (!IS_ENABLED(CONFIG_IPV4) || ipv6_only_sock(sk)) ?
>  				-ENETUNREACH : udp_sendmsg(sk, msg, len);
>  			msg->msg_name =3D sin6;
>  			msg->msg_namelen =3D addr_len;

[Severity: Medium]
Does udpv6_pre_connect() in net/ipv6/udp.c also need a CONFIG_IPV4 guard?

net/ipv6/udp.c:udpv6_pre_connect() {
    ...
	if (uaddr->sa_family =3D=3D AF_INET) {
		if (ipv6_only_sock(sk))
			return -EAFNOSUPPORT;
		return udp_pre_connect(sk, uaddr, addr_len);
	}
    ...
}

With CONFIG_IPV4 disabled and a CGROUP_INET6_CONNECT program attached,
inet_dgram_connect() calls udpv6_pre_connect() before
__ip6_datagram_connect() rejects AF_INET with -EAFNOSUPPORT.

An AF_INET connect() on an AF_INET6 UDP socket can then return -EINVAL on
a short sockaddr or run CGROUP_INET4_CONNECT BPF programs on an IPv6-only
kernel.

Guarding this branch with !IS_ENABLED(CONFIG_IPV4) || ipv6_only_sock(sk)
matches __ip6_datagram_connect() and lets udp_pre_connect() move into
net/ipv4/udp_ipv4.c.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261213142444.4623=
-1-fmancera@suse.de?part=3D6
