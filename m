Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797594012;
	b=xTCs3Uzi+6QjWfZX87z7Tp0igLykGCEgHpxfdCxjQzuxb2bro9mbvwHWDg94sZEaGf6T
	 8AsOYLt3HpttSvAPU389gPwwGspcG9PdvEMihDMIxBp5XjbOEnxaiYE4HyWFg5dGzE3i1
	 ChyZ4jnt874hKQSKdgT3SVeMpRqCdiLuTDkvbg2Vy/+58ewOsBzQFjSwF86cBYBNKlPEF
	 r7CkSFIX03QUHyvBwu7F4QPt2KC5bklktNMyZIRLoZurzEfojKlmc+fvBFMa1VVeSwQmG
	 rN6Pe5EGFXNJved6R6mJl2pZw5HSyz9mcIkiCOG4TQTelMOmTEn2vig3a/YVh/grddA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797594012;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=eMnve0KmMoPYazkh9dhDKdMWYMJj33xtDg7qZ5JKU9E=;
	b=bsbHpenMFy1butrllYLrAD7uTPrea3NlKPO+Gj8Wh2l4kzn//axfFuv75AKy1ktC4Mo4
	 Ae9Rw54apqAp3IpBR/Z64y56XGNYcZB45qoGLuIy9cdGQCi6T3/P9T/A970kR3dA0g0Vw
	 PGOnH6M5+mxiqa0oIzw7J0+aDmdbLQfHawjjigrEAIz4boicd+FlPpF7nSGN8XdKQSPV+
	 CdnYI5cNI6aQpqGuZvOvfTTmIMJC2NscMCB68urSp2iKoSfkKrQyoh5YLUAWgdF9oBjG6
	 d/1Eg8CV65tbMV968GxrG8alRtaZ8lQCcJiuzU0MJe3rx6vQ8Bs+HWImoynGBjrSwOg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYwLDIYR;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5CA60606A32E
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 11:40:12 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=KYwLDIYR
Received: by smtp.kernel.org (Postfix) with ESMTPSA id E546D1F000D9;
	Fri, 18 Dec 2026 11:40:11 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797594012;
	bh=eMnve0KmMoPYazkh9dhDKdMWYMJj33xtDg7qZ5JKU9E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=KYwLDIYRqBclA20Zqv3IDDZmn1wqo3DT6m6zUzLPuUdBnSivX1MrCMS6KrMmKZmJt
	 4pNskd1m/VJ3qsydHNd/LBq4b5NW7/4Exn0dmhACLGt6apIY22XgKE/ql5xnR+pjV5
	 wwsABuKxQF7eXrmLaMF5TE9rHAPs/GcH4cBp5Yz8FO39/YKAmRSa8B7RsURIN7uBIq
	 kP+4ktHC9XJYneR+GFq6RUxW65KYiknTald5j7WEpDHu5lRkHC+AOUy5Wn3KTaDwdO
	 S4n9YhdlJaJSLmfiKDOpnW5fsR7E07r6WF6cUCbB+a5hpaTfpEDYF6eD3UCCCO6U06
	 SmE6EOnOJrFdg==
Message-ID: <sashiko-outbox-277471@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH v2 1/2] io_uring/net: add send sockaddr filter
 context
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zixin Wang" <w1355457260@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261218-b4-io-uring-sendmsg-bind-v2-1-8846c0e6e83c@gmail.com>
References: <20261218-b4-io-uring-sendmsg-bind-v2-0-8846c0e6e83c@gmail.com>
 <20261218-b4-io-uring-sendmsg-bind-v2-1-8846c0e6e83c@gmail.com>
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
Date: Fri, 18 Dec 2026 11:40:11 +0000

Thank you for your contribution! Sashiko AI review found 5 potential
issues to consider:
- [High] io_uring/net: TOCTOU in io_sockaddr_bpf_family() bypasses send
  BPF filters
- [High] io_uring/net: AF_UNSPEC on IPv6 L2TP SOCK_DGRAM bypasses send
  BPF filter
- [High] io_uring/net: is_bind forces AF_INET6 on dual-stack SCTP IPv4
  bind
- [Medium] io_uring/net: addr_len =3D=3D 1 violates ADDR_PRESENT invariant
  in BPF context
- [Medium] io_uring/net: redundant fget()/fput() per SQE in
  io_sockaddr_bpf_family()
--

commit db59bd67e560cdb5f343cbc7b86cc8556ecfb4b7
Author: Zixin Wang <w1355457260@gmail.com>

io_uring/net: add send sockaddr filter context

This commit adds struct io_uring_bpf_sockaddr and populates BPF filter
context for the destination address of SEND, SEND_ZC, SENDMSG, and
SENDMSG_ZC requests.

> diff --git a/io_uring/net.c b/io_uring/net.c
> index b0d508b772cee..bac11857dcca6 100644
> --- a/io_uring/net.c
> +++ b/io_uring/net.c
> @@ -1797,6 +1797,129 @@ void io_connect_bpf_populate(struct io_uring_bpf_=
ctx *bctx, struct io_kiocb *req
>  	}
>  }
> =20
> +static u16 io_sockaddr_bpf_family(struct io_kiocb *req, u16 *sock_type)
> +{

[ ... ]

> +	file =3D fget(req->cqe.fd);
> +	if (!file)
> +		return 0;
> +	sock =3D sock_from_file(file);
> +	if (sock && sock->sk) {
> +		*sock_type =3D READ_ONCE(sock->sk->sk_type);
> +		family =3D READ_ONCE(sock->sk->sk_family);
> +	}
> +	fput(file);
> +	return family;
> +}

[Severity: Medium]
Does this need a full fget()/fput() round-trip on every non-fixed-fd send
SQE with a destination address?

io_submit_sqe() runs io_uring_run_bpf_filters() before io_assign_file()
calls io_file_get_normal(), so this doubles fd-table lookups and atomic
file->f_ref RMWs per packet and increases cacheline bouncing when a socket
fd is shared across threads or rings.  Borrowing with fdget()/fdput() would
avoid the refcount pair when current->files is unshared, or assigning
req->file before running filters would avoid the second lookup altogether.

> +static void io_populate_sockaddr_bpf_ctx(struct io_uring_bpf_sockaddr *s=
ctx,
> +					 struct io_kiocb *req,
> +					 const struct sockaddr_storage *ss,
> +					 int addr_len, bool is_bind)
> +{
> +	u16 sock_family, sock_type, addr_family =3D 0, family;
> +	u8 flags =3D 0;
> +
> +	if (addr_len <=3D 0)
> +		return;
> +	if (addr_len > 255)
> +		addr_len =3D 255;
> +
> +	sock_family =3D io_sockaddr_bpf_family(req, &sock_type);

[Severity: High]
Can an IOSQE_IO_LINK chain or concurrent fd swap bypass the send BPF filter
because io_sockaddr_bpf_family() resolves req->cqe.fd at submit time
without pinning req->file?

io_submit_sqe() evaluates filters before earlier linked SQEs execute and
before io_assign_file() binds req->file at issue time.  A single-threaded
caller can link IORING_OP_FILES_UPDATE (replacing a fixed slot holding an
AF_UNIX socket with an AF_INET socket) to IORING_OP_SENDMSG with a blocked
IPv4 destination: at filter time io_sockaddr_bpf_family() sees AF_UNIX,
overrides family to AF_UNIX, and leaves port and v4_addr zero, after which
the linked update installs the AF_INET socket and the send reaches the
blocked destination.

The same submit-vs-issue mismatch lets a caller pass an AF_UNSPEC
sockaddr_in against an empty slot or AF_INET6 SOCK_DGRAM decoy and swap in
an AF_INET UDP socket before issue, leaving bctx->send all zero while
udp_sendmsg() still transmits to the supplied address; it also produces
sock_family =3D=3D 0 for legitimate IORING_OP_SOCKET -> IORING_OP_SEND* lin=
ks.

> +	if (addr_len >=3D (int)sizeof(sa_family_t)) {
> +		addr_family =3D ss->ss_family;
> +		flags =3D IO_URING_BPF_SOCKADDR_F_ADDR_PRESENT;
> +	}
> +
> +	if (is_bind) {
> +		family =3D sock_family ? sock_family : addr_family;

[Severity: High]
Should the is_bind branch also handle AF_INET sockaddrs on dual-stack
AF_INET6 sockets like the send path below it?

Dual-stack AF_INET6 SCTP sockets accept a 16-byte AF_INET struct
sockaddr_in in sctp_bind() -> sctp_do_bind() -> sctp_inet6_af_supported().
Forcing family to AF_INET6 causes the addr_len >=3D SIN6_LEN_RFC2133 check
(16 < 24) to fail, leaving sctx->port and sctx->v4_addr/v6_addr zeroed and
bypassing IPv4 bind filters.

[ ... ]

> +		case AF_UNSPEC:
> +			/*
> +			 * UDPv6 treats AF_UNSPEC as no destination (uses the
> +			 * connected peer), while rawv6 uses the sockaddr.
> +			 */
> +			if (sock_type !=3D SOCK_RAW)
> +				return;
> +			family =3D AF_INET6;
> +			break;

[Severity: High]
As reported by Jens Axboe on RFC [1], does returning early for all
non-SOCK_RAW AF_INET6 sockets still allow an AF_UNSPEC destination to
masquerade as an omitted address?

l2tp_ip6_protosw registers IPPROTO_L2TP on PF_INET6 as SOCK_DGRAM
(requiring no CAP_NET_RAW), and l2tp_ip6_sendmsg() accepts l2tp_family =3D=
=3D
AF_UNSPEC and transmits to lsa->l2tp_addr.  Returning early leaves
bctx->send all zeros, bypassing any send filter that allows connected
destination-less sends.  Limiting the AF_UNSPEC early return to protocols
known to ignore msg_name on AF_UNSPEC (such as UDP and UDPLite) would avoid
failing open for other SOCK_DGRAM protocols.

[ ... ]

> +	if (!family)
> +		return;
> +
> +	sctx->family =3D family;
> +	sctx->flags =3D flags;
> +	sctx->addr_len =3D addr_len;

[Severity: Medium]
Does addr_len =3D=3D 1 violate the IO_URING_BPF_SOCKADDR_F_ADDR_PRESENT
contract documented in include/uapi/linux/io_uring/bpf_filter.h?

move_addr_to_kernel() accepts 1-byte addresses, so addr_len =3D=3D 1 passes
addr_len <=3D 0 but skips addr_len >=3D sizeof(sa_family_t), leaving flags =
at 0
while writing a non-zero sctx->family from sock_family and sctx->addr_len =
=3D
1.  The UAPI header specifies that family, port, and address are zero
whenever IO_URING_BPF_SOCKADDR_F_ADDR_PRESENT is not set.

Conversely, when sock_family is 0 and addr_family is AF_UNSPEC, the
if (!family) return guard leaves IO_URING_BPF_SOCKADDR_F_ADDR_PRESENT and
addr_len zeroed, making an explicit AF_UNSPEC sockaddr indistinguishable
from an omitted destination.

[1] https://lore.kernel.org/r/7afef1af-73ed-4815-b961-ef96ff68a2e3@kernel.dk

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261218-b4-io-urin=
g-sendmsg-bind-v2-0-8846c0e6e83c@gmail.com?part=3D1
