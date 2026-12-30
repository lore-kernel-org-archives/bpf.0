Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798617393;
	b=swue44l3+E7qHi3PfZM9qK6Awhtc+i6ohtqLxKxkvI3DHvvQXlWOYvKniLB7cv2lM8Ny
	 7HrAx8X8etXLkiKQMAHUhD1NdckIwp0Y/3oiltoW7fUoCG95Fl86SAyx0jWsm3lXLV1FL
	 DbOokqJM9zBJuGrHwRaKk99EJLJY2ThH4eeoFRt+0I/i1pQTtJUlPouzJ7GZ3bAPPIBVC
	 /kgAJ/hmfY10OCLs43b54EO/erVrWUTLvTJ2238FJc09/xKMsxvwgQLhXbGQortObEE/p
	 gB8g4L2Bvdc+0soAbma06x5JqFnSW3cUZl2o5nQfL/ratoxwe88xV5xe+yOCDHNCW1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798617393;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=cWz3kz7KN3xfLpk5A0GePW0U6qTY2kD/44jD7erawQI=;
	b=YPKjUC8+bRNZHbD2peRyq4LaBps7st1lj+8/Uq+c8ga5i0NPL9L/f/C3K4uo3AKuV4Ko
	 R7M3j7ybIdobYBvhz15pFADMu4A6glGVk/TAPFkjC1VhQCG4cVxMK27APHcRwyYF5fR5+
	 xyVSX/ztaGH3vhV/CocikjHXqSyGpswn8gBIImUyO3ixXTGWe5MrpYpQ95+dER3Jn7BJk
	 eJFcK8ADBN26DUF4VLWL2t8QSwMWu9WcwipWmbYhHBzTUjwmkZoYtW6TEkN24SZ0TPDx1
	 T91pZlKREoZ+efryFo7TaUh+zCE0Q+cMSkRmL8ZLkOxz5SsQzzbw626IBw694MDQ/vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GVWTlm5E;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A632E606A31F
	for <bpf@vger.kernel.org>; Wed, 30 Dec 2026 07:56:33 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=GVWTlm5E
Received: by smtp.kernel.org (Postfix) with ESMTPSA id D9EE91F000D9;
	Wed, 30 Dec 2026 07:56:32 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798617393;
	bh=cWz3kz7KN3xfLpk5A0GePW0U6qTY2kD/44jD7erawQI=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=GVWTlm5E9ksci4E8f2y6E0vKzN25T7HqcGtteA7ZblOqgiS7EmaMSJPSg4/hawDEB
	 AOQ6Ct7kVyFkd6j0LNK6aXLnavbjsBKdedjnqByxJUVikdnoJ2Oqq98Kt5SDnMezFh
	 aZ+cgwphdOVytOeydcQjS5jsdwCxL9FpS+BG3lqchgE52qmBNNmzEdZSqHBOzztune
	 8c9rgKHddrIJSKncfuCDDuk4okbO1H+maOq8aJexQoyYeh90GYjNcSenoPvqzMl+Rs
	 PdXTDUAhxsAcUf6JvOa/059k8HFsXjjhuRXLVx8Kfl37gJqx6/ktRi+ScK/lggItZb
	 nw5zcAAWDZCtw==
Message-ID: <sashiko-outbox-292449@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 1/3] bpftool: Reject empty options and extra
 arguments to net attach
Reply-To: sashiko-reviews@lists.linux.dev
To: "Xia Yan" <yanxia@cmss.chinamobile.com>, bpf@vger.kernel.org
In-Reply-To: <20261230075056.e221eceb261d1f51.fix@cmss.chinamobile.com>
References: <20261230075055.e221eceb261d1f51.cover@cmss.chinamobile.com>
 <20261230075056.e221eceb261d1f51.fix@cmss.chinamobile.com>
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
Date: Wed, 30 Dec 2026 07:56:32 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpftool: do_attach() empty-string workaround leaves is_prefix()
  broken
--

commit 1dadee78290ec338d934a66d1f97f070df7cb6f9
Author: Xia Yan <yanxia@cmss.chinamobile.com>

bpftool: Reject empty options and extra arguments to net attach

This commit rejects empty option strings and unexpected trailing arguments
in bpftool's net attach command before attaching a program.

> diff --git a/tools/bpf/bpftool/net.c b/tools/bpf/bpftool/net.c
> index dba28755d2849..24cdf3bb5b92e 100644
> --- a/tools/bpf/bpftool/net.c
> +++ b/tools/bpf/bpftool/net.c
> @@ -717,6 +717,11 @@ static int do_attach(int argc, char **argv)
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
Should empty-string rejection be handled in is_prefix() instead of adding a
local guard in do_attach()?

In tools/bpf/bpftool/main.c, is_prefix() only checks !pfx and strlen(str) <
strlen(pfx) before memcmp(), so an empty string still matches every keyword.
Even with this patch, a command like:

  bpftool net attach "" id "$xdp" dev lo

still matches "xdp" in parse_attach_type() and attaches the program, and the
same issue remains in prog_parse_fds(), net_parse_dev(), do_detach(), and
other bpftool parsers.

Checking !*pfx in is_prefix() would fix all keyword parsers at once and let
an empty attach option fall through to the existing error path in do_attach=
()
without the extra if (argc && !**argv) block.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261230075055.e221=
eceb261d1f51.cover@cmss.chinamobile.com?part=3D1
