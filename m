Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797333387;
	b=rz9PUnaNPG/gznq3zU3iWwQ9sgztODC4T39O9dUCHoypu5T7Mng6zT8GqfESYQ4BVTyh
	 RaLQ3nTBTPGUnOhxkU8+LwcdNfrdY8tMp/lEvtXKCLX0Qt614v1WeLHZF+zO3u66gLPlv
	 1NpLZreosUN6YhX2Tob5hyxuCe1PZCopCJV4DfAQdNG4pUZ+3+y+1eno0PsmMNVpEJ4ew
	 xIq1ik/ZjvH0s7swNq0M9If5Au/smPCeDT8uza42iZgTZz9aewBHSswvtY6QFNMCJwGaC
	 pVkphyC4RLIlNJr5TOWscD13UALiIL8DqwCFTrSJHq0nLcNAqU3G3ZmmkHx+lWaHfNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797333387;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=mthw3gStASjMZa4WGtuvJQzlQi+CuWNp5H1HYV8ps4E=;
	b=1Olk9M6L/E0iIH2tuJChY3zM+0aS2KzevZbrj4FC5D6pbSsQg+5IJt8M3bf0Q49T5Jjt
	 1XWiSovUP5EpH6YpW/he8jNkupik4OOt/kn31oD1YPUgc4Mv9AJeFuEV7kh2ySDahbLHf
	 12RoEJMlW2Rrm0MRk0sYBBDciGgncRPOHPkBrH+BKeCso63+Ui5FHRLuic5JICx8Nr8DY
	 nAR7lyGBcPqeuB5iHf64z1T95fletMr6B9FRSc3WZBg4DA5z1mmlUXA7/SNhyXrZ312wf
	 iV+gnYkGDLrxM/ngCB8vbEpS0jTB+CrwyzAkyGojNRRuRChy/FtZD4VUt3QVqJgZgZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YoUIxehD;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 62A83606A326
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 11:16:27 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YoUIxehD
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 1F8E21F01569;
	Tue, 15 Dec 2026 11:16:27 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797333387;
	bh=mthw3gStASjMZa4WGtuvJQzlQi+CuWNp5H1HYV8ps4E=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=YoUIxehDHw/ZKvLp0VhyR8Jb96gWLo3Lw1U3XmGWf0WzJgQVab/TacntW2IX2U3qg
	 799gQgGO3BHuqISLQ3/rVO0/f8LWHyII4m03zVJjVt+4Dhhc5iwPSRls4Uy+4B6HDB
	 bs6ItjDRrjAbIpr0lucWy/Q9RUUr8W2W0KDb7WaTQ43z+/J2DFWUjwnYr++J4+Xf0q
	 Z+awrn9HfeaYk+yQRf8d8Hkv3UzaPSzHSWM3a8niEARDpqaRVbsyVjOwv7p7Y1zTid
	 iARKa46zQmg3gO+1hOIfSTywK/SrQR5nlC92Xc/wyYcoKT1SjfI2whehBZUZRMndj+
	 Qo3Z+NyeICUVA==
Message-ID: <sashiko-outbox-270471@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [RFC PATCH 3/3] io_uring/net: allow filtering on BIND address
Reply-To: sashiko-reviews@lists.linux.dev
To: "Zixin Wang" <w1355457260@gmail.com>
Cc: bpf@vger.kernel.org
In-Reply-To: <20261215-b4-io-uring-sendmsg-bind-v1-3-cfc3b2e4a8c2@gmail.com>
References: <20261215-b4-io-uring-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com>
 <20261215-b4-io-uring-sendmsg-bind-v1-3-cfc3b2e4a8c2@gmail.com>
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
Date: Tue, 15 Dec 2026 11:16:26 +0000

Thank you for your contribution! Sashiko AI review found 2 potential
issues to consider:
- [High] io_uring/net: io_bind_bpf_populate() bypassed via AF_UNSPEC and
  raw sockets
- [High] io_uring/net: io_sendmsg_bpf_populate() bypassed on UDP via
  AF_UNSPEC
--

commit 09e03383c4cbfc07ee6861f30e01ff86b024d867
Author: Zixin Wang <w1355457260@gmail.com>

io_uring/net: allow filtering on BIND address

This commit adds BPF filter context population for IORING_OP_BIND using the
shared io_uring_bpf_sockaddr layout.

> diff --git a/io_uring/net.c b/io_uring/net.c
> index 2c027708cb019..1c59c7435be84 100644
> --- a/io_uring/net.c
> +++ b/io_uring/net.c
> @@ -1818,6 +1818,14 @@ void io_sendmsg_bpf_populate(struct io_uring_bpf_c=
tx *bctx, struct io_kiocb *req
>  				     iomsg->msg.msg_namelen);
>  }

[Severity: High]
Can a caller bypass IORING_OP_SENDMSG destination filtering on an IPv4 UDP
socket by passing sin_family =3D=3D AF_UNSPEC?

In commit "io_uring/net: allow filtering on SENDMSG destination",
io_sendmsg_bpf_populate() leaves bctx->sendmsg zeroed when no msg_name is
supplied (a send to the already-connected peer).  Passing msg_name with
sin_family =3D=3D AF_UNSPEC produces the same all-zero context.

udp_sendmsg() accepts AF_UNSPEC and still uses the caller-supplied
destination address and port:

net/ipv4/udp.c:udp_sendmsg() {
    ...
	if (usin->sin_family !=3D AF_INET) {
		if (usin->sin_family !=3D AF_UNSPEC)
			return -EAFNOSUPPORT;
	}

	daddr =3D usin->sin_addr.s_addr;
	dport =3D usin->sin_port;
    ...
}

This lets an unprivileged caller send UDP datagrams to arbitrary IPv4 hosts
and ports even under a strict allowlist filter that permits
connected-socket sends.

> +void io_bind_bpf_populate(struct io_uring_bpf_ctx *bctx, struct io_kiocb=
 *req)
> +{
> +	struct io_bind *bind =3D io_kiocb_to_cmd(req, struct io_bind);
> +	struct sockaddr_storage *ss =3D req->async_data;
> +
> +	io_populate_sockaddr_bpf_ctx(&bctx->bind, ss, bind->addr_len);
> +}

[Severity: High]
Can a caller bypass IORING_OP_BIND address and port filtering on IPv4
sockets via AF_UNSPEC or raw sockets?

io_populate_sockaddr_bpf_ctx() only populates port and v4_addr when
ss->ss_family is AF_INET, leaving them zeroed for all other families.
Unlike connect(), __inet_bind() accepts AF_UNSPEC with INADDR_ANY and still
binds sin_port:

net/ipv4/af_inet.c:__inet_bind() {
    ...
	if (addr->sin_family !=3D AF_INET) {
		/* Compatibility games : accept AF_UNSPEC (mapped to AF_INET)
		 * only if s_addr is INADDR_ANY.
		 */
		err =3D -EAFNOSUPPORT;
		if (addr->sin_family !=3D AF_UNSPEC ||
		    addr->sin_addr.s_addr !=3D htonl(INADDR_ANY))
			goto out;
	}
    ...
}

Passing sin_family =3D=3D AF_UNSPEC with INADDR_ANY therefore presents
family =3D 0 and port =3D 0 to the BPF filter while binding 0.0.0.0:sin_por=
t on
IPv4 TCP/UDP sockets (ping and SMC sockets behave the same way).

Similarly, raw_bind() in net/ipv4/raw.c ignores sin_family altogether, so a
caller with an IPv4 SOCK_RAW socket can pass an allowed family such as
AF_UNIX to bypass an allowlist and bind an arbitrary IPv4 address.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261215-b4-io-urin=
g-sendmsg-bind-v1-0-cfc3b2e4a8c2@gmail.com?part=3D3
