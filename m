Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796934234;
	b=v3kM+M1fFRQSjvKGaWB5q+IfwDD2lm6BZpFonZDCs/His9jq+I0IHzaCfJsPzDb3IBRs
	 JDO2KTVbJQzHvNxnlI6iV06X3AR1O3gWOOk6FfetjogX9gOXmNz/L5gLaPsBgEaXl4Xux
	 rSuw2q1qcyRhlb8lsslOuW3rnQCvsErKWoSyHuI1pIsogabthWzTqL/ed3oX33HD4C4qx
	 Y1QA1rLhNSZiawXytpFndpYigNmesDsi8vLWCsWWUSdY1OAnX7/qA3YmjRsPyyiRkXDgR
	 O4xIEpu5Hn1bKjoT+NFH497SeuIPkU85N6STZR9FndOfS7wLbhAUZ3oI909LBM4MJew==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796934234;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=DBZenJeUdGhcomRJA9viAIP9+8+2LkfK8R1tahYukcU=;
	b=lJ0H24KEXNPw8Z59CWaUTvbjqfpeu1RD6BLla1CC6bYBc41HixwAL5G4Uz5urBfoqEm3
	 BzahssT3jn2kLc50jPFEcH/aBgntHV9mK90lkqmmNvjs/KPM5xmmsK7xyzoYyQe+OG7tE
	 OLi6BFzVX/ORrAX1LIZ7dfcLKrTvNH8wtgsYoPDDKoCZtSaVuPjV6glA4kJwcnKJz82Ea
	 5V+hOIZ7MjDfAEbWJvLHSFRlm/8QW7JFOcOcmJGHpz68Um4lrwR+3H6bxYzkmO46/9JsE
	 E3gsDROIITIYHTxlz6gCKL2h7JbYYl5JneAhmgXyhY9YuEEevU2VzZPqJYAZh+IhlZw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOoiKLkz;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2E974606A32E
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:23:54 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=cOoiKLkz
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 05BC01F00A13;
	Thu, 10 Dec 2026 20:23:53 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796934234;
	bh=DBZenJeUdGhcomRJA9viAIP9+8+2LkfK8R1tahYukcU=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=cOoiKLkzN9DnOOKSFL8wTSOA6WUDEjBHof5RyNbEUyWDcFj0/fpIZdCX0d61ubrSC
	 iGQTUE+BkHOCu6+UemRMt76eXTgYKupYn+3uin5z83od2AGCSruMekSC2ZSmGymH5Z
	 UVzOqq02Re3AsuTuEGk3oF0B+CCcyz34cyTR0ety1A4YlQ6Df2raRxSeET/m4zIV+M
	 63TOgjMEwHUnTAw/ETGG3TE0x7G4v6QR5ypEJLtck608MLRZrJsE3wbDFL/F16njqg
	 AZZTMcO4ziqbMqEe2Tfw+CQScD2BrVFTy6+LjJ6fVpe1+KyYAIJ3u6RsutCDegzP1y
	 K0UpwYivvqr8A==
Message-ID: <sashiko-outbox-262013@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next] bpftool: Only use -Wformat-signedness if the
 compiler supports it
Reply-To: sashiko-reviews@lists.linux.dev
To: =?utf-8?b?TWVobWV0IFLEsWZhdCDDlnprYWw=?= <mehmetozkal12@gmail.com>, bpf@vger.kernel.org
In-Reply-To: <20261210201523.335259-1-mehmetozkal12@gmail.com>
References: <20261210201523.335259-1-mehmetozkal12@gmail.com>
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
Date: Thu, 10 Dec 2026 20:23:53 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Low] bpftool: HOST_CFLAGS inherits -Wformat-signedness probed against
  CC
--

commit 0b3690f965f867ce92bfc7e721c7eb2f56e6623f
Author: Mehmet R=C4=B1fat =C3=96zkal <mehmetozkal12@gmail.com>

bpftool: Only use -Wformat-signedness if the compiler supports it

This commit probes $(CC) before adding -Wformat-signedness to CFLAGS in
tools/bpf/bpftool/Makefile, avoiding unknown-warning-option warnings on
clang versions older than 19.

> diff --git a/tools/bpf/bpftool/Makefile b/tools/bpf/bpftool/Makefile
> index 49dabf2eded04..919d3815474dd 100644
> --- a/tools/bpf/bpftool/Makefile
> +++ b/tools/bpf/bpftool/Makefile
> @@ -69,7 +69,10 @@ CFLAGS +=3D -O2
>  CFLAGS +=3D -W
>  CFLAGS +=3D -Wall
>  CFLAGS +=3D -Wextra
> +# clang < 19 does not know -Wformat-signedness and warns on every file
> +ifeq ($(shell $(CC) -Werror -Wformat-signedness -x c -c /dev/null -o /de=
v/null 2>/dev/null && echo y),y)
>  CFLAGS +=3D -Wformat-signedness
> +endif
>  CFLAGS +=3D -Wno-unused-parameter
>  CFLAGS +=3D -Wno-missing-field-initializers
>  CFLAGS +=3D $(filter-out -Wswitch-enum -Wnested-externs,$(EXTRA_WARNINGS=
))

[Severity: Low]
Does HOST_CFLAGS inherit -Wformat-signedness from the $(CC) probe here?

HOST_CFLAGS is initialized from CFLAGS later in tools/bpf/bpftool/Makefile
and passed to $(HOSTCC) for $(BPFTOOL_BOOTSTRAP).  When $(CC) supports the
flag and $(HOSTCC) is clang < 19 (e.g. HOSTCC=3Dclang-18 with default gcc),
bootstrap builds still warn or fail if HOST_EXTRACFLAGS has -Werror.

Conversely, when $(CC) is clang < 19 and $(HOSTCC) supports the flag,
HOST_CFLAGS drops it.  Probing $(CC) for CFLAGS and $(HOSTCC) for
HOST_CFLAGS separately after HOST_CFLAGS is derived from CFLAGS would
match the flag to each compiler.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261210201523.3352=
59-1-mehmetozkal12@gmail.com?part=3D1
