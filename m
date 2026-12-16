Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797440083;
	b=MAyFgFleg5BA8amiS4122rqSujr2zWnJCpaKkNe5ibkkhmE0Q/tO/z+uY59Q9e+LRaho
	 /YYHqHkw3vKHojc07yXzR4K4R80y9zSswCOzg3pemDq3Cj6VQqVJqt2U/C7sDsVg73DdA
	 rkSUGm/HjWo2MEQqIkEIG44YFxM3lxSI1vAucUYUfZdaktArkRI6OWgZ9RwQ7wFw/YEln
	 EfK/6Ht6NQXJd92Atw1F1liJteH2/8Xx62AGtMWqfzyci5x0XwPcFEsTUlNVhBSD04U3V
	 NSPVeR9Xomd2gHUYaYqdOc8hM05hlRmaezwNSbcXpHBPK/9p40V1DAMUrzTO6xHmZBA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797440083;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=6ASgwrh026XhdPWp//Dn0856up7epCPeoF0vZ2/lZqQ=;
	b=EoCmdlwq0vZ165rhdlgq8j4uAdpbzjenCLauxxc/lfxEKKKBshyfV8VtSka7pmcuZFF0
	 hlCqUU/cU/VqgnNcUWkmKCIZFt7kgDNObSm5IK979lA7c3Tx+9sSFF/eesIfQjczjK/vt
	 LVGGpUdkFxbW6wX2wl1q/iYRhx8QQSODCKTBa9SXR/2+21Jm2f9tmklZAl2V9XfZWqpoS
	 fZ76724KvfaTQU1O5P4xH/VswVcAYYIyR2aRInIr01wAf4gZtv0TDg+s1/upPpwe0RWqS
	 oBbLDD1mueLWFfQpdyYBthBpHjjbnqFQD0lO57zKaLTWkv/oxkEBfi/KQd3RRmKDn/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="kdP/MVM/";
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 32D94606A31D
	for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 16:54:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 32D94606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kdP/MVM/
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b2382bf051so1224033b3a.3
        for <bpf@vger.kernel.org>; Wed, 16 Dec 2026 08:54:43 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797440083; x=1798044883; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=6ASgwrh026XhdPWp//Dn0856up7epCPeoF0vZ2/lZqQ=;
        b=kdP/MVM/+/dWRhflzE+M5J+2gAzgls78lVbcNgM4sK4p7gAXcxUz3WVjuONrVn5qQs
         GEHzIQUu8jPtsZFT77rXj51WedREX0pFhkUyjkgw1z9VlX4fAozRMoaSY+DQxSz6/ENc
         HMcz8/sNrs3y4CNHmV9pljmzuDmuBN/H/Jc7hdu6rW/Kld9jqlUfYQeCqf1B8ZCPbjky
         YiGLUL6dMeiMGjMRAcMwkNHTcHyKY8ZdkhZ0r6Jve88Zy4ZwtkqeqpFGTnWWx6qOIGYH
         cg60mCnSBJ0eZjyGchNbskWT8vMiyHMOIDYdAXdzKAcGH2RftD6zzbtL78ZNYBWwzzzG
         B5uw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797440083; x=1798044883;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=6ASgwrh026XhdPWp//Dn0856up7epCPeoF0vZ2/lZqQ=;
        b=fzmuWvh83CPjR2nwcgViBZJ3SgtygA4Jd2DqQE8vKCHlHWL376a5aPuHN5HH6yTUZY
         z0o5PJMKRZpcLyi4UdZb3ReFxAtWa0UVHKqBYbxUHU/3mddPJbE7lLK/QihE3qJ5P9b5
         JC76/V9MmDtRCtF4eos2CnN6VtYbFhLjRDmazlj5JiiS/lP4lmkKNlKla/d3xy6s4IrG
         TUdqobDocAHzu9TPD5pfjqVbhz74Sm2TFztlYRAVvBL7gMJ3mJfdJ+ps4WOcdQTViziN
         hgazwDngbhBPOD3V7XeWZeXtpUICbeUFdRnCQEainYgvDWS1Kik0D19HznsSUh/q/h9i
         WbTg==
X-Gm-Message-State: AB4q+uEoKe7IJAUsJD6KJ1BnsdBGTdO6MtXcLDlGbdrfUxM4v2it7Nnn
	OdTW+sFXr9VkEysvqy7GeBb4CW+fgrEgt5/lwZt8fuHOO3p0kZtfN6Zk
X-Gm-Gg: AZFdTZeHCQ0na3NpkqCVJvkA/XZ32oGJQDSJyjy7VdzpsjPV9IGKO6NvjOUCC4wH4py
	DPf+DiSpwihtaqZOD9QjaS9FL20Ss0wHXit4K7lO9yCa0f0eoRT9tdd/KZL9JLWl+3XtodtcT/D
	8gjOaCg9PoGMoaOxyCemAm5/ms8+f137dTH03O8TB3YnCKxEL7eWGs+SVSXa1ELUL+EuoHIv0cE
	U07DQVMZAzaRPTAqxqz+lh6kICCM7P16QwMmWHL1LGVC0qDu37ncOdOrB4yLh/tR09PoPcGVYNH
	YamnTkelMxSOrcOeVQFHLTaNjUN5FBMLsnI86b0xl0cnReHNSENcrepTYOGx4OK0rVx0KoDwhUx
	/AEutfktRimF/QvrESjmoAvswssjwpEOnvgnp4c9+eSpav/T3F9oxiI76y0ZUHjSzs3uFqaK/R/
	Vyq9wz1b86sFHdVEIHsdm2d3lex/u/nHpUVrsEV7Yh0XPL+BFcOCpUZm9uYSogGqB19ebgRAdQp
	P/+THuLzojP1CBNQQgbaOeQhlMBM9ePM8VLu8r3eQ0+XpHU6VZsN89rMovq03lbe1bD2OXo6GCK
	qSfGcUWQjtLBk7G8NtnOru3kzOo2XUHirclKKCfw3YjDshJonu8cqx4+XiawyEtJovujcvuKGr0
	Yclt/GB6SB4DxuW8H5/vZ/74fuxhF+JBXnwLAvCRbjvX6W4RcTJ8n1J7IyAhLKuskZDe2j+rqug
	y4m0OdQiPhcSQ7YzVl/Oo=
X-Received: by 2002:a17:90b:3b44:b0:3b5:460d:eb80 with SMTP id 98e67ed59e1d1-3b94c742957mr2770248a91.5.1797440082553;
        Wed, 16 Dec 2026 08:54:42 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b934ba4ccbsm11062586a91.8.2026.12.16.08.54.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 08:54:42 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: torvalds@linux-foundation.org
Cc: bpf@vger.kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [GIT PULL] BPF fix for 7.4-rc7+
Date: Wed, 16 Dec 2026 16:54:40 +0000
Message-ID: <20261216165440.1769545-1-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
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

Hi Linus,

The following changes since commit 741be8d29b7ed4f9410ff8e70589e93b816f150a:

  Merge tag 'for_linus' of git://git.kernel.org/pub/scm/linux/kernel/git/mst/vhost (2026-12-14 08:15:40 -0800)

are available in the Git repository at:

  https://git.kernel.org/pub/scm/linux/kernel/git/bpf/bpf.git tags/bpf-fixes

for you to fetch changes up to cbea40d5e08a7bd64f5527af71782f965f4f40b2:

  bpf: Rename sysfs BTF .inline to .extra (2026-12-15 01:20:51 +0000)

----------------------------------------------------------------
- Rename .inline files in /sys/kernel/btf to .extra, since they may
  soon describe more than inline call sites. The files are new in 7.4,
  so rename them before the release (Stephen Brennan)

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
----------------------------------------------------------------
Stephen Brennan (1):
      bpf: Rename sysfs BTF .inline to .extra

 kernel/bpf/btf.c                                    | 6 +++---
 kernel/bpf/btf_vmlinux_inline.c                     | 2 +-
 lib/Kconfig.debug                                   | 2 +-
 tools/testing/selftests/bpf/prog_tests/btf_inline.c | 2 +-
 tools/testing/selftests/bpf/prog_tests/btf_sysfs.c  | 2 +-
 5 files changed, 7 insertions(+), 7 deletions(-)
