Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797311083;
	b=c5Fg2yRdjCgT1QnoDsKIpxd0cr4bILtufU9MawHE8p8Fk0OUczvF+YUzJIHG0e6F/IkJ
	 V+qYWtk3tjZNproyqezs3022LUW6VrHhPiVGrSna5PaBnWUIv8ia8eEi11Wd0CrEvAyUU
	 Gp3KjjPv0Y+SQxk1rBn9RXzgM5ffNfnbxW9GQVvXcoGUC+nndsqUOlQw7ZoBflqVM1D/3
	 XkKAr33VSVodMYhT/KtqqcBapNHtNXE7gRoCOv0qcdRR6jjZWQG1ZtxFOOvNwE1pCIKP6
	 u0Twt44k8VzWx2BDJgCzaDdrGZPJPn2YsXuLnd+i5TPdMOpn731pwbwF+25V0sR8eEA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797311083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=5P4LnT0ObYxC0qzVxL5XiBaeycSWKXVgAXOnJwjGZbI=;
	b=5mgyRX0XkpynrZJt+nhmLpVxtCi73gtSwVB1iurcKekJpK5mqqGzO/sa9KRBrN5/JRnB
	 hPmVei6Qi1hl2Y6YeyamZYTsHshA9L2Z7SnpYc+/i0C5i2kJdpvbyJjrg8LBQK7pQstdl
	 JF2/bv1gnNMLaUHKMsGqEfwP4jFjjNcGGD/e6bqJOSvwiDCR9CX5UdN4+SdwrE3w3mp70
	 XM2PQz+UlLQ2SsxibQfQAb+wLYyUnYX8xKSMdUrSW6Cfg57v0ZKJpZDDHCUB1Wiz+LlId
	 uwvWkUi6ax95pxgm1MVkbo9fuXmk0GmW9i4ol83hI/5RzqwQlEMXNk+fAQrfUOBIhWA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1rKQAQV;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F5D7606A31F
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 05:04:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F5D7606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c1rKQAQV
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f06ff94acfso2339565ad.0
        for <bpf@vger.kernel.org>; Mon, 14 Dec 2026 21:04:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797311082; x=1797915882; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=5P4LnT0ObYxC0qzVxL5XiBaeycSWKXVgAXOnJwjGZbI=;
        b=c1rKQAQV1ZF7ZN1qDkKmwwngfhXRmz2peuA+2uGPKJ7jP+XG4Hx422yWzH3Ee2L8fb
         a4hPB7uUMWeTu3RtQvXKtP0Tl71ovI2WVtXwowBvr9hCnTIXxvjWr2EOeVl450h7nCTr
         5ewKREPQ+bFSWA2IMCbGOMf9uYNBqNNmlktazL2F4O2S9nUbXvI6Pj84EsWwyDvMggWu
         9+MKFghE3WC4YGg/6s4BpyrpYNE6zdg6PEvrOeb9QEV2ES1haXoQhMyinrRn7itDXJhe
         ESiyDqIVg7GVwH7h00jzHGghH17LX6xoeVTLeQTt+0Znla1/8iv/iIRFqnwHt3FexGsf
         7yBg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797311082; x=1797915882;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5P4LnT0ObYxC0qzVxL5XiBaeycSWKXVgAXOnJwjGZbI=;
        b=qDdEFVMYMsCC/JTSIixt/10W6IMwm6xxirjPD1XRPaPb+FwQx3IZGDfciY3YLch73U
         p0hamT8e60FHbDQUp39otxfhnMGphPM5NFa/Y2uDs62NRCb8/51ARLjJQh55T5NjgZFU
         E2NMBfpsg29ZzOx2/WNWBdTZiZ1ghAcR/79cMi0c3E087P2ey3J3DMDEJZVqqMXQIkDS
         rOzKmZBMjBB1QfxVY5qm3/XoXmlgvAyBHQdu2jBjHVKKpAM7UQyvxZl1RoNxQMXCu6ET
         tZz74YRFBR7frnsd7ic159eblGJWWZuAyVTUTQg14doc0V3EH9nszRpCd+rCIVjhEwA+
         xu8A==
X-Gm-Message-State: AB4q+uGwfNzLg7D3EISxOmH5T6lPi9Rw7ugRhlPQcvHWpfns2uxMx/mH
	nkcjmisik3ST5gQQAvxIzoqmjPHcTjrBLTy5VkbEdyJVgsP2daG2CLPPwKvvmA==
X-Gm-Gg: AZFdTZcKHssJvmeqqaTydsUO3Fjd5tQVjJWyujsEGUl+J5ksXEPhI/r+jfoMjT0zjgn
	XWMPEiPiZFQKNkmtZnvnadazOW5/dIVwUcn5pza2CFIXFlhKQh9nmklITnmbN0yhIGNDAtTAkmG
	86BeSPCAUKddzKeiNKBfnv9uP/T/IxeNpadlUfq2b8SpcbFBCCTC7B+9QycvnMSPB7VdjYTvoNU
	TjJlfjPgJxIo1bSrfleaQaYJSTVMkwktC63cS0+25W3OyGHpeLAkSd0aqRlHwjfS5mJEqOaNAjK
	ShI6cC/zwadGSJU8XX51zsZTvt4OgR7MpWeVgun2WkT1dNbkPFkoZ7rm0GFtz7qnbHs+Y/zvjoh
	BmN36inrB9JhlKIk5p0RdOcPWbpElRTLBVytTtH6bVswLbxaC4Q4R1Ol0ueApF9FI46UtnCb/H0
	R1MhWmkZEO7TjHN7dBPe0Uq9JlyajNsqbUoUgY9ijn6urvvrlZsHsEvQuxI3+9gUpdLkpPBmJXV
	GD6fdm6vvgci3TWeS4braFol2WIDE43EgjG448x+8RtFx8KdKbFh+o6Y0hCxdRArRl+hzS6bdl9
	46Bu1kccu+JYoIETjachxaEpLtwkQm2fJGb6p6cy3t/PJg==
X-Received: by 2002:a17:903:1446:b0:2ef:ddd6:7176 with SMTP id d9443c01a7336-2f5047f80aamr8189815ad.70.1797311081673;
        Mon, 14 Dec 2026 21:04:41 -0800 (PST)
Received: from localhost.localdomain ([167.205.22.105])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f509a563b0sm5509115ad.29.2026.12.14.21.04.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 21:04:41 -0800 (PST)
From: Ahmad Wicaksono <supersonix03@gmail.com>
To: bpf@vger.kernel.org
Cc: andrii@kernel.org,
	eddyz87@gmail.com,
	ihor.solodrai@linux.dev,
	ast@kernel.org,
	daniel@iogearbox.net,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	shuah@kernel.org,
	broonie@kernel.org,
	linux-kselftest@vger.kernel.org,
	caomingpei@gmail.com,
	alan.maguire@oracle.com,
	paul.houssel@orange.com,
	Ahmad Wicaksono <supersonix03@gmail.com>
Subject: [PATCH bpf-next 0/2] libbpf: Fix a BTF dedup hang on recursive typedefs
Date: Tue, 15 Dec 2026 12:02:53 +0700
Message-ID: <20261215050257.8235-1-supersonix03@gmail.com>
X-Mailer: git-send-email 2.43.0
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

Sashiko pointed out, as a pre-existing issue in its review of the array
comparison fix [1], that btf_dedup_identical_types() does not count
modifier and pointer steps against its depth limit, so a cycle with no
struct or union in it keeps it looping. Dedup accepts such cycles since
commit 3781413465df ("libbpf: Fix BTF dedup to support recursive typedef
definitions"), which added them for pahole on Go binaries: "type P *P"
is typedef P -> PTR -> P.

Patch 1 counts those steps. Patch 2 adds a selftest that hangs without
it.

I built the triggering BTF by hand from the shape described in patch 1.
I have not checked whether BTF that pahole generates for a real Go
binary reaches this path.

Testing:
- A standalone reproducer with the same input as the selftest spins in
  btf__dedup() before patch 1 and dedups successfully after it.
- The 33 dedup_tests cases from prog_tests/btf.c and the
  btf_dedup_split subtests, built outside test_progs against libbpf
  with and without patch 1, give the same results apart from the new
  subtest. split_module fails in both runs because bpf_testmod is not
  loaded here.
- Re-deduping the running kernel's vmlinux BTF and 14 module BTFs, as
  is and appended to a copy of themselves, gives identical type counts
  with and without patch 1.
- test_progs itself was not built or run.

[1] https://lore.kernel.org/bpf/20260908170133.923D41F00A3D@smtp.kernel.org/

Ahmad Wicaksono (2):
  libbpf: Count modifier steps in btf_dedup_identical_types() depth
  selftests/bpf: Test BTF dedup of a recursive typedef

 tools/lib/bpf/btf.c                                | 1 
 .../selftests/bpf/prog_tests/btf_dedup_split.c     | 55 ++++++++++++++++++++
 2 files changed, 56 insertions(+)

base-commit: 6e5c798392f3189a3e76e5cf52cb917460521052
-- 
2.43.0

