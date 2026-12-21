Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797859742;
	b=PB6OTsxGdPNyBdaLXRSM27LJbB23zyi+Bs8S6UZVHoQ90eW/6K+kXh9wxbatWjDeaiX7
	 Pl+THOf5ssLnsdiLSrNymQdA3leJS2rE9JIVGY9UxPw3wG+5LmOwZwSiRXL4QgTjQiiqH
	 ZvzaGjYWwib11IjLSnOscHQnY1XazOAwdUdeL+G0PUxU0mxitxoiUI0JKcW1C/3iyt/9Q
	 udu5x6Q5gWuiDyA3ijttLqLQTG6a3GO1tJRnC7hbh5zj4VQPaJASmSU7cveuc3UKVkwEr
	 431o5kyANHilsZiUDAN9MNyGwayef2dLdj1EICPN6MaZRiIT6Z0zbdVIupbXudaxkmw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797859742;
	h=Received:DKIM-Signature:Received:From:Subject:Date:Message-Id:
	 MIME-Version:Content-Type:Content-Transfer-Encoding:X-B4-Tracking:
	 X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:
	 X-Endpoint-Received:X-Original-From:Reply-To;
	bh=2Q0JnVhJOsoE+Vs0+oaCpKDTA8sTG4cT4N3bsKoEIXI=;
	b=VCY+QaDKN0w2cuu207reFHq2H7i49ffyCGrIjuEMLvbCxaw1JRQ6utQciS0pZBshhQ41
	 r+IsofsuOPTcp/3Fr3zZH8U6Qnp9VXw8yAWwsp3kgITHqE7Om9NxZpumJ+uSyDP+9AYnZ
	 6jNuCScneRwHK8xXGd5kg5uXJpKbvjGTsX454JJct5X/qzS2a0KOFfP1qLTsWG7ZpdA4R
	 krDOkJBJbkGUIhD2f0kvazCsfdFfstYuFXTdTCDVIl5R1G0Mf5+p+w5NTr70NCzHnBEwL
	 1Q7+a6cg6Zmv+sjiqUg1R88yqFUG4Xy5HvFNWFhDELAozxGp91IrIAHDXZ6RLMHN21w==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dkim=pass header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b="T87/+3nM";
	arc=pass header.oldest-pass=0 smtp.remote-ip=100.103.45.18
Received: from smtp.kernel.org (quasi.space.kernel.org [100.103.45.18])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91BAF606A333;
	Mon, 21 Dec 2026 13:29:02 +0000 (UTC)
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=kernel.org header.i=@kernel.org header.a=rsa-sha256 header.s=k20260515 header.b=T87/+3nM
Authentication-Results: smtp.kernel.org; arc=none smtp.remote-ip=100.80.115.77
ARC-Seal: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256; cv=none;
	t=1797859742;
	b=B6aZ1CzePTUr222J5+9k/RTvhnymtmFXRZGwrCp3WTIfMYpuTJh8XJ+r8zzs8wnbtfVT
	 /1iP6YsJC9iEIuoXyvxLF8DksGNQk/LgWQ9pvwVMl3a3EtzDBs9hRQDH+6ESF37EBu6Fz
	 UAWS5sDGZ5d+j+Jc3vumUpot5GaZD6kbnlSE18vhXl1YKfTb0LcSBHo5G1p8A3DP/7AXm
	 nRad797uXnQWbHerG46UpRQJOyEXxaJwIkSzhjTDQ5zWSrbq/61FMt/fO4yWl7irnPajR
	 9VUL4DBUNsA6q3p20LARzbjhOq72jdr0m/+j/G1ceMMqMapi3JfM23vRSMJvYGCfeZg==
ARC-Message-Signature: i=1; d=kernel.org; s=arc20260519; a=rsa-sha256;
	c=relaxed/relaxed; t=1797859742;
	h=DKIM-Signature:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer:X-Developer-Signature:X-Developer-Key:X-Endpoint-Received:
	 X-Original-From:Reply-To;
	bh=2Q0JnVhJOsoE+Vs0+oaCpKDTA8sTG4cT4N3bsKoEIXI=;
	b=wlkg8yMr01VvU4BqLbO4y4QiP0xK8yWIiLY1ior2uSMLUSFVRLxuyEYVrfkNnVvJI3FN
	 oY9OoLqPcs0RlxPlsXsP2FO6cU/mqdMVrbK6aiawlLyz+TMko4ohzYdLORYruJWFJe6Vb
	 3GDArOa/HhYfpk7ukltyLdCFxYpxVmOI35vFG9UEfiBi6x9CIW5qjAPEwJ2OiY065mofv
	 rG3Y60G8qL2OUd+ZIkkdPQFN2xy3Qbv5GACPCIR2uW3iH2KWZ6AMowrwSobczPdSLuIS2
	 G9PCyKoV5PpQKH5XmCKnhGJ1JTALiJY6RZ4TjhwlL1EKUq3B1fESIOQwmlC0SICtYwg==
ARC-Authentication-Results: i=1; smtp.kernel.org; 
	arc=none smtp.remote-ip=100.80.115.77
Received: from lkml.kernel.org (nexus.subspace.kernel.org [100.80.115.77])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.kernel.org (Postfix) with ESMTPS id E76171F000D9;
	Mon, 21 Dec 2026 13:29:01 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=kernel.org;
	s=k20260515; t=1797859742;
	bh=2Q0JnVhJOsoE+Vs0+oaCpKDTA8sTG4cT4N3bsKoEIXI=;
	h=From:Subject:Date:To:Cc:Reply-To;
	b=T87/+3nMbkQ45jxaa0xYQ2nxmBWy+Wwr+JTEbVQh8iGO0fVNLfHlbB29MWlcCf2yH
	 Yz5yDbYxPmS4lH7IkJoZcvGcD5uUGNFkvwzbczRNXGj/kl8TVHkehFChvgvrn0q8Hr
	 4EQeGtN3mOkk8n2RAE3KA5WGB40aePMgjW1wDB03Aeg4XRJoFwMBWmNWYko4q786CM
	 pmyn5s0AmJ475urBg9z6zOdYI5kuujRwLU86FOaFufDKurL6osWPz6ASRsWaJXhXNS
	 PSWJXm4S5uadNefflUt+haSlxFqAfuwdwkwwR33Eh/2OH50tcSELQthuHBN+bJB2sy
	 ZXO57ta+wc0Kw==
Received: from nexus.subspace.kernel.org (localhost [IPv6:::1])
	by lkml.kernel.org (Postfix) with ESMTP id 75A22562A2;
	Mon, 21 Dec 2026 13:29:01 +0000 (UTC)
From: =?utf-8?q?Geyslan_Greg=C3=B3rio_via_B4_Relay?= <devnull+gg.condado.dev@kernel.org>
Subject: [PATCH bpf-next 0/2] libbpf: Fix weak typed ksyms found only in
 kallsyms
Date: Mon, 21 Dec 2026 10:29:00 -0300
Message-Id: <20261221-libbpf-typed-ksyms-kallsyms-v1-0-4bbeb7f63aa4@condado.dev>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAA/zWMQQqDMBQFrxLe2k81Uiu5Suki0W8NxlTyQ1HEu
 xeF7gaGmR3CybPAqB2Jv178J8KoqlDoRhvfTL6HUdClbiqtKwreuWWgvC3c0yTbLDTZEC5o2gf
 fdV3WbdmjUFgSD3697k+cVeQ141UoOCtMLtnYjef9726zlcwJx/ED49o/AZkAAAA=
X-Change-ID: 20261221-libbpf-typed-ksyms-kallsyms-687e5230380d
To: bpf@vger.kernel.org
Cc: Andrii Nakryiko <andrii@kernel.org>, 
 Eduard Zingerman <eddyz87@gmail.com>, 
 Ihor Solodrai <ihor.solodrai@linux.dev>, 
 Alexei Starovoitov <ast@kernel.org>, Daniel Borkmann <daniel@iogearbox.net>, 
 Kumar Kartikeya Dwivedi <memxor@gmail.com>, 
 Martin KaFai Lau <martin.lau@linux.dev>, Song Liu <song@kernel.org>, 
 Yonghong Song <yonghong.song@linux.dev>, Jiri Olsa <jolsa@kernel.org>, 
 Emil Tsalapatis <emil@etsalapatis.com>, Samuel Wu <wusamuel@google.com>, 
 Shuah Khan <shuah@kernel.org>, linux-kselftest@vger.kernel.org, 
 linux-kernel@vger.kernel.org, tweek@google.com, Hao Luo <haoluo@google.com>, 
 =?utf-8?q?Geyslan_Greg=C3=B3rio?= <gg@condado.dev>
X-Mailer: b4 0.14.3
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797859740; l=2114;
 i=gg@condado.dev; s=20261205; h=from:subject:message-id;
 bh=tMfPZ+K7g7Q4ZnPJ5f5b3JQ94pv74yeXcYtxqy0k9y0=;
 b=kLKJSQxyT8xvHnBue3yE+fgBLNcjc9cPdimI1iiA21lBD+L3KCSIvrcQOm/Lx4s1lZZDJdna2
 /RsQU92YP4TCWnNP7sGC/J8hAH9hrduDaCw9OsCKOttYpAtgegrPv8E
X-Developer-Key: i=gg@condado.dev; a=ed25519;
 pk=iqdtnNU73f31AFToNb/1HhaWgNZlFWKaIzcm7iTVwI4=
X-Endpoint-Received: by B4 Relay for gg@condado.dev/20261205 with
 auth_id=1757
X-Original-From: =?utf-8?q?Geyslan_Greg=C3=B3rio?= <gg@condado.dev>
Reply-To: gg@condado.dev

An object with a typeless ksym and a weak typed ksym of a global
variable fails to load on a kernel with BTF:

  pseudo btf_id 0 in ldimm64 isn't KIND_VAR or KIND_FUNC

Kernel BTF has only per-CPU variables, so the typed ksym stays
unresolved. But libbpf reads /proc/kallsyms for the typeless one,
kallsyms_cb() sets the typed one from it too, and it is relocated with
BTF id 0. Patch 1 has kallsyms_cb() skip typed ksyms. Patch 2 adds such
a ksym to test_ksyms_weak.

Patch 1 was the first patch of "libbpf: Load objects with weak typed
ksyms on kernels without BTF" [1]. That series is dropped, but this bug
needs no kernel without BTF, so I'm sending it on its own.

How this series was made: I wrote it with Claude Code, an LLM coding
agent. From my instructions it wrote the patches and this letter, and
built and ran the tests below. I reviewed the code, the tests and the
results, and I answer for all of it.

Tested on x86_64 in QEMU with the BPF CI root filesystem, on bpf-next
6eb627effe3d built with the selftests config. ksyms_btf/weak_ksyms
fails with libbpf of bpf-next, with the error above, and passes with
the series. The full test_progs differs only there: 897/9325 passed,
169 skipped, 4/8 failed with the series, 896/9324, 169 and 5/9
without. The other failing tests (attach_probe, file_reader,
uprobe_autoattach, verifier_passes) fail without the series too.

[1] https://lore.kernel.org/bpf/20261209-libbpf-weak-typed-ksyms-no-vmlinux-btf-v3-0-a2edc9dd0560@condado.dev/

---
Geyslan Gregório (2):
      libbpf: Do not resolve typed ksyms through kallsyms
      selftests/bpf: Test a weak typed ksym that only kallsyms has

 tools/lib/bpf/libbpf.c                              |  8 +++++---
 tools/testing/selftests/bpf/prog_tests/ksyms_btf.c  |  2 ++
 tools/testing/selftests/bpf/progs/test_ksyms_weak.c | 10 ++++++++++
 3 files changed, 17 insertions(+), 3 deletions(-)
---
base-commit: 6eb627effe3d01088c29ad34b9d9434141efd8a3
change-id: 20261221-libbpf-typed-ksyms-kallsyms-687e5230380d

Best regards,
-- 
Geyslan Gregório <gg@condado.dev>


