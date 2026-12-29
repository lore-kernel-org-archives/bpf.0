Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798509925;
	b=aJUZiL95vjs7JiA/WFTihG2Lkf1Tpyn2Zt/C+S0V/E5DgGOCg9RODwwMnTey8Ck0XFcQ
	 cjwoll1jgJUIkVaZdZFAS1TeFRoaIrgdAoRutlcQ7+PwRznbq4yh3pTGc4z/1ozALt6bs
	 wJnMsHgJod5xdLRkUUGzrVOXYgRGYizRoDrRoSKNvpvEyioVO53LaWvXc3MoeEdiEzoqZ
	 xGP6Fnb87yYgHBPQzhf8qcb1fkccUk+84ARq4XDTnkRr80LR2mVce8XLztgZUxdW6Spu1
	 BNCcTF0HjMlBrGNyEPRbNXtgTdjfGs5dk7q12dVEG5/Fd/9W5OHKBzqb/XxYmSEyuMA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798509925;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JYS4uaDXDxod1qYOGxiNkDTAy3doNB9+UagZddv8xpM=;
	b=ysxlFGbz6HuDmUQ5YOu2PvLfNpyDUjhBmAUe9NB8Yz+F25/e5WYCNlHhV207/KURwFOK
	 YG+i9Wgu51D57YTKQ2EYjs76aOR9lAG+c5fm1Uv5UGUn3RGAmQVJzwVi+7i4byiIWAJCR
	 un4WHcajZsk4Gne4URM6lYR7d7I2LY1btFnL9py5KFlZuXQBhn4bfC0IsLIHtCPDm8pOu
	 G5tGE9q3/cFTTPGqTSuOgfu5s9lMz3tz4AJitduA+erKoLBJnhLOlgNbGZ6EaWt5suDEo
	 05bNWh+qOPZ/FdbMNM8BIOej7ZO2kFdSbyulaQHqNUP9Kk6pO6JQED/DEsaSHxoCTPw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="fWdjF/d7";
	arc=none smtp.remote-ip=209.85.208.179
Received: from mail-lj1-f179.google.com (mail-lj1-f179.google.com [209.85.208.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7719D606A335
	for <bpf@vger.kernel.org>; Tue, 29 Dec 2026 02:05:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7719D606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fWdjF/d7
Received: by mail-lj1-f179.google.com with SMTP id 38308e7fff4ca-3c3506ec257so38051801fa.2
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 18:05:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798509922; x=1799114722; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=JYS4uaDXDxod1qYOGxiNkDTAy3doNB9+UagZddv8xpM=;
        b=fWdjF/d76BlzrepViL4PDaCEwTBT7KhZocGe2eCEsFnS6y32NdchAtU/qqZWmNkHJX
         NfFpySgS/XDBIAYegAE01BP6HbnE/VflKHdhbpPHfwob5Pf1yI89MROBrlkbT/GV77n7
         k3rcH9h0QNklr2YVrAklJS9QoCLbZd3GMPuZd+j/lpSu3nzjby3vXB4x/CbAre4JEUqN
         6ZqSVfQ+/33T9Mr6ar8/oVUbrmjJpeOPXKGA5XVs5ZZdYGzhRYrw6H+ZTKxar4DsA+ux
         t80avC0WfbyEdyhxbYe8DECwDVRFPaHeBXudZE4mopj0clWcZv4wvqNN9ctwZF++LTYY
         PD/g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798509922; x=1799114722;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JYS4uaDXDxod1qYOGxiNkDTAy3doNB9+UagZddv8xpM=;
        b=LIs2JnPPYVenWjwxXWCVStUeYF2g9UIwpVMzxSCc3XQr0lpnLNrdb72SwzvpVhD3a5
         tqHwmciecleDtcxo1t8Q+NevWAjbY0a2qO2iPM4vx/9yWYkVP7SYfpZN/k0hNX7yIeJK
         PAz+LwXdqgusDEgo0u8jAmi4W+W9tSefOuaN7n3JGskHxZN4SHUepcme58ZSiKvzCqPx
         Y24r+iQwK1N/Waj5oq9a2AF5DzGIQlU/ha9m5yP0fGnBoYXwVI22TumwU662th+PXybu
         4gW3oce8m10oarCsF5hXBkk4YdEjS9tYDbmpnYDw9mhcvRBEGFRSzVTqv+SaWN/B97hK
         ogRw==
X-Forwarded-Encrypted: i=1; AL+hErESQGNRJjX+Mr2FWArkHp1MmZSitSx+7b5A9I2RPH7yJ8cAQoHbYAnAZ0Ef+yOKlkyoJuM=@vger.kernel.org
X-Gm-Message-State: AB4q+uFr9xOkAayRHQiylcXtJWoVzdnXbuls/6E8PrTuunNkzl7RPJUc
	IDNMEpqSJtYw/bjXmETqom06azplPCRqnN5AGfSFGTS4L076uoOm7FYB8ZUCRb0nneirsw==
X-Gm-Gg: AZFdTZfRphZPgo/65MVVlmx+uOQi3iRbHVJS3BofR0XEeZR8TuXJWnGcZ/vZ/ZLNId1
	5w+kpNawpNZhnFx8YROtFDUm3yhtpAnHDaCp6UVhNK+fWSh18YI0+/OlHQym2q1plgTrs9nFY+7
	Nyb+Z7IEJB5NKz+FHmnJkOZ1rAiuuqF1pozTAwCSvmxU6gYgQ7JJeH5uYmg2IG4V1U42CEP8n2c
	7P2QUHN0SJ4PtvDWqsPMUdUWkr95l/iZUfw6Lf3Ja7a7TkQurSu0d9znzka2SEV6C0VEoZeSyST
	N1FRm7n8de1D0QP8BmupDHvEX3QFSAHON4Mw1WFkXCIWIPry88sdlwUYmTjdBBTy0kHNa2Oxkvh
	Rc8cDhGa2OC6umX/1ROhC5ARarP6tJN3U8R7ZNnkEqacG13z2R2Ie+V5hVzAkVi/vWB52cBjAsz
	sOHKxY2qVxBI69Cdp4nbvxSEmQxm/9peQRnSRt5anDM/6lOmUqX7dGaagH4Bk+LRHliG74bUkm8
	FaxDfFFVbtBRzbdeOPORUHt1hc3Ac9+PUFCz3dgikvjGYGcv095yku+C0I8sEpW/UFoADDXdagZ
	41limBu9xDQmYlfezlGfTACI7zvQDqCZslV0mnBLCaZxz3q7Iy9U3rMGmSnMshfswSa7kY/IpHG
	FzeCqX71Nln4epa0NUnWcdeBR8L7CBURKUSqlC0dEJnhlH4rscuK3
X-Received: by 2002:a05:651c:50e:b0:3c6:d75d:e4b6 with SMTP id 38308e7fff4ca-3c6d75de693mr22826211fa.15.1798509922261;
        Mon, 28 Dec 2026 18:05:22 -0800 (PST)
Received: from localhost.localdomain ([144.31.74.242])
        by smtp.gmail.com with ESMTPSA id 38308e7fff4ca-3be4b27baf0sm71375811fa.16.2026.12.28.18.05.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 18:05:22 -0800 (PST)
From: Ichimoku Kagenou <elmokinghamae259@gmail.com>
To: Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	dwarves@vger.kernel.org,
	Alan Maguire <almagui@kernel.org>,
	Arnaldo Carvalho de Melo <acme@kernel.org>,
	rust-for-linux@vger.kernel.org
Subject: [PATCH bpf-next 0/2] libbpf: eliminate O(N^2) btf_hash_struct() collisions on Rust BTF
Date: Mon, 28 Dec 2026 21:05:15 -0500
Message-ID: <20261229020518.52512-1-elmokinghamae259@gmail.com>
X-Mailer: git-send-email 2.47.3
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

btf_hash_struct() currently hashes only struct/union name, size, vlen,
and member name_off/offset, ignoring member types. On Rust binaries and
CONFIG_RUST=y kernels, monomorphized enum variants (such as Option<T>::Some)
and bindgen Option<extern "C" fn(...)> vtable fields collapse into a single
hash bucket (K=1,171 / 687,386 pairs on vmlinux; K=292 / 79,648 on ripgrep),
causing btf_dedup_struct_type() to degrade toward O(N^2).

This series adds a bounded, FWD- and ENUM-equivalence-safe 1-hop member
type signature (with FUNC_PROTO support and fuzzer-safe bounds checking)
to btf_hash_struct() and a split-BTF selftest covering the equivalence
invariants.

Patch 1/2: libbpf: include FWD-safe 1-hop member signature in btf_hash_struct()
Patch 2/2: selftests/bpf: test 1-hop struct hash FWD/ENUM64/FUNC_PROTO invariants

Verification summary:
- Byte-for-byte identical BTF (sha256sum match) across all 12 tested
  targets (vmlinux C-only, vmlinux C+Rust, 4 Rust .ko standalone & split,
  ripgrep, and synthetic huge_merged.o).
- vmlinux (CONFIG_RUST=y): -5.0% wall time, -4.5% cycles (-565M),
  btf_dedup_is_equiv() -30.4% cycles; C-only vmlinux -3.0% (no regression).
- Rust .ko standalone: 19.2% to 30.2% faster.
- Synthetic Rust enum stress (huge_merged.o): 5.28s -> 0.63s (8.38x faster).

Ichimoku Kagenou (2):
  libbpf: include FWD-safe 1-hop member signature in btf_hash_struct()
  selftests/bpf: test 1-hop struct hash FWD/ENUM64/FUNC_PROTO invariants

 tools/lib/bpf/btf.c                           | 132 ++++++++++++++++--
 .../bpf/prog_tests/btf_dedup_split.c          |  97 +++++++++++++
 2 files changed, 214 insertions(+), 15 deletions(-)

-- 
2.47.3

