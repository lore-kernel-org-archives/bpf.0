Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797031896;
	b=RaM54Ni2Y4MZpSapApLiRvCxeJtHfLDWj457xKZxE4F7zZp6i5jPPNtP6HQEBd/POo//
	 wS1UO2dOHxuZnbACMuN05iyph3k9WiT10Vh72LT574Z9evzBKByBp9FOQ2xrvfGp9dP0B
	 TS01Gd58AA655ypmi5zuzqI4irQpS+QJU00GbHarE5wxhQLQQz0dI6KRw3oAUpYWusKyT
	 V4br4GEiRg9GDJWYsjncm3cRDOE5Vc2wmr5TBSUYDUb+jGbsjlP80pl698Oqkwecefdys
	 QgOI+XB9jFhbr57QW+2ESDHvBjyCmK78ZSr9aTJgNnRuiSXCstK938+MDm/LkNoqaXQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797031896;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=EgTo+B4sGfE5oetp9rwv7xpARH/ugU70OJV3n/1CaBk=;
	b=3KEOaL+4erDyg/buoBs7CfZh5TrKvIuc9qF5PHYuQnoWn6vhMEKUiJzBefc4x6Z3weQN
	 e+lp9Q34s0eM0f7g4U3skJsfEMvol1ZIVhAHVxVNuCl3KHxhsT/1vG+LR5V18INkmcVMK
	 MVQQbtnfWsvGyu9rNl1QhGjDIkGjBGbw+lpXWojdlX37mpBDAAMIkYswAvtJtJcxqD6Ar
	 UeOYZXB5pGum1I1C6FhTvx54eR3LJ6I1wea22nsdYg1osR/vV3BFm7y3mO4yGNuNWRJ/a
	 2tskgZiXkkO2nO6lOjO1MRlW1pvBTFO54sefsEh6vSsCzjEvGmbXxjxkGlFGKdAQrxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="Yq902yc/";
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 88DA9606A31D
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 23:31:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 88DA9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Yq902yc/
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0634667aaso6864225ad.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 15:31:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797031896; x=1797636696; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=EgTo+B4sGfE5oetp9rwv7xpARH/ugU70OJV3n/1CaBk=;
        b=Yq902yc/NzDXahXhyelvU7jvjaqpaHKpK6MYOICq2ZGkoPQxgxPtlr/tn+x6lb6gv+
         SFcM++USaNvgM14UEwKVUH9aL2RoeODT3/0fsFqC3/FSFye3ZUu5GC1G7Fny/UjF+vO7
         Pzg2OWl+UZQIBSUqyQK/zgjJyOqc5s+3PBttt3givfezkt1zDBjL15m4XbXgjIozaa0u
         vd2It9QGSTxy4A8EBvEbhAMwrGNAIbfWT9XgZfc0V0RSxqMssEkwTswROigN08IM4EpZ
         fNigOZvsbFvWipBKFgfcoumNHy9/+XUHFdoywk9HHxLpKZ9ye7orGaqIhD04ZsZ4V01e
         hKNQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797031896; x=1797636696;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=EgTo+B4sGfE5oetp9rwv7xpARH/ugU70OJV3n/1CaBk=;
        b=LuusPbU7Pn+HJE7RrJGb3aTPlpTyjgFhuKfx8GYPoTqWx+1EPi46J8lEuLLhuDF0WD
         09FCN6EZzkVoL/WgHxqAwTar9+aCFDbmn2Sy48Q85ca0Lxw5hyQONvzhau00R1PRNXKX
         tkAapWoGVGtynqSD5OE7cpJzmCnqOb+AH0AGwwnFegtedmzHdQCgtllGllXMxku18tpy
         tTy1gWgqHX6ua1RxDQOYO63SlbIdA+0ko8Z0m78zJ+mJmh/Jw0L3KK2uwZGItAOKDCH6
         NRT/ODETLJo4iR7vfpVqH8jRA0j6Fq92Z3vFc86x+8W18B2Ighd1mZ1wQYc1g5X6OFCg
         yiHg==
X-Gm-Message-State: AB4q+uHHA2r4YFnjkdVTJVZbhSEQrnNQqPmY8C68uqgBYefyLC9+IPf1
	fvW53a/EOAcG3qmMUPj4rxHvdu4VbW5XSupDXS9g9S0uuddI1v3KR8evRRvK0Q==
X-Gm-Gg: AZFdTZdqyXD98jhUSVSwLWAQjslvmJpTw+x18KSqb1fueSp2EnXMKZSKRBEpD57IGWe
	kSBENeftP/i3YQlwfv5bvAUn0Va2F5EJ9dUWEijd+ByePrtVzWNjPG1JKmNQJH3G2g9DbRcrRw3
	mkKMmYCPdjmO5/DS2ViPjWkHk0wst8okOhHSp7U6tF9ClvnOUBmxZn5sIuIIBWPVNZr9+fOQtZO
	vPp+az4ZqqUrtZLGo2TeGeLXFlltdlnimZbqG1huRIQiRUqQU2caIRlas2HJpTow3Ts7w5VsmVP
	/cngAie0payKwLdaSuUAcXflIHXQOVdxsad0QALPzmJL1AgyIq2FBtbcXi6/Ov2sFB9WfnUamXF
	TirOxVhvuVv9+Y+4iu2pc+wfFLeY5qLrlL1UFHMp0hsRDE+Ht+oE7pgauXEEWst8Cf30m82L2Js
	ps+m+6YRBUn29TDbbBkIhe5ASHKzuQt+7DuOPY1HtKfe5Jl4rHL1zKJEyy9b0OCILG9EmzHZrP5
	rWRtduuMiUyf5jQW3wuFeMHIFyyD/vsmBYYciTUjJ9B1hMp/73615rBJEKs/STwRavmt2HtK7OS
	tVNFkljkyURozKdgxlHUQBcdywmE8d6XrBa4LVpgdHzUOAfIhKOzUQ9NXGY0wSJgDunkZB8SXX2
	q7r/BIL6sz7GWXJOoWEPyHFVm1ICLOQy+vEYSH5/x3f8uZizOt7cp4/Dlf9H7C0R7EpsLyDQE9E
	AmS1jd5K9QfeF93HRDiCaACg==
X-Received: by 2002:a17:902:ce8f:b0:2ef:dc41:8a2d with SMTP id d9443c01a7336-2f49ac71d68mr5549765ad.3.1797031895611;
        Fri, 11 Dec 2026 15:31:35 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.254])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d8d597csm27461795ad.4.2026.12.11.15.31.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 15:31:35 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 2/2] selftests/bpf: Test a misaligned atomic on PTR_TO_MEM
Date: Fri, 11 Dec 2026 23:31:27 +0000
Message-ID: <20261211233127.703146-2-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261211233127.703146-1-alexei.starovoitov@gmail.com>
References: <20261211233127.703146-1-alexei.starovoitov@gmail.com>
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

Pass a misaligned pointer to a global function that does an atomic add.
Without the previous patch it's an oops on arm64, and on x86 with split
lock detection.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 .../selftests/bpf/progs/verifier_xadd.c       | 22 +++++++++++++++++++
 1 file changed, 22 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/verifier_xadd.c b/tools/testing/selftests/bpf/progs/verifier_xadd.c
index 7bde3da2f36e..f5c8b7d339b1 100644
--- a/tools/testing/selftests/bpf/progs/verifier_xadd.c
+++ b/tools/testing/selftests/bpf/progs/verifier_xadd.c
@@ -26,6 +26,28 @@ __naked void xadd_w_check_unaligned_stack(void)
 "	::: __clobber_all);
 }
 
+char buf[128] __attribute__((aligned(64)));
+
+__noinline int fetch_inc(__u64 *p)
+{
+	__u64 val = 1;
+
+	if (p)
+		asm volatile ("%[val] = atomic_fetch_add((u64 *)(%[p] + 0), %[val]);"
+			      : [val]"+r"(val) : [p]"r"(p) : "memory");
+	return val;
+}
+
+/* The insn crosses a cache line. It runs, or it faults and is skipped. Both fetch 0. */
+SEC("tc")
+__description("xadd/dw check unaligned mem")
+__arch_x86_64 __arch_arm64 __load_if_JITed()
+__success __retval(0)
+int xadd_dw_check_unaligned_mem(void *ctx)
+{
+	return fetch_inc((__u64 *)(buf + 60));
+}
+
 SEC("tc")
 __description("xadd/w check unaligned map")
 __failure __msg("misaligned value access off")
