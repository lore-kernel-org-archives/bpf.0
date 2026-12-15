Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333356;
	b=BOEXqR+stgKupd6lYifuBtfBHJk0F5cBn7Bv/2v+weuedQMRCp8+iyJyYw3n1hP09PRf
	 0/1eg6QbvgSnClzsqFSNCeBgdH5mfRimnXe2/lQr4iPyvRNvbgeAkddVR//SC9XiSpmgU
	 SLeXz3Yz2gvYslL9CGmRh9HuFQLW1zZpwELcOdOMWJDZkYWVh2FWC+pidZUSYmMslb9xB
	 z1idZNJQXLoKOlQdrmNfn83t26YpVSUsRKxCqFOcaTZjHbgM7nrQ/yryNyi8bYM7C1/71
	 pV5s6i4gOp9q2PmfZB36Vvey3uPTEB1LDd34vlI/cXfznG0ZWn674KRP4gKV9h3kHWA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333356;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=rw6JZzgaxgLZ+ZEDW1Ur5EwkoPjVoP1Xf65qQpbxRm4=;
	b=MBK4TZYyMEvAvr+DJsbcokTqNidAb/HX8eE0sDXVbhG4/oFii4aCPSWOHCny+GLXDANt
	 cpfrrsYFy3/LVBLGxdtSuYfeufxRzLk7GJOKuE1H7wIFBlxwhPdVX2yN7hwiNiM7S04ES
	 N4fyP6GsnXU0MuO2UNNT/taxfyQS3YCs/7kWFHnmcmxHWM4B/WoSsaYzevpgZUiZPogwo
	 2raZ9zpA96nqeFHe5DYE+7MbF9LcR7KYzNMqYs/7eZoiaeEDABBn/YbZ7gWOEEXcmZSy+
	 PS3N3vMtvqAMB3lor7zM9yMO/M6S8cFdoiMGyJuNKCmzjyXIh5mpyCqWk+xjNGQj0BQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cT12n8Lo;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3F9BD606A324
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 11:15:56 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cT12n8Lo
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 087021F01564;
	Tue, 15 Dec 2026 11:15:55 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797333356;
	bh=rw6JZzgaxgLZ+ZEDW1Ur5EwkoPjVoP1Xf65qQpbxRm4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=cT12n8Lop5QBW10JG3W6/t0dKA05wUGIH/8u8Wribxm69Jtv+WEJZ8aqOsJ9bEAtA
	 SMeSgOJ7HY4NrEW90WUXec6L8kPgaTDhMOySf1/aFq3D/NjlEAc7x2L8JEeQ0Q6A77
	 MESx7eBqxKGSrq9rgjAqLWHfsbjaLEfMeZQ8Q61x2KeRqtqJwfcD/h86zwruWRYVR+
	 G11H9n+la9p75mM3njKPr0dZznfWgT1n+lnSu8I1FhROTsciUDUs2iztVUnPpwbEFC
	 5c1BghST4z88+iUjj8rLzj6hPTUwd51XeyUo/r3Fi4DMtYXkyjXXOKZhtXU/pePfcN
	 QaqLXvyIEIjIA==
Message-ID: <sashiko-outbox-270470@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 2/3] io_uring/net: allow filtering on SENDMSG
 destination
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zixin Wang" <w1355457260@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261215-b4-io-uring-sendmsg-bind-v1-2-cfc3b2e4a8c2@gmail.com>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
 <20261215-b4-io-uring-sendmsg-bind-v1-2-cfc3b2e4a8c2@gmail.com>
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
Date: Tue, 15 Dec 2026 11:15:55 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] io_uring/net: sendmsg BPF context conflates omitted msg_name
  with AF_UNSPEC
- [Medium] io_uring/net: IORING_OP_SEND and SEND_ZC omit destination BPF
  filter context
--

commit 5bb35f283d77dfe0168a6240da425389d295f24e
Author: Zixin Wang <w1355457260@gmail.com>

io_uring/net: allow filtering on SENDMSG destination

This patch adds a sendmsg sockaddr union member to struct io_uring_bpf_ctx
and wires up BPF filter context population for IORING_OP_SENDMSG and
IORING_OP_SENDMSG_ZC using the shared sockaddr layout.

[ ... ]

> diff --git a/io_uring/net.c b/io_uring/net.c
> index a567ae42ec428..2c027708cb019 100644
> --- a/io_uring/net.c
> +++ b/io_uring/net.c
> @@ -1803,6 +1803,21 @@ void io_connect_bpf_populate(struct io_uring_bpf_c=
tx *bctx, struct io_kiocb *req
>  	io_populate_sockaddr_bpf_ctx(&bctx->connect, ss, conn->addr_len);
>  }
> =20
> +void io_sendmsg_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_ki=
ocb *req)
> +{
> +	struct io_async_msghdr *iomsg =3D req->async_data;
> +
> +	/*
> +	 * No msg_name means the destination is whatever the socket is
> +	 * already connected to, which is not part of this request.
> +	 */
> +	if (!iomsg->msg.msg_name)
> +		return;
> +
> +	io_populate_sockaddr_bpf_ctx(&bctx->sendmsg, &iomsg->addr,
> +				     iomsg->msg.msg_namelen);
> +}
> +
>  int io_socket_prep(struct io_kiocb *req, const struct io_uring_sqe *sqe)
>  {
>  	struct io_socket *sock =3D io_kiocb_to_cmd(req, struct io_socket);

[Severity: High]
Can an explicit AF_UNSPEC destination address bypass BPF filters that allow
an all-zero sendmsg context for already-connected sockets?

When msg_name carries ss_family =3D=3D AF_UNSPEC (0),
io_populate_sockaddr_bpf_ctx() leaves sctx->family, port, and address all
zero.  Without an address-present flag or addr_len in struct
io_uring_bpf_sockaddr, bctx->sendmsg is identical to an omitted msg_name.

An unprivileged caller on an unconnected IPv4 UDP socket can pass a
sockaddr_in with sin_family =3D=3D AF_UNSPEC and an arbitrary destination:

net/ipv4/udp.c:udp_sendmsg() {
    ...
	if (usin) {
		if (msg->msg_namelen < sizeof(*usin))
			return -EINVAL;
		if (usin->sin_family !=3D AF_INET) {
			if (usin->sin_family !=3D AF_UNSPEC)
				return -EAFNOSUPPORT;
		}

		daddr =3D usin->sin_addr.s_addr;
		dport =3D usin->sin_port;
    ...
}

Any policy permitting sendmsg.family =3D=3D 0 for connected sockets is then
bypassed on unconnected sockets, with no way to distinguish the two.
Exposing an addr_len or presence flag in struct io_uring_bpf_sockaddr
would let filters tell omitted msg_name apart from AF_UNSPEC.

[ ... ]

> diff --git a/io_uring/opdef.c b/io_uring/opdef.c
> index cf3aa2242cd76..ec91ce7168db5 100644
> --- a/io_uring/opdef.c
> +++ b/io_uring/opdef.c
> @@ -141,9 +141,11 @@ const struct io_issue_def io_issue_defs[] =3D {
>  		.pollout		=3D 1,
>  		.ioprio			=3D 1,
>  #if defined(CONFIG_NET)
> +		.filter_pdu_size	=3D sizeof_field(struct io_uring_bpf_ctx, sendmsg),
>  		.async_size		=3D sizeof(struct io_async_msghdr),
>  		.prep			=3D io_sendmsg_prep,
>  		.issue			=3D io_sendmsg,
> +		.filter_populate	=3D io_sendmsg_bpf_populate,
>  #else
>  		.prep			=3D io_eopnotsupp_prep,
>  #endif

[ ... ]

> @@ -443,9 +445,11 @@ const struct io_issue_def io_issue_defs[] =3D {
>  		.pollout		=3D 1,
>  		.ioprio			=3D 1,
>  #if defined(CONFIG_NET)
> +		.filter_pdu_size	=3D sizeof_field(struct io_uring_bpf_ctx, sendmsg),
>  		.async_size		=3D sizeof(struct io_async_msghdr),
>  		.prep			=3D io_send_zc_prep,
>  		.issue			=3D io_sendmsg_zc,
> +		.filter_populate	=3D io_sendmsg_bpf_populate,
>  #else
>  		.prep			=3D io_eopnotsupp_prep,
>  #endif

[Severity: Medium]
Should IORING_OP_SEND and IORING_OP_SEND_ZC also wire up filter_pdu_size
and filter_populate?

Both opcodes call io_send_setup(), which copies sqe->addr2 and
sqe->addr_len into the same kmsg->addr, kmsg->msg.msg_name, and
kmsg->msg.msg_namelen fields of struct io_async_msghdr read by
io_sendmsg_bpf_populate().

Leaving them unfiltered keeps the same unconnected-socket bypass of
IORING_OP_CONNECT filters open whenever a policy permits IORING_OP_SEND or
IORING_OP_SEND_ZC, and prevents restricting their destinations.

Naming the new union field sendmsg in struct io_uring_bpf_ctx also ties
the UAPI name to sendmsg instead of covering all four send opcodes.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-io-urin=
g-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com?part=3D2
