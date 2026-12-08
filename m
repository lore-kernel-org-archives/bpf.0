Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796698799;
	b=tnJSojIsaMRXr3VVHKgohZlHfmLJyi1H1ICfgbn0G37kYLzPMzoLrNLxMbSm1t2CqKmL
	 IzKsylHMrES2jpSqBaZUfrPAa7glwtHtwZn10DBnjQ2QGU3cYhRKFTvUFRz09fNs+2zfw
	 iqs+/5fmqx2+D8wPLmDWSXOFvY4TQcaSK+y7+ZjBPGZyCPQiJz1l6CErNke4toFE3ewPS
	 OVKmZdh0D+50LOYi9pqqRImGTTbj7RaJb0+9aeqDqA/V7KApbYJqInaiPPBc0wuFau7Ug
	 UMPkKe5xOAAqDVgz8TiiSACY+UsQSRjvX0AArOuAO60RpTfWJLmvBVywI3plRzasWGw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796698799;
	h=Received:DKIM-Signature:Message-ID:From:Subject:Reply-To:To:Cc:
	 In-Reply-To:References:Content-Type:Content-Transfer-Encoding:
	 MIME-Version:Date;
	bh=CHw9xLK9xFseyDD2/pWBDlN8L+7+ZgocX1RqVrASfJ4=;
	b=ktlI31TvsCbtCZWGRYS8w5vDPnUh/RVZRT7dCoCBpsCsUlXj9waV9g8EzcVVjjfMUU4J
	 aPcW2UJfrCVHe/sacSPUiqZcfmpdkJpnf/dOorIfUQAAozR0mCp22lUra5T2XnqhUpyxz
	 ++tDWUpj+JSMTMKUeNFkQ4Y/DDTK3M3aCFjfr1sFNOre7HB2sENm5u5SqELO9TmyZqbEv
	 kvdiEayQTHgYgPuQfRr/Ssr/ZV5Fz5dYWZbnGsWXrXdAgLn+nL8aLGZBKksb+OT/Y8iUe
	 Oc4c/5ZYtBmzeNRI/9xYDTq809NcE2bYx5Wax+T0MJmNcn6S/r2OqmetSxcXRpLhLmg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hAM3e3PY;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EB5C5606A335;
	Tue,  8 Dec 2026 02:59:58 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=hAM3e3PY
Received: by smtp.kernel.org (Postfix) with ESMTPSA id 614E21F00936;
	Tue,  8 Dec 2026 02:59:57 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1796698798;
	bh=CHw9xLK9xFseyDD2/pWBDlN8L+7+ZgocX1RqVrASfJ4=;
	h=From:Subject:Reply-To:To:Cc:In-Reply-To:References:Date;
	b=hAM3e3PYSkLzv7gSTqIc0tPU6vTctm9cuIGqvsdsHeu9w3C1+Nn1NeVlaiK8Gktbv
	 Wx9UGdstxu7z4dPA1T6+GS4pvvcIoCxGEEZ0/TWPSaH6Sw2uMsS6e6eC3O3qw4/G+Y
	 dFOplfbM2x9cxKrcPLZSDUwYNXY+s7EfL77LL6bHouMZND5E014E4x5Ra6uyba+TU7
	 fTVFFqoIrWqruxqvPB/PTOJ1h/yaYqkefE7B7o/7cAc2cKy/9CYBIFOY6TA43RU/Mu
	 qAkAwdDzY/i+/5X2JUug9Qk4/SxvgJO80AplT6TY5oZCzBO0pArdmOYmkixyYpywLJ
	 WoetZy/YCOCiQ==
Message-ID: <sashiko-outbox-255671@kernel.org>
From: sashiko-bot@kernel.org
Subject: Re: [PATCH bpf-next 6/6] kbuild, btf: Add global variable BTF as a
 tristate
Reply-To: sashiko-reviews@lists.linux.dev
To: "Stephen Brennan" <stephen.s.brennan@oracle.com>, bpf@vger.kernel.org, linux-kbuild@vger.kernel.org, linux-modules@vger.kernel.org
Cc: "Aaron Tomlin" <atomlin@atomlin.com>, "Alexei Starovoitov" <ast@kernel.org>, "Andrew
 Morton" <akpm@linux-foundation.org>, "Andrii Nakryiko" <andrii@kernel.org>, "Arnd
 Bergmann" <arnd@arndb.de>, "Daniel Borkmann" <daniel@iogearbox.net>, "Daniel
 Gomez" <da.gomez@kernel.org>, "Eduard Zingerman" <eddyz87@gmail.com>, "Emil
 Tsalapatis" <emil@etsalapatis.com>, "Ihor Solodrai" <ihor.solodrai@linux.dev>, "Jiri
 Olsa" <jolsa@kernel.org>, "Jonathan Corbet" <corbet@lwn.net>, "Kumar
 Kartikeya Dwivedi" <memxor@gmail.com>, "Luis Chamberlain" <mcgrof@kernel.org>, "Martin
 KaFai Lau" <martin.lau@linux.dev>, "Nathan Chancellor" <nathan@kernel.org>, "Nicolas
 Schier" <nsc@kernel.org>, "Petr Pavlu" <petr.pavlu@suse.com>, "Randy Dunlap" <rdunlap@infradead.org>, "Sami
 Tolvanen" <samitolvanen@google.com>, "Shuah Khan" <shuah@kernel.org>, "Shuah
 Khan" <skhan@linuxfoundation.org>, "Song Liu" <song@kernel.org>, "Yonghong
 Song" <yonghong.song@linux.dev>
In-Reply-To: <20261208010400.2462647-7-stephen.s.brennan@oracle.com>
References: <20261208010400.2462647-1-stephen.s.brennan@oracle.com>
 <20261208010400.2462647-7-stephen.s.brennan@oracle.com>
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
Date: Tue, 08 Dec 2026 02:59:57 +0000

Thank you for your contribution! Sashiko AI review found 1 potential
issue to consider:
- [Medium] bpf: external module BTF distillation fails on deduplicated
  base BTF_KIND_VAR
--

commit d045ef962f9a078c3b49fd4c05c69493db66b0a4
Author: Stephen Brennan <stephen.s.brennan@oracle.com>

kbuild, btf: Add global variable BTF as a tristate

This commit adds CONFIG_DEBUG_INFO_BTF_GLOBAL as a tristate to generate
split global variable BTF for vmlinux and kernel modules and expose it in
/sys/kernel/btf.

> diff --git a/scripts/Makefile.btf b/scripts/Makefile.btf
> index 8cd8c88d45806..1f466233e2895 100644
> --- a/scripts/Makefile.btf
> +++ b/scripts/Makefile.btf
> @@ -28,9 +28,16 @@ btf-inline-feat :=3D inline
>  pahole-flags-$(call test-ge, $(pahole-ver), 132) +=3D --btf_features=3D$=
(btf-inline-feat)
>  endif
> =20
> -export PAHOLE_FLAGS :=3D $(pahole-flags-y)
>  export BTF_INLINE :=3D $(btf-inline)
> =20
> +btf-global :=3D $(CONFIG_DEBUG_INFO_BTF_GLOBAL)
> +ifneq ($(btf-global),)
> +pahole-flags-y +=3D --btf_features=3Dglobal_var
> +endif
> +
> +export BTF_GLOBAL :=3D $(btf-global)
> +export PAHOLE_FLAGS :=3D $(pahole-flags-y)
> +
>  resolve-btfids-flags-y :=3D
>  resolve-btfids-flags-$(CONFIG_WERROR) +=3D --fatal_warnings
>  resolve-btfids-flags-$(if $(KBUILD_EXTMOD),y) +=3D --distill_base

[Severity: Medium]
Can enabling --btf_features=3Dglobal_var break external module builds during
BTF base distillation?

With KBUILD_EXTMOD set, finalize_btf() in resolve_btfids runs btf__dedup()
then btf__distill_base().  In tools/lib/bpf/btf.c, btf_dedup_vars() indexes
base vmlinux BTF_KIND_VAR entries, so a module variable matching a vmlinux
per-CPU variable is remapped to that base ID in the module DATASEC.

btf__distill_base() then returns -EINVAL because neither
btf_add_distilled_type_ids() nor btf_add_distilled_types() handles
BTF_KIND_VAR, aborting resolve_btfids and failing the module build.

Restricting btf_dedup_vars() to split BTF IDs (id >=3D d->btf->start_id) or
adding BTF_KIND_VAR handling to the distillation helpers would avoid this.

--=20
Sashiko AI review =C2=B7 https://sashiko.dev/#/patchset/20261208010400.2462=
647-1-stephen.s.brennan@oracle.com?part=3D6
