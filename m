Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=100.103.45.18
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797421319;
	b=f50zAJjP0BcwXTEAaxVJ8e+A4kHe1FlO/dk8W2YYQH5Z0AdtZhWiGNDV/bzxd10wcvw9
	 FEqrfuzjNCt7wHWET6+/3o/CcL25t4/iAI7nUYu/Rj7R7UUVLYbPiYy0xOuJqOT98JkXj
	 1xUD74l/lVpNW+zjvY8j9UGPkYXmJiyiMHu5eGps9vSHbmljLuIXF7yNxdAzYMmVbbXhG
	 90tZb2S/8TMeCyTK73QYyFBchN1ykp7/jJuUqNgUcHroLbQir/AM7jUer1CvHUw6LCX+z
	 SBbqbpp2aQaE6Bx1FYS+Hx05OgkAAqY1s06OWQ2S8GJPJZZDUmTRittG/AWnd76lnLQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797421319;
	h=Received:DKIM-Signature:From:To:Cc:Subject:Date:Message-ID:X-Mailer:
	 MIME-Version:Content-Transfer-Encoding;
	bh=cnF56tGtsHaPOpdQnvzeT0JiHuML538GK5Kx0ZqV3so=;
	b=Kk7ZZoveCiJSjLVQwm7HpYgnZ8/qY5huXIA+MEqA5rCI0yHijG6b7ndQvApt7TPoJne3
	 CFt6ibvwGDHtpezOER9tZZ/5p0zMDzkAbenzMxTJbnxVWQlJVAoG/QDoBDPI+hGTvnSgC
	 Ff1SFuBusJW5/l+YJ9Uf87jNibEQaeAtZoQb3IfgqCKT13AO20uujhskop/iUT8EmuCAJ
	 kttFYIuLHzsPRx9HLyVlSQJYvsKOuc4ohV8rr+26+I7rlB7Qfr9HlzCLLF41b6iwOYAhw
	 EJZlPkDVWfspwl7Mg2By7kjQowPM/gC/mlBSg3UZUoxMfB9cUjuPa0GjCc8/CMpFy+Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQDVFN+R;
	arc=none smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 72D14606A338
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 11:41:59 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=AQDVFN+R
Received: by smtp.kernel.org (Postfix) with ESMTPSA id DD8291F00936;
	Wed, 16 Dec 2026 11:41:56 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797421319;
	bh=cnF56tGtsHaPOpdQnvzeT0JiHuML538GK5Kx0ZqV3so=;
	h=From:To:Cc:Subject:Date;
	b=AQDVFN+RpRd/PkwwTzBqacMeSnSlpWMtN0k76yOdM8ePIK3MrPYOwv1949OYO9/5Z
	 wcSY0A4+gDDLlbiI16rxAuwbqGGNiv+G0Xouq0olfg8fg2ELNtVRly0gcX8gDETkKJ
	 40Yz3L3xLIvZXuWsnjWeKyhVloOHlocExbDFlhg10zAlicnHt8qNnHhDS3Q5tdkhhu
	 +0zJrfuVZEbxUmedrZXSbPnLj1Sj4uMhlJIVsub1ChMmUVJwp2Z6UOlIneIQTn2bfB
	 l8V76Re3WRfNq/949XjkG5B9axvy9pZXJ/jAzZImAFZL3ayatUYr5cbSegWcl0zHhS
	 tcT/P0Q/30JHw==
From: Jiri Olsa <jolsa@kernel.org>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: bpf@vger.kernel.org,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Quentin Monnet <qmo@kernel.org>,
	Alan Maguire <almagui@kernel.org>
Subject: [PATCHv2 bpf-next 0/6] bpf: Extend BTF_KIND_LOC_PARAM address
Date: Wed, 16 Dec 2026 12:41:47 +0100
Message-ID: <20261216114153.1076562-1-jolsa@kernel.org>
X-Mailer: git-send-email 2.56.1
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

hi,
this patchset extends the BTF_KIND_LOC_PARAM address location, so
pahole can describe more parameters of inlined calls:

  - the address can have a name, which is the ELF section the offset
    is relative to. That's needed for kernel modules, which are
    relocatable objects whose sections are loaded separately, so
    there's no image base to add the offset to:

      [19] LOC_PARAM '.data' size=8 flags=0x6 vlen=2 values='address .data+0x40'

    A type without a name keeps the current meaning (offset relative
    to the image base), so there's no change for vmlinux. The name is
    still rejected for all the other locations.

  - the address can be dereferenced (BTF_LOC_PARAM_DEREF), for
    parameters that are values of global or static variables, so
    the parameter is read from the memory at the variable's address:

      [11] LOC_PARAM '.bss' size=4 flags=0x16 vlen=2 values='*(address .bss+0x20)'

    As with the register dereference, the size is the size of the
    value stored at the address. The section name is allowed for
    the dereferenced address as well.

On top of the kernel changes (patches 1-2) the patchset adds:

  - libbpf btf__add_loc_param_named function to add the address
    location with the section name (patch 3)
  - bpftool support to display the section together with the offset
    in the LOC_PARAM, LOC_PROTO and LOCSEC output (patch 4)
  - bpftool btf dump selftests for both encodings (patches 5-6)


The 7.4 kernel rejects both encodings, so BTF generated by pahole
with the follow up patchset (not posted yet), which stores the module
address location as section name and offset, will fail to load there.

It's too late to get this into 7.4, so the patchset is based on
bpf-next, and the two kernel fixes (patches 1-2) carry Fixes tags
and Cc stable so they get backported.

thanks,
jirka


v1: https://lore.kernel.org/bpf/20261214213350.856157-1-jolsa@kernel.org/T/#mf6366f75179c60a01446bdc4fdbb95724697e58a

v2 changes:
- changed to btf__add_loc_param_opts [Andrii]
- fixed Fixes tag for patch 2
- added acks from Alan

---
Jiri Olsa (6):
      bpf: Allow section name for BTF_KIND_LOC_PARAM address
      bpf: Allow dereference of BTF_KIND_LOC_PARAM address
      libbpf: Add btf__add_loc_param_opts function
      bpftool: Show section of section-relative address location
      selftests/bpf: Add section-relative address to bpftool btf dump test
      selftests/bpf: Add dereferenced address to bpftool btf dump test

 Documentation/bpf/btf.rst                                 | 16 +++++++--
 include/uapi/linux/btf.h                                  | 10 +++++-
 kernel/bpf/btf.c                                          | 16 ++++++++-
 tools/bpf/bpftool/btf.c                                   | 23 ++++++++-----
 tools/include/uapi/linux/btf.h                            | 10 +++++-
 tools/lib/bpf/btf.c                                       | 52 ++++++++++++++++++++++++++----
 tools/lib/bpf/btf.h                                       | 13 ++++++++
 tools/lib/bpf/libbpf.map                                  |  1 +
 tools/testing/selftests/bpf/prog_tests/bpftool_btf_dump.c | 47 ++++++++++++++++++++++++---
 9 files changed, 164 insertions(+), 24 deletions(-)
