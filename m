Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797352950;
	b=i/lKRLUjbqjdxV5XW0pTsiaWgy80ex89CLKkjKWmhXA0+pRinM+XKIBkyoIF85zPQa3Z
	 PrmpaHsPuQT9mIXXuZYPq0CiY5z02Xm2jq0WOxktpDSTZfl88iVolEntHytVNDUPsonvX
	 AcvXO7LeOHCpqdOfNp8Voo64Mfmaj3y8n+6iWZG/U9lrjx86NXudeFE7f6DOWxGM5CIrT
	 kk5tajMu/pLMA/l382OQDsszMCJBtmdgIfj1DKGsoUVkWaaZXiQkB1BkOE0RmuELjnP6D
	 W0cvNkIaq+E8r16dcz9hI6Zalm6+zIejtV71UI0+j6jB1mGQ9XkgNAOkWVSSW0HN/3A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797352950;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:Subject:Date:
	 Message-Id:MIME-Version:Content-Type:Content-Transfer-Encoding:
	 X-B4-Tracking:X-Change-ID:To:Cc:X-Mailer:X-Developer-Signature:
	 X-Developer-Key;
	bh=fKrZouAZd08HuwKqrXeaTjCs1z62Etb/t7iD/ji8uDA=;
	b=yuq6pkvw17oe1gD/KSURSpPs52O6iC4imfJpXXgWnuft7H9TE7I5mX5j9VVQL3VwLxiV
	 gOBkfNp7c4p6WuL4jTVel/2kWPD52UQbPfoA7t+5H5voO7i284AsPdCHdXuznYOe2ly62
	 l0kCTZujScd2yOvy74Sm+C6OAlWRlzIWPTSrQg3n3u+28SIeeVDydW3qhHLX9HOhlYm7B
	 x68+CJRfJWhJz+KCXsOwKYvRrJXKCm+ZQE9b6vG6C937W8Vl+e5fW0yOnkLMNcUJ959XG
	 aINFKqyhBy3ZLnXuuELf4b0Ik3Heu7KBwtV36PpWyo0yKjrYxarTpO1YY1k0/akJkVw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Os2YdIkL;
	arc=none smtp.remote-ip=209.85.222.178
Received: from mail-qk1-f178.google.com (mail-qk1-f178.google.com [209.85.222.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5491B606A31D
	for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 16:42:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5491B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Os2YdIkL
Received: by mail-qk1-f178.google.com with SMTP id af79cd13be357-949dcf80821so91822385a.0
        for <bpf@vger.kernel.org>; Tue, 15 Dec 2026 08:42:30 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797352949; x=1797957749; darn=vger.kernel.org;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=fKrZouAZd08HuwKqrXeaTjCs1z62Etb/t7iD/ji8uDA=;
        b=Os2YdIkLrkJiGrCAa8tzl3nXpn8PeFlIigaMM7N1X8V0IZ132vXFnrISWGn/qV14sp
         2GGOz5zwkDLpIuLtV0P6VwUoU8Zmm1ieb0A5VjYFVhgpQXwDRHaPiWzkVyvJyX4StppV
         niqbP1Md30XbPpD+RBIYHJ/41Kxs3f2ro6TIxH5t960fxDYsHngWQdSwfqvYrGfVlrij
         VVuky2PJ+yocZ1MFgWjFdUYvB/l0aCYyG3vLBqlfcv2Ql+LbKqaK50VFtrT8jJ/BODq5
         D4it89YQRTXfuQrlUPS6u8r/RGsll6Gs8mEkMgAs8LImnDBts2Mgn2apuiyBBpMvbGeD
         XXPQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797352949; x=1797957749;
        h=cc:to:content-transfer-encoding:content-type:mime-version
         :message-id:date:subject:from:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=fKrZouAZd08HuwKqrXeaTjCs1z62Etb/t7iD/ji8uDA=;
        b=Bqp2Sg7ARy0wbWZAjtj9+2wqvElLzztvFx9vwkHybvuXD1mFKT2cusr1g7Y+VYksO7
         bOijmK7cboRgbADhJZJSJeNzXMQbYzU35IMpF0OUQxH7ulPA7BC8TbYsHZzd7LIJ33rC
         KbW209Mbqv3IfoyvEG/eMolcQCMnWauQPs7rp8VcbDAHQ8PhECi6ypxZs6rmWo0R0x9A
         5PzpGFMT3uHoi8rCy1TVWWuYo09ezf1PSsR6CX4VU+26q5CqiHMdYjbKiQzDtmkFaiJt
         elSHQObAtM9ZqG9sdCqha4tSBib1n9k6Ys1ueU5LQ8lPwMSEc0iv5K3QSLQ5olljtC+l
         hDBg==
X-Gm-Message-State: AB4q+uG8L9G0WQjpxO52plnaZ+3Z9wP6spSXbgvtG1MacXKAYdGFF7cz
	FxBN2nMhsO2yd0OvY/kx076nK8MYHDVuxgopwNUZmFns4lXQ2kDvPb98NUdzTh/v44c=
X-Gm-Gg: AZFdTZdqW5PXC7lOaeh2HEEgi/Runi4euwNoccj0YNtchtNMRp21BO1jaqmQvXJAckh
	lMSRxNiLVzSSQwIqDJiqwAahYYG0CjLb5Mo00XtXOUUKheuUJBHIOKV+1DRFXbGGKCJU/prIob4
	1usMHFQ1GYPxkERU6YIN+sHdYv63K6AboEAdVIa+WAToSrF6vkZ6ZoaheWEPTJgSgNxNvN/8BMA
	lwhB6TTzmM1mcNVVR97TOzqygP+sNYEpJowaKiCDFncj55T4LlFufzYVXAcrr0pbjMRC3YLXqsF
	e2BiNYjcowBcvivipj4Pd/si39Qxx2KOLvcFviXWlZwHTuSrT1/NdrRjn5iYWpmIGhXkb9Q5XzZ
	40pCDLJqRbd3ePUclVzZuT+oh3ZHnTcH82VZR5uZbk03u8HLbPA3ak/AziJWRiqAEr1eCZyRvb8
	q7iCLlSaUzUZIjBnljmfBasLmTF2LHP3dXW1pLgPGNZeGkKht+rJSQ/x9DaU4a0Ymrsan6k5atT
	EYPzvwyn91yoo7iiaj14GyFuzp0PvLO1VAzUL24RnAUzRBEgUbS3DyWIxRjd3m71wR/v5yMHH4p
	jfZZlak+kk6Db8p+AMFnrrzpTHb5o+yrylHwEt6G
X-Received: by 2002:a05:620a:2945:b0:93e:f97f:f245 with SMTP id af79cd13be357-94b0039fbc2mr1775782085a.30.1797352949151;
        Tue, 15 Dec 2026 08:42:29 -0800 (PST)
Received: from localhost ([2a03:2880:30ff:2::])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94cb2ede073sm153389785a.12.2026.12.15.08.42.28
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 08:42:28 -0800 (PST)
From: Mykyta Yatsenko <mykyta.yatsenko5@gmail.com>
Subject: [PATCH bpf-next 0/4] libbpf: Fix feature detection with a narrow
 BPF token
Date: Tue, 15 Dec 2026 08:41:41 -0800
Message-Id: <20261215-token_narrow-v1-0-be792d64622b@meta.com>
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
X-B4-Tracking: v=1; b=H4sIAMVtIWsC/x3MYQrCMAwG0KuE7/cKTQcqvYqIVJdqENKRjjkYu
 7vgO8Db0cVVOjLtcFm1azNk4oHwfBd7SdAJmZBiOnGKHJb2EbtbcW/fwOM5SimXqY6MgTC7VN3
 +3RWPuQaTbcHtOH79Mr4xaAAAAA==
X-Change-ID: 20261201-token_narrow-1370eaa8df31
To: bpf@vger.kernel.org, ast@kernel.org, andrii@kernel.org, 
 daniel@iogearbox.net, kernel-team@meta.com, eddyz87@gmail.com
Cc: Mykyta Yatsenko <yatsenko@meta.com>
X-Mailer: b4 0.16-dev
X-Developer-Signature: v=1; a=ed25519-sha256; t=1797352947; l=1982;
 i=yatsenko@meta.com; s=20260324; h=from:subject:message-id;
 bh=jN8C2dxng64MtcfvEihh6uVHjZZxO+1m2b1k2+AR3+U=;
 b=EpxGWD6rOsgVr1vAVEhRwmRcAvN+4kSX7XbiA2aYUT0AHHPBYP4nJKdkGwKKmm14w5NfeTK7J
 /Y2dD6k22dYBaZX6ONQPY9/OrGooKH4gkM56w3/XAAnSZMf0ZQ0SXew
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

Patch 1 adds per-CPU data, fd_array and arena features to enum
bpf_features of the kernel BTF. With patch 2, libbpf does not probe the
features that are older than BPF tokens. With patch 3, libbpf looks for
a feature in enum bpf_features if its probe fails with -EPERM. Patch 4
adds selftests.

Signed-off-by: Mykyta Yatsenko <yatsenko@meta.com>
---
Mykyta Yatsenko (4):
      bpf: Add per-CPU data, fd_array and arena features to enum bpf_features
      libbpf: Do not probe features that are older than BPF tokens
      libbpf: Check enum bpf_features when a feature probe fails with -EPERM
      selftests/bpf: Test object loads with a narrow BPF token

 kernel/bpf/verifier.c                            |   8 +-
 tools/lib/bpf/bpf.c                              |   4 +-
 tools/lib/bpf/features.c                         | 139 +++++++++++++++++++++--
 tools/testing/selftests/bpf/prog_tests/token.c   |  80 +++++++++++++
 tools/testing/selftests/bpf/progs/token_narrow.c |  24 ++++
 5 files changed, 242 insertions(+), 13 deletions(-)
---
base-commit: 6f50475fbd77ad32e7c148f43ddf475284a529a1
change-id: 20261201-token_narrow-1370eaa8df31

Best regards,
--  
Mykyta Yatsenko <yatsenko@meta.com>

