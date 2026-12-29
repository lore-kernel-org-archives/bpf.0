Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798567743;
	b=IDZIm8rx+Puh0eKjo9h8+rJiQQHUxr1L442YKHQMwAvCgJEoYcAJt67YhrT/eF8/IewQ
	 URWL8ZxtQ5rHk6TA27NqiRlgHDQFGceC6oT+1XUTXdrcbTVz5yxwDU2d6AE0b6Mq+uAED
	 ResTzll0jMmB1oDny0TMTQCIkugFnDUAldc7+pibUM/o+THgQoaGXGIG9PbCOavup0OGI
	 CqxGXhY+ZYOMwFU7KPBCajrKLfD3Du95t2hYJlIlR8iz/PpmnTtAmPNu9ZxQivsiK0pQV
	 k/36faPWqBE87GAouiU++byh2FH2QAcCuk4uwIet1CJBH+uemHjXI478M9SLDF3mXtA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798567743;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=zZTG3Qz2+nSjhJDbXVDIY9/p1+cjII8tWkFLfKkXHm4=;
	b=VU2s5UolcmOkCQoBqbzgYxHdniL/estbQSnGijtvKp8utJqYUEI9iBiWggS1uQCtgwp4
	 rlsODl0+ZCjx/nrgIbnJKb9Nh7cUHvPMFDkHpN7oqB2TDErqn7vkIc66ZKulLMg352zI7
	 HM8DXsoMBQjsE9L04ws3dqQCo0Xj1S0LE0zxRzRrnPbrTekBa2/anAOIw++sROZ28du1j
	 OAh/dJ8EEuLrO0nv+Btv/L7Q9GieKGOwU+JnWHqw3tQ4YiXiPbf4U/0h0KjbYIaP5WOBg
	 MFAF3TCvw4SftmQnCLPketAuMkIj9fXKE80joi+l9KLYB7g/iLTD9lMXIGX1Nxannsg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDdRpUlf;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 45057606A6A3
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 18:09:03 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=UDdRpUlf
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 0F7001F000DA;
	Tue, 29 Dec 2026 18:09:03 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1798567743;
	bh=zZTG3Qz2+nSjhJDbXVDIY9/p1+cjII8tWkFLfKkXHm4=;
	h=From:Subject:Reply-To:To:In-Reply-To:References:Date;
	b=UDdRpUlfgiHfPeOQvhXeIzLvmag6VV/WGhR+OTyK8c5q4VvZlSEXTi1IHrSXBVn7n
	 eb2slO575xqW39u1UoM9QMUEJUyIk6dVr8A8B0OFeDZhgIBW+HIRUvBjYc7KL4BqNb
	 WWLF0Sdt/MQEhO5nuHk8CxrUCN2scekahVYryeHEGNJbzR3kQ3+oxciDXFBH/eJ7vQ
	 rWH8+bYU2vAzDtYyI40anA2IZEFbKREc0TQDk8Sd2rYhcMtRlbWPylhgW+Fks8tWJA
	 S3aEMYN/T+BTOlhcdlyprfNd1QxkVgyVfqa6/RhJi9Wh6mtgnmIYpW3VYVlK/6XdoS
	 fS67BxotLoXdg==
Message-ID: <sashiko-outbox-291935@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next v2] selftests/bpf: Link sign-file with
 CRYPTO_LIBS
Reply-To: sashiko-reviews@lists.linux.dev
To: "Vineet Gupta" <vineet.gupta@linux.dev>, bpf@vger.kernel.org
In-Reply-To: <20261229175902.1360428-1-vineet.gupta@linux.dev>
References: <20261229175902.1360428-1-vineet.gupta@linux.dev>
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
Date: Tue, 29 Dec 2026 18:09:02 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] selftests/bpf: target CRYPTO_LIBS passed to host bpftool
  builds
--

commit 127dae67584d7b9260e6896a08ce4e10fa8cf80b
Author: Vineet Gupta <vineet.gupta@linux.dev>

selftests/bpf: Link sign-file with CRYPTO_LIBS

This commit defines CRYPTO_LIBS in the BPF selftests using pkg-config
with a -lcrypto fallback, links sign-file with it, and passes it to the
bpftool sub-makes when SKIP_CRYPTO is not set.

> diff --git a/tools/testing/selftests/bpf/Makefile b/tools/testing/selftes=
ts/bpf/Makefile
> index ef6736d930e3b..ab9cfe47894f8 100644
> --- a/tools/testing/selftests/bpf/Makefile
> +++ b/tools/testing/selftests/bpf/Makefile

[ ... ]

> @@ -260,6 +259,9 @@ $(OUTPUT)/xsk.o: ../net/lib/xsk/xsk.c
>  	$(call msg,CC,,$@)
>  	$(Q)$(CC) $(CFLAGS) -c $< $(LDLIBS) -o $@
> =20
> +# The bpftool bootstrap build adds sign.o whenever CRYPTO_LIBS is set.
> +BPFTOOL_CRYPTO =3D $(if $(filter 1,$(SKIP_CRYPTO)),,CRYPTO_LIBS=3D'$(CRY=
PTO_LIBS)')
> +
>  $(DEFAULT_BPFTOOL): $(wildcard $(BPFTOOLDIR)/*.[ch] $(BPFTOOLDIR)/Makefi=
le)    \
>  		    $(HOST_BPFOBJ) | $(HOST_BUILD_DIR)/bpftool
>  	$(Q)$(MAKE) $(submake_extras)  -C $(BPFTOOLDIR)			       \
> @@ -272,6 +274,7 @@ $(DEFAULT_BPFTOOL): $(wildcard $(BPFTOOLDIR)/*.[ch] $=
(BPFTOOLDIR)/Makefile)    \
>  		    SKIP_LLVM=3D$(SKIP_LLVM)				       \
>  		    SKIP_LIBBFD=3D$(SKIP_LIBBFD)				       \
>  		    SKIP_CRYPTO=3D$(SKIP_CRYPTO)				       \
> +		    $(BPFTOOL_CRYPTO)				       \
>  		    prefix=3D DESTDIR=3D$(HOST_SCRATCH_DIR)/ install-bin
> =20
>  ifneq ($(CROSS_COMPILE),)
> @@ -287,6 +290,7 @@ $(CROSS_BPFTOOL): $(wildcard $(BPFTOOLDIR)/*.[ch] $(B=
PFTOOLDIR)/Makefile)	\
>  		    SKIP_LLVM=3D$(SKIP_LLVM)					\
>  		    SKIP_LIBBFD=3D$(SKIP_LIBBFD)					\
>  		    SKIP_CRYPTO=3D$(SKIP_CRYPTO)					\
> +		    $(BPFTOOL_CRYPTO)					\
>  		    prefix=3D DESTDIR=3D$(SCRATCH_DIR)/ install-bin
>  endif

[Severity: Medium]
Does passing $(BPFTOOL_CRYPTO) here break cross-compilation by feeding
target CRYPTO_LIBS to host bpftool links?

In Makefile.buildvars, PKG_CONFIG defaults to $(CROSS_COMPILE)pkg-config,
so CRYPTO_LIBS holds target linker flags when CROSS_COMPILE is set.
$(DEFAULT_BPFTOOL) is built for the host with HOSTCC and HOSTLD, so
target -L paths or static archive flags cause the host link to fail.

The same happens in $(CROSS_BPFTOOL) when building the host-side
bootstrap binary, since tools/bpf/bpftool/Makefile uses CRYPTO_LIBS for
both target and bootstrap links:

tools/bpf/bpftool/Makefile:
    LIBS =3D $(LIBBPF) -lelf $(CRYPTO_LIBS) -lz
    LIBS_BOOTSTRAP =3D $(LIBBPF_BOOTSTRAP) -lelf $(CRYPTO_LIBS) -lz

Omit $(BPFTOOL_CRYPTO) from $(DEFAULT_BPFTOOL) when CROSS_COMPILE is set,
and give bpftool's LIBS_BOOTSTRAP separate host crypto link flags rather
than reusing target CRYPTO_LIBS.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261229175902.1360=
428-1-vineet.gupta@linux.dev?part=3D1
