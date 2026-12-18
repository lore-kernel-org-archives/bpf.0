Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797593728;
	b=e+XzLsmRh2vn+jTzjdNfDGWXup4zrevONjQy0edsqt/DItZ09iI1ltGlEmAZ2dSNtTQT
	 4fWIljDvbmB4whapxqXO2rq09xwpUZkCfG8z4HsfiBT94AH4x1eAp8lrFnOYG6U3LZHj7
	 qJAxHZkZhm/kIGhO8Jt83KnMWyWqUEC76ZWhdund1O1AaLmz0iafWny+ekQscnBeGPHdG
	 vEGlz7ccaR/z3w/USgc389a5AunjrKRmYt6qG+a3vFgpTbJTU93aVrE/OTlTzhSMUMLkj
	 cs7FU2+zMuh401xcgfOD+W//oKuniaPtQu5bu5zB1JWOO85e7EJkI4yArGc3DmXPRHg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797593728;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=imbknEw46clcTz3BmWV4LGPK9jND+U4etF3KSsqXVcw=;
	b=Ti9VRPv8NeQzR/GbG335BqeB2l05gISrp9Dp1kGlY1oL1FPVjV6qQ4783IB1lGjCJVj7
	 9Y/P8b784Se8lixTdOiu9iiUZrDfRlXoqFrO1WRdk1SsirqVXtyHgcUGBuU9+7wGy6kbR
	 K9M5BsTA/B2pffQFpk0CqSW7hKjAX34UrVGSX+TsoiXaHmhtxfrhBf+WFgef7JtBu9xVs
	 A7ZfpeyJIfi2pOKzyKsGJI50mVrKxk6qBrGx45cTsaoIwtUS/H1jOyCa2z4lwxhd5vZnx
	 +7svHEk2+GVv4tjTGdTTQkO/F640IdFJrYrFyz/2nrmYhIaoUVmh57XQjEko/ea47sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDhxjyJN;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 52E12606A32E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 11:35:28 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=EDhxjyJN
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D12BB1F000DC;
	Fri, 18 Dec 2026 11:35:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797593727;
	bh=imbknEw46clcTz3BmWV4LGPK9jND+U4etF3KSsqXVcw=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=EDhxjyJN+/VJdOKnqlV+PZyrn2PIzl9AMKdp6eiQqq0vTGHIYh/TmbZ3nRgGacmyu
	 kP4F/VH2TJYGQf/xIjVmp7hMPZT2D/IfGdUBznU878skgMDwqpFu3XFqhJO0KvbQaf
	 MTk/QBrPePUO2TFUTC+Pm0WlkDw/ymmnnvdlI1GYizyY8UlM7uaKTJ8t+NsyViFHWQ
	 R8GP7vJIBY2eYphqUNi5lCf3fzOKLgqAUu6QeTBBWV39ZkPbUpdtv9ThxYP6zmoRME
	 g+6jtWbI1ZRkoLJMFVAzpsSwny+x0dH+UjILdk/O8InHDpJ590YhkGPNUEZrdA/6TG
	 KOmlQGRCC4OJw==
Message-ID: <sashiko-outbox-277454@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 2/2] io_uring/net: allow filtering on BIND
 address
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zixin Wang" <w1355457260@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261218-b4-io-uring-sendmsg-bind-v2-2-8846c0e6e83c@gmail.com>
References: <20261218-b4-io-uring-sendmsg-bind-v2-0-8846c0e6e83c@gmail.com>
 <20261218-b4-io-uring-sendmsg-bind-v2-2-8846c0e6e83c@gmail.com>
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
Date: Fri, 18 Dec 2026 11:35:26 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] io_uring/net: unpinned fd lookup in io_sockaddr_bpf_family()
  bypasses BPF
- [High] io_uring/net: io_bind_bpf_populate() misparses dual-stack
  AF_INET6 SCTP binds
- [High] io_uring/net: io_populate_sockaddr_bpf_ctx() hides AF_UNSPEC
  L2TPv3 IPv6 sends
- [Medium] io_uring/net: io_populate_sockaddr_bpf_ctx() zeroes port/IP
  for AF_SMC sockets
- [Medium] io_uring/net: io_populate_sockaddr_bpf_ctx() breaks
  ADDR_PRESENT UAPI contract
--

commit 7e3ac02d6cabeaf5a1eabc6e24fd92dde8798d71
Author: Zixin Wang <w1355457260@gmail.com>

io_uring/net: allow filtering on BIND address

This commit wires IORING_OP_BIND into the io_uring BPF sockaddr filter
context by adding io_bind_bpf_populate() and registering it in
io_issue_defs[].

> diff --git a/io_uring/net.c b/io_uring/net.c
> index bac11857dcca6..e306cecb88c10 100644
> --- a/io_uring/net.c
> +++ b/io_uring/net.c
> @@ -1920,6 +1920,14 @@ void io_send_bpf_populate(struct io_uring_bpf_ctx =
*bctx, struct io_kiocb *req)
>  				     iomsg->msg.msg_namelen, false);
>  }
> =20
> +void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb=
 *req)
> +{
> +	struct io_bind *bind =3D io_kiocb_to_cmd(req, struct io_bind);
> +	struct sockaddr_storage *ss =3D req->async_data;
> +
> +	io_populate_sockaddr_bpf_ctx(&bctx->bind, req, ss, bind->addr_len, true=
);
> +}

[Severity: High]
Can the unpinned fd lookup in io_sockaddr_bpf_family() be bypassed with a
linked SQE?

io_submit_sqe() runs io_uring_run_bpf_filters() right after io_init_req(),
while req->file is still NULL.  io_sockaddr_bpf_family() looks up
req->cqe.fd without assigning req->file, and io_assign_file() resolves the
fd again later at issue time.

A single thread can link IORING_OP_SOCKET (with IOSQE_IO_LINK) ahead of
IORING_OP_BIND on a fixed slot holding a decoy AF_UNIX socket.  The filter
sees AF_UNIX and leaves port and address zeroed, then the linked SQE
overwrites the slot with an AF_INET or AF_INET6 socket before bind runs.

This deterministically bypasses BPF filtering for IORING_OP_BIND and the
shared SEND/SENDMSG paths.

[Severity: High]
Does passing is_bind =3D true misparse AF_INET sockaddrs on dual-stack
AF_INET6 SCTP sockets?

When is_bind is true, io_populate_sockaddr_bpf_ctx() forces family to
sock_family (AF_INET6) and skips the dual-stack switch used for sends.
However, sctp_inet6_af_supported() accepts AF_INET sockaddrs when
IPV6_V6ONLY is disabled, and sctp_sockaddr_af() accepts any addr_len >=3D 1=
6.

For a 16-byte sockaddr_in, the SIN6_LEN_RFC2133 check fails and hides both
port and address.  For addr_len >=3D 24, sin_addr is skipped as sin6_flowin=
fo
and trailing caller bytes populate v6_addr, letting a caller spoof an
allowed IPv6 address while binding a forbidden IPv4 address.

[Severity: Medium]
Will io_populate_sockaddr_bpf_ctx() leave port and IP zeroed for AF_SMC
sockets?

smc_sock_alloc() sets sk->sk_family to PF_SMC even though smc_bind() and
MSG_FASTOPEN smc_sendmsg() delegate AF_INET and AF_INET6 sockaddrs to
clcsock.  io_populate_sockaddr_bpf_ctx() then sets family to AF_SMC and
skips IP extraction, leaving port and address zeroed for BPF filters.

[Severity: High]
Does io_populate_sockaddr_bpf_ctx() hide the destination address for
AF_UNSPEC sends on AF_INET6 L2TPv3 sockets?

In the AF_INET6 AF_UNSPEC case, io_populate_sockaddr_bpf_ctx() returns
early whenever sock_type !=3D SOCK_RAW.  However, l2tp_ip6_protosw uses
SOCK_DGRAM, and l2tp_ip6_sendmsg() accepts l2tp_family =3D=3D AF_UNSPEC and
sends to lsa->l2tp_addr.

Returning early leaves bctx->send all zero with
IO_URING_BPF_SOCKADDR_F_ADDR_PRESENT clear, making the request look like a
connected-peer send without msg_name and bypassing BPF destination filters.

[Severity: Medium]
Can io_populate_sockaddr_bpf_ctx() violate the UAPI contract for
IO_URING_BPF_SOCKADDR_F_ADDR_PRESENT?

move_addr_to_kernel() in io_bind_prep() accepts addr_len =3D=3D 1.  On a va=
lid
socket, addr_len < sizeof(sa_family_t) leaves flags as 0, yet family takes
sock_family and io_populate_sockaddr_bpf_ctx() writes non-zero sctx->family
and sctx->addr_len with IO_URING_BPF_SOCKADDR_F_ADDR_PRESENT clear.

Conversely, when addr_len >=3D sizeof(sa_family_t), sock_family is 0, and
ss->ss_family is AF_UNSPEC, the early return on !family leaves sctx->flags
and sctx->addr_len zero even though an address was supplied.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-io-urin=
g-sendmsg-bind-v2-0-8846c0e6e83c@gmail.com?part=3D2
