Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797504851;
	b=sJL3flFhkszvLg4mLvDQiuyc0OX7nuMe4zBnz+ue4bxpBIE72rK0iqJYmpikqApn3u3K
	 udiuKEoRROQRiw+Ygxxe/t1/1lxd7tq8aSMoprnQ9jHdVfW/Hhnl5AppfZqhGX67GnIA9
	 +ZcAlWzEgMeYoQfvCBtytXBhwFuJLGgyyEKn50Ck1nzQFJghiOqzV2gmHXYKWtw2bqDrt
	 bZmVIHUWQ7tdbLwcTuxAHvwDvsO3B+OnJ2xTcR2wRKQPVdZ8ZdiobkGMn9ufrNxMPCrqi
	 7CYW4yGOwCpOwa/TTWV6tR+NqzPB3kaMvuLOwS1hEbw+k7SGdZjhHRgWs+WwjemP08g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797504851;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=iFo4rdhkhavLEAfjIpYcscvjuAmgrVFeZt9sgbdogRI=;
	b=fdwUXydlRrvlJqN1yFjCSdjJhve/c0Di1ogz5xl7oZI2+UF73wMweio2EtyLdSmRXcrL
	 Sc/i4GdgPEbE2QLJ7AtU39c7pQ+U4O8cFBoEbnNZr78pLNjMoMrli24N1tdzXWA2jp3gi
	 ckA1KSQB8KAkNjt6sOb8VCrLEl10Xifn1vt42VdAgYkYDFDyoujB/uIaJy8NwhQhnUref
	 Jir+bgsb9pEleboSW6RrVw856fMlvVaaErWtf5zco0v1hPyFg7LGxqNt33fS/GncpUyb0
	 CWazhK3RvAfbYT23jgCCBYWVzklq2Q82BvokgVelsk1o+IIVVDF22s/xqrwdXgfWjxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKaaM0zS;
	arc=none smtp.remote-ip=209.85.160.175
Received: from mail-qt1-f175.google.com (mail-qt1-f175.google.com [209.85.160.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B9BE6606A31D
	for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 10:54:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B9BE6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KKaaM0zS
Received: by mail-qt1-f175.google.com with SMTP id d75a77b69052e-537548b811aso4051291cf.3
        for <bpf@vger.kernel.org>; Thu, 17 Dec 2026 02:54:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797504850; x=1798109650; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=iFo4rdhkhavLEAfjIpYcscvjuAmgrVFeZt9sgbdogRI=;
        b=KKaaM0zSxVD4Nao7mDsBKFPIC6fjDsZfm3YPwyF9MRlRcWmrXu5A1GqV8qO0jadOT9
         BbIer80uu/WMlNql2JDJmLtDwpeRMGr5mzQlnoNktB9YWQPiO+LjuzAN9O+JBjeUrs+S
         iXR5aOu94jJXT3AS/QKWoFEVvUq7c1gVxdhUe+qZNNiG6zDoz5D3pbKZNtAH9YGhMYvE
         +Q211pF2pk1Ol9jC31PglZ4Sy2ZTjn6yAvDvrW0ZF3frVEeae6Ico1WkNNgGRhgWhqK+
         muNJv8Zh2LP+GuhHTSIIJvanf4FgHbGN+KMPh4XYFrU23kowjaKrC95495HTFBZDKXMF
         4BBQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797504850; x=1798109650;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=iFo4rdhkhavLEAfjIpYcscvjuAmgrVFeZt9sgbdogRI=;
        b=qacNiVXlowNR7hkHoXqkSBAV8JbwfAESCINzokXeK2FzUlVqUZrE4ciQC4RADwRGxI
         v7fCD+iIRqhf356dSqH4Ni05UdIi6PkQBwyutgYdR7nNNIaiy93/4mJCyf3nkN/LseP3
         Tnezn6hp5tSnbqTGkYmSCrZOhi2vRhLd6m2GxJFC7rH5NmEd5ZGam2O3Q9NtWmv581Ln
         pN56ev87efWPrtAK7CZEbGnh9MqFG1p218MU1tBDXkACUGfMH/ovVjycvydJq7qgOBJE
         4CdgbCbIryGnSrIOFjR23yiggc8mjQqwTdGv3OEVLI9UPbjSmt0LVyXvBXbJEBrPyE4J
         WVYw==
X-Gm-Message-State: AB4q+uFYWf62tibdglFtZRVHtYrJYptBO41PrpMUWHr6raf2wL467wvI
	3Pri4cHJ9+9K+axsNyoAuYvvLriI5YXTYZQYZkm1wzivhzOn/BO5wsm6
X-Gm-Gg: AZFdTZd/KwpCnS8Rj6uR6jJiaRn6OjC9+PdMGdHIt8Ckz7gaQF2eofqGaJGYFLAZEK6
	av9GPirJTjuYIPQrob2vY0OtaKUEw4Zn4fACeAQuARUFyDLkrtQp63EFk1NZ7O6Qa9j8dejMQMY
	YYgmpi0uXhSghxYErQfpHdN5q/0yZdYZrBc53TMK+FLJquo9xi25x7Kt5Nm+WV4frFbdJoP3BFJ
	+iq+lQxLWa1pnK9tpnhhaXNc5Yh4fL3EbCeBXGwQSi04tT8qA+/MfXjpNQ1vt1PvcnIdu63hvMQ
	fscr5nbIVnLdJy2fAAr3s+5eVje5X5Q9a0OWU8zy1EeWSBOYFQaxAIyPYnKe5PwDzwGKW7RE8Kp
	tpxOmZGrYPDSca2RYiGl8czbfIz9OZXEUSWChVxSFyhVkSqQ2gZyyjx0tpP6OM00DaACq7XkS02
	x2228Xtu62HEoELL6Hy+R1e/mrDgKe9k4tl35fJOY40m4I1CnFPaT6LZU8TZn29AZIKEcQ40tCL
	10r3Eol5dhDxo5xle4elihsWGqtZa46osMDX0KqowwHpycktH/R6lwyWI4rKR4cwpYsSQxnmbkH
	h2Bx7b0pvoK0XdCFUqdXEDIyUTyTgpkts6F1TZqFyg==
X-Received: by 2002:a05:622a:492:b0:560:2ef8:1080 with SMTP id d75a77b69052e-56050af0641mr20183021cf.53.1797504849433;
        Thu, 17 Dec 2026 02:54:09 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:43::])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5603e08702fsm42054301cf.7.2026.12.17.02.54.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 02:54:09 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Subject: [PATCH bpf-next v3 0/3] libbpf: Fix feature detection with a
 narrow BPF token
Date: Thu, 17 Dec 2026 02:53:59 -0800
Message-Id: <20261217-token_narrow-v3-0-1a0032f1df47@meta.com>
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
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAEi/I2sC/13NQQ6CMBCF4as0s6amM2hRVt7DGFNgkMbYkpZUD
 OHuJnWDrl/+7y0QOViOUIsFAicbrXdQi7IQ0A7G3VnaDmoBpEgjKZSTf7C7OROCf0ksK8XGHLu
 +RCgEjIF7O2fuAs3YS8fzBNdCwGDj5MM7/yTM+5fEwy+ZUCrZcHWiTu81UXN+8mR2rX9mJ9G21
 X8tSSX7jrkyJbZkeNOu6/oBPX4u+O0AAAA=
X-Change-ID: 20261201-token_narrow-1370eaa8df31
To: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
 daniel@iogearbox.net, kernel-team@meta.com, eddyz87@gmail.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797504847; l=3051;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=3+5Z56c4UVc6363ZNV4T6qOj+mNMN/I9Mhf5CAqesdE=;
 b=s5cr1Em5E1RWXmrUe5P0cA6C2ONMqYvpR9gtZn5SxKL+SjNH0F0kXqKGJTVuRQHUKUPmNzOYD
 CPnalcpLkGLAUs+PYQl5n/pIfjfcWE36dXZ2/YemqfaYb9iqwB+OAgJ
X-Developer-Key: i=yatsenko@meta.com; a=ed25519;
 pk=1zCUBXUa66KmzfjNsG8YNlMj2ckPdqBPvFq2ww3/YaA=

libbpf probes kernel features with fixed program types, for example
SOCKET_FILTER, CGROUP_SOCK and KPROBE. If a BPF token does not allow the
program type or the attach type of a probe, the kernel ignores the
token, and the probe fails. libbpf then marks the feature as missing,
although the kernel has it. Examples with a token that allows only
CGROUP_SKB programs:

- The FEAT_EXP_ATTACH_TYPE probe (CGROUP_SOCK) fails. libbpf then loads
  egress programs as ingress, and the verifier rejects the programs
  that return 2 or 3.
- If unprivileged BPF is disabled, the global data and per-CPU data
  probes (SOCKET_FILTER) also fail. libbpf then does not create .data,
  .bss, .rodata and .percpu, and the programs that use them do not load.

With patch 1, libbpf does not probe the features that are older than
BPF tokens. With patch 2, libbpf also finds fd_array_cnt and per-CPU
data when the token does not allow their probe programs. Patch 3 adds
selftests.

Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
---
Changes in v3:
- Drop the enum bpf_features entries and the enum lookup in libbpf
  (Alexei)
- libbpf: with a token, -EPERM from the fd_array_cnt probe means that
  the kernel knows fd_array_cnt (Alexei)
- libbpf: with a token, find per-CPU data with a PERCPU_ARRAY map that
  has a DATASEC value (Alexei)
- libbpf: with a token, do not increase RLIMIT_MEMLOCK, and mark
  FEAT_MEMCG_ACCOUNT as pre_token (Sashiko)
- Link to v2: https://patch.msgid.link/20261216-token_narrow-v2-0-fdee7a31c2ae@meta.com

Changes in v2:
- libbpf: send names if BPF_F_TOKEN_FD is set, not if token_fd is not
  zero (Sashiko)
- libbpf: with a token, FEAT_PROG_BIND_MAP also needs ARRAY maps
  (Sashiko)
- libbpf: no warning if the token does not allow the ARRAY maps that
  global data and BPF_PROG_BIND_MAP need
- libbpf: make feat_probe_token() simpler
- libbpf: per-CPU data probe: no warning and no kernel BTF read if the
  token does not allow PERCPU_ARRAY maps (Sashiko)
- libbpf: after a temporary error, read the kernel BTF again on the
  next call (Sashiko)
- selftests/bpf: skip obj_narrow_percpu if per-CPU data does not work,
  for example with the JIT off (Sashiko)
- Link to v1: https://patch.msgid.link/20261215-token_narrow-v1-0-be792d64622b@meta.com

---
Mykyta Yatsenko (3):
      libbpf: Do not probe features that are older than BPF tokens
      libbpf: Find fd_array_cnt and per-CPU data with a narrow BPF token
      selftests/bpf: Test object loads with a narrow BPF token

 tools/lib/bpf/bpf.c                              | 15 ++--
 tools/lib/bpf/features.c                         | 75 +++++++++++++++++++-
 tools/testing/selftests/bpf/prog_tests/token.c   | 87 +++++++++++++++++++++++-
 tools/testing/selftests/bpf/progs/token_narrow.c | 24 +++++++
 4 files changed, 194 insertions(+), 7 deletions(-)
---
base-commit: 617f6be55d5f83894951ac07db56d576d8c7781d
change-id: 20261201-token_narrow-1370eaa8df31

Best regards,
--  
Mykyta Yatsenko <yatsenko@meta.com>

