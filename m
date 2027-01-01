Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798809842;
	b=n1BmqOe3qdaHs8gXvq960lhUn+PnXFgyVEnysrSgnir+3/gRZGRQVbAkUAPNJQCatldz
	 cRI6ZgTcr3ZTQS1BeQ/TZwwNHxBHBTgLzRgMuIHSQHFQnIjlP8eI7VDtHJMUln8+qiaJg
	 Grq3eGFmgeEbjpdXLX13J0iQg2I7qkOeyGWF7urSuJSWryiyA5/xx+iNTGkC/KZg2oHAn
	 5rt8zZxBu5OrENdVT7h8ikpeN8wqZLQFCdvtYVBIfK8600yJ4o5c1RZ91Zu6LaFZdwQvo
	 J7dHPkAxwbXCFxEn2EY+JVeMnduBnld1olRY1eDy63ZGDNRXdOCQ/JVsPlU84TsSI4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798809842;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=VTKjzZWxUpq7cEs3R6FwHH5Vp8Lywltc6Z0b1nOVFjg=;
	b=sjyB/tFMcCLZEx2lUHvxyNCRXBXLdQZGwlOhKeAvnQyDYo/7OQ6XylqcL09rhQxQLIHT
	 O+59dnDqrbhyPCTWUmf7mI57z9RMpaIcLiXiKdDJmpGpOI7qqVXFkEO4m0qN2CIUiIcZE
	 riIfnEHIYHf8GC8Bh/0tpj1nIKqN1cGD2Vn4awNE85t8cmwXf4MSs19piIhQ9AYDDR2pC
	 BIEoYZs4f9D0kcDJab1ZgGckuE9C+Ua3eRJ5b2qgmcoyVeKLl7cBfNBAv5IQ9Qv/T2UPT
	 c6Hf6JEJmGRTmiS8SAgGJjW9syLzZkPGLXaZ9Q0qd4BLvPzP+Q+M48kYvB3nLGJr+0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YLje1iWZ;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id BC66F606A31F
	for <bpf@vger.kernel.org>; Fri,  1 Jan 2027 13:24:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=YLje1iWZ
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 447D71F000C4;
	Fri,  1 Jan 2027 13:24:02 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798809842;
	bh=VTKjzZWxUpq7cEs3R6FwHH5Vp8Lywltc6Z0b1nOVFjg=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=YLje1iWZDFmQ43VCeRDcEeGXIaEpWBL2cytqV3sXMOdgr76gWGj2Yiv3bEUUvuUnd
	 PfREWkRY/RWBHsoK9o5+pk0tRUR5vQ5SO1Lae8el5uHL5KUcvxCxs498p1X3mZRALT
	 jWnE+NX1pyz/PZdh6tAjHeaIRiIVmqURqrKN5i2V8aU+f+lqvAtfj075aNnQs2DN21
	 loGMagNDho0qEgixWayxU+P7VQkOysv3f4y4MCfsA8B33aVz7EuuLFlTcylNXRsfJZ
	 2EHSsaxmUff8BCxdQRpbLBan9VshkA67I24XsvpUjQ9oO7q7W8rxRtujxudk9o4+Tt
	 fInvaW8ktjhNw==
Message-ID: <sashiko-outbox-294727@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2 1/4] bpftool: Reject empty keywords in net
 attach and detach
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xia Yan" <yanxia@cmss.chinamobile.com>, bpf@vger.kernel.org
In-Reply-To: <20270101124819.822fd55ae1d04112.empty@cmss.chinamobile.com>
References: <20270101124817.822fd55ae1d04112.cover@cmss.chinamobile.com>
 <20270101124819.822fd55ae1d04112.empty@cmss.chinamobile.com>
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
Date: Fri, 01 Jan 2027 13:24:01 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpftool: ad-hoc empty-string checks in net.c instead of fixing
  is_prefix()
--

commit 008ba452b98ea678504f4fc7e0471efb2f275952
Author: Xia Yan <yanxia@cmss.chinamobile.com>

bpftool: Reject empty keywords in net attach and detach

This commit adds empty-string guards in tools/bpf/bpftool/net.c so empty
arguments are no longer matched by is_prefix() during net attach, detach,
show, and list parsing.

Link: https://lore.kernel.org/bpf/sashiko-outbox-292449@kernel.org/

> diff --git a/tools/bpf/bpftool/net.c b/tools/bpf/bpftool/net.c
> index dba28755d2849..6ea1bfce8a021 100644
> --- a/tools/bpf/bpftool/net.c
> +++ b/tools/bpf/bpftool/net.c
> @@ -93,6 +93,9 @@ static enum net_attach_type parse_attach_type(const cha=
r *str)
>  {
>  	enum net_attach_type type;
> =20
> +	if (!*str)
> +		return net_attach_type_size;
> +
>  	for (type =3D 0; type < net_attach_type_size; type++) {
>  		if (attach_type_strings[type] &&
>  		    is_prefix(str, attach_type_strings[type]))
> @@ -622,9 +625,10 @@ static int query_flow_dissector(struct bpf_attach_in=
fo *attach_info)
> =20
>  static int net_parse_dev(int *argc, char ***argv)
>  {
> +	const char *arg =3D **argv;
>  	int ifindex;
> =20
> -	if (is_prefix(**argv, "dev")) {
> +	if (*arg && is_prefix(arg, "dev")) {
>  		NEXT_ARGP();
> =20
>  		ifindex =3D if_nametoindex(**argv);
> @@ -633,7 +637,7 @@ static int net_parse_dev(int *argc, char ***argv)
> =20
>  		NEXT_ARGP();
>  	} else {
> -		p_err("expected 'dev', got: '%s'?", **argv);
> +		p_err("expected 'dev', got: '%s'?", arg);
>  		return -1;
>  	}
> =20
> @@ -707,6 +711,10 @@ static int do_attach(int argc, char **argv)
>  	}
>  	NEXT_ARG();
> =20
> +	if (!**argv) {
> +		p_err("empty program selector");
> +		return -EINVAL;
> +	}
>  	progfd =3D prog_parse_fd(&argc, &argv);
>  	if (progfd < 0)
>  		return -EINVAL;
> @@ -717,6 +725,11 @@ static int do_attach(int argc, char **argv)
>  		goto cleanup;
>  	}
> =20
> +	if (argc && !**argv) {
> +		p_err("empty attach option");
> +		err =3D -EINVAL;
> +		goto cleanup;
> +	}
>  	if (argc) {
>  		if (is_prefix(*argv, "overwrite")) {
>  			if (attach_type !=3D NET_ATTACH_TYPE_XDP &&

[Severity: Low]
Should empty strings be rejected in is_prefix() itself instead of adding
per-caller guards across net.c?

In tools/bpf/bpftool/main.c, is_prefix() checks !pfx but not !*pfx, so
an empty string matches whichever keyword is tested first.  None of the
is_prefix() callers rely on an empty string matching a keyword;
cmd_select() already handles an omitted subcommand before the loop.

Checking !*pfx in is_prefix() avoids duplicating four guards here and
keeps the standard expected-keyword error messages in prog_parse_fds()
and do_attach() instead of adding custom ones.

Leaving is_prefix() unchanged also leaves the same bug active elsewhere:
"bpftool net ''" still matches "show" in cmd_select(), and "bpftool
cgroup attach ... ''" still silently sets BPF_F_ALLOW_MULTI in
tools/bpf/bpftool/cgroup.c:do_attach().

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20270101124817.822f=
d55ae1d04112.cover@cmss.chinamobile.com?part=3D1
