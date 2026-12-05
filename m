Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796432723;
	b=MX0HgDm/zr1cCbQL1GeWMSUV6Gmk0MxxbQW5B/TwXq8b2pEJjuwXcCaeGfSHc6IYiuA+
	 zQFDz5doZD3gasVASKPi4IFTt9GzRVuwID5g39ikalDS5MNP86NLG7lzVB7MRP/KbYbt/
	 Du+j9OqmSiUX5VO9mjKRts2AlN4TrBdVDOolTEoVEmabugqeAHy16Ans+tnuXVjeNYQVk
	 J/o73ehRMqKEifaWlQfaxMck4q5NOoNYloZKNSZlJMEggc5SNsIHPAQ0PkELjx9jSSH69
	 I2PA47V1BIjy/APiWBWuKt9Ln2ydNr4hZEUnkK5SyELXxAQWe2JstOuGE/IRZ2nTZ2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796432723;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=bLztXB6A3r16MGyi8eFSY1mGNhyUlY/l+QP2ELNTi84=;
	b=gM+D4TBRp9FvqqUY9zKpXlqz48WLO6TPjCf3M7FjpwuVElJlBDxlzGm7AcbAGD2gn+/a
	 juDtuKboRe8Jg331u1aFqT8aVQHCKJnTY6V43fFfCt0Y6Axg5q17SvYY2H1fTlXFBY3e0
	 JmI+mPsGr16RqIi8kD885SujjPO0Mf4B5fRsdHVOfcG4i2qKjq6N810Hb4cChnFZyH9fB
	 dHhWwz1yh0eMlmWCp9+jPlKWAKv9ffiTRaS9uxLqsWUTfeLQ1xbwONvlniSu3WLkmEXPM
	 G194aqlOYuFPeJH19i368EJbrDda/AavuKMq6hjbEbCUv4QghSll2RwIIyjjxi2dCyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g93hnAKq;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6673E606A322
	for <bpf@vger.kernel.org>; Sat,  5 Dec 2026 01:05:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6673E606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=g93hnAKq
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8b68e59ab33so1126387b3a.2
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 17:05:23 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796432722; x=1797037522; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=bLztXB6A3r16MGyi8eFSY1mGNhyUlY/l+QP2ELNTi84=;
        b=g93hnAKqMuPzeEA/NBE/3VqI04bEX86JtMYNfikI7goImf4qD7D5T3q9vFMlIvpnK+
         xOdJYSly05PvbDnEFFs15F7dHnmsVLkVF3W9erujSf589EgG+mmIZaCJlwE6YOBmZBb9
         Ej/QXqYlcvXIhyPTNG/7pNSMlBr7+u+lAteCFEGvXhT0HSXNAGmYvuDcIua5+TO0rCCH
         H3zA73CwA6wh/omUIJTCiI9SwDIHf/vDjGXNlwjZJAsOjy1OyrJHOtgf3hWz0XBhCaKo
         rJBgbWxALzxeuxyom48ZtugoWMm+Q5enmUSlzmKFYok8/ftDqzYwV9f69sLAjs2JXZLg
         jk9Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796432722; x=1797037522;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=bLztXB6A3r16MGyi8eFSY1mGNhyUlY/l+QP2ELNTi84=;
        b=SVpZkJ8aHJ2NvbP4yq69Wjm2R++qtNi1mGKT5SW7B656Y4G7gZHyxeMsgNPyoc1UEm
         vNJ9xvhAyJpTtO1oVZ3va8EtOWzuQbKzJrPUtQ2UP5Fb/D9S+26/v5DWXcBsXBkBh+Yn
         IYmkMX9qESBwmjueav4Sr7yEql8cnXfGgU0j7CNPyDw2MtwesE7Af8VIbvHgpjiBN3Y5
         PWdmNZpkjYRx98m6yDfb+6ZRBCwI32QHyeXbFAk5Xj1PIGzQ07aIYlF+JQ5rWJt86nVc
         2PXmixI0HWueuLYauq6OeANuBC7/7g+DRxAUSkqzqCwP5OtejVjXwi7hiEygpPCqlDDt
         0gZw==
X-Gm-Message-State: AB4q+uHtT1M80z89BstwB8JC2q/NgAeFXWQBRP7GjmrpRIX/2GInkwdT
	FutKEIWzJ5zDUzr4Sl/MhM9f0YKp9ppE4VlByeQYzTSIdvP/z/5Ej543EUMU/A==
X-Gm-Gg: AZFdTZdOXx9tvHsmLlwGcFvGYiQbF2T5e9ctkHJ37iP1GMT634lTHuEMbPuG9oQtxdE
	lUtQW0tokog7PKJ6fqrlxZVVWIxhyeRt/M1QVI4wXTwEM16MIooGEX46GRLYSK2+oP7gWPUxFQM
	vOTHp4WBeCvV9SwWPRM0y4xoCsZEnz5Rq7zxtj1k4/LPoPRnHBeCh6Y/dZJmoztkegKs+jGfatg
	cwvFYUrxvwqczS9TZYfzD6rSr84dOjhnpNMn5VC/nxetk9ttK5PjhbqmMbcnxk77mUmr+TB4Io9
	f/bLkGENdBSQ357FQmnQ187jvVysPK2EmurzpahjBURZ0DmCz49aucGtNZByFY1RUWaGfYoy12S
	ZqKFY/I263XE0ifg74QhdkDwspdZyjBV16Ju1ijPbfIeeVE8X7m7qymiQXBpuNIa7gigxvAoj+Z
	aBOM7HZvIXUa4SiCoxL1tDR+PzB+/qZhg9Wz2KKfGkenxfh3hBzmVuX5IC5dcUCnBSA68GduKKZ
	bYdBS1dTyI3L5ZqXdwa4Wd4qzyDt9cjkYrt/5+aGEonOvSiXPzzg/krdGOMAtlmKwUlIY4O9Qem
	Io7J8jY4iDci5xDkpMCsULk9sZdM+kcyN+pS0lgqb531vL5oDhP3tFlnN20F2rMHAEFWzyosQqU
	k0+YgCN0/bPIsCahfqL3ZPQtsSJitzvXFstuqdqzs3urwonWowpXa6vcRid+/oasqoDInizhWUs
	Y=
X-Received: by 2002:a17:90b:2787:b0:3a8:185:cf40 with SMTP id 98e67ed59e1d1-3b5e065397bmr3358331a91.10.1796432722364;
        Fri, 04 Dec 2026 17:05:22 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5ddc36965sm6332287a91.8.2026.12.04.17.05.21
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 04 Dec 2026 17:05:21 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 0/4] libbpf: Fixes for light skeletons
Date: Sat,  5 Dec 2026 01:05:15 +0000
Message-ID: <20261205010519.2565529-1-alexei.starovoitov@gmail.com>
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

From: Alexei Starovoitov <ast@kernel.org>

A light skeleton is the way to build BPF programs into the kernel and to
sign them. Fix what it gets wrong:

  object has                        light skeleton today
  SEC("?...") program               fds of the next programs are shifted
  SEC("?.struct_ops.link") map      the generation fails
  arena with variables              bpftool gets SIGBUS
  jump table                        the loader has an fd of another process
  signature                         rejected with lockdown=confidentiality

Jump tables and an arena with variables or without map_extra are refused.
The rest works.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>

Alexei Starovoitov (4):
  libbpf, bpftool: Keep places of programs and maps in light skeletons
  libbpf: Do not map an arena in gen_loader
  libbpf: Clear the stack of a loader without a helper
  selftests/bpf: Test places of programs and maps in a light skeleton

 tools/bpf/bpftool/gen.c                       |  7 ++-
 tools/lib/bpf/bpf_gen_internal.h              |  4 +-
 tools/lib/bpf/gen_loader.c                    | 36 ++++-------
 tools/lib/bpf/libbpf.c                        | 46 +++++++++++---
 tools/testing/selftests/bpf/Makefile.skel     |  3 +-
 .../bpf/prog_tests/struct_ops_lskel.c         | 32 ++++++++++
 .../selftests/bpf/progs/struct_ops_places.c   | 63 +++++++++++++++++++
 7 files changed, 152 insertions(+), 39 deletions(-)
 create mode 100644 tools/testing/selftests/bpf/progs/struct_ops_places.c


base-commit: 988a2b6378e65021d5d1e4a001f5005f5bfbaa54
-- 
2.55.0

