Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796933729;
	b=MsoIjsG0jK628CWTYDoGZNIL1ZJoeU2c2UeVp+kBtxouuluesVBytpoWX4A/YnTlY9Zz
	 UykWRErK9E2tLFUduFFVeFQP792bZ+iXaDliJwkxtGehTAp32cS+ocB5L+EUu2nImK5xQ
	 BEdbxiC8p2rJScLglH47GRZLs6TpApjaSe7RRp01TGVa0xVjxR7x8J4etfpfYAn9+i2Fc
	 RHzeq+rceKLIb286S9iASv5YAGfyC2HXscN3V4p1tLDpyU6ixxcBGguERgBwvA6SyaGZ+
	 V3DjtP/D47TyIAhNJHWQeA4CNeFhvzDDMT+FdmFcIFnbo7cRUjP0XKUXIe2Is+vRlqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796933729;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:Content-Type:
	 Content-Transfer-Encoding;
	bh=BG5moj3JwogRr5HPINO1+9bFymzRnLh+pFNz/36ff1s=;
	b=DSPpbMj31sh350q8mDsgpVT6R304EE4VECuwBtD++YHVEyzdcsIF+4cIRHNPwwno1N4W
	 hpQNzp2NpEKr/2VxHy1LS+zPqFopLKsMJ+LqyWxYJkJGFhYlNNvrzgKNgWdupCc165+sW
	 XiJNjrzTx5lReDcEL2RRkE6dVMjn40HqASzdXqtC/mH0y4sNsWdYdvkFVLZYM8jIMi1j8
	 X8U4eIX2V7SxGzKhcsl32rroNa5KnGzVf9t72wdbLFG4ekOHd9WeIk0TepQna1/maN7N5
	 3pcKHWiijnEzYpBSx8dgT1zDR0XaiednlCZCyFr+1HNjwdonFi8IiXL3EajwLXiqAEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wz5IDSlL;
	arc=none smtp.remote-ip=209.85.128.46
Received: from mail-wm1-f46.google.com (mail-wm1-f46.google.com [209.85.128.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 35FFC606A31D
	for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 20:15:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 35FFC606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Wz5IDSlL
Received: by mail-wm1-f46.google.com with SMTP id 5b1f17b1804b1-4bc1cb35093so1748205e9.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 12:15:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796933727; x=1797538527; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=BG5moj3JwogRr5HPINO1+9bFymzRnLh+pFNz/36ff1s=;
        b=Wz5IDSlLY9aMeVI4LWTbeV9jiirq8vxnSgDLf0q2l4UKSondPyAXYvDwHUM4mwn963
         57HkOntuf6mRqa9G9I6aVSq7rZ27fL2QZQYPXP3AcfIf/kXzxPwRgGg5ZOw0coavrNux
         GpiOfArUGMF5rwq3hsuBPNLV7t9ZzhlfAJEzX6fOR54fyhngvjkxJRpgZvMOZ6PropEC
         vfNkpIpOotZDzDLeh80LEsEc4e3HeHbYjzRRfwt1Kw2HLJ6tQWJILK9K3BcbDdHW9/sd
         C4GjacXyxgpZx0wu/zEcNQB3LngC7ZbtLMj4PnYQgMK1O1SH86Ofv4I5PFz0kQcHzQMa
         4qdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796933727; x=1797538527;
        h=content-transfer-encoding:content-type:mime-version:message-id:date
         :subject:cc:to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=BG5moj3JwogRr5HPINO1+9bFymzRnLh+pFNz/36ff1s=;
        b=2JEbtzokqZN++GbXM+P0Do1duxHFumWVlRnDC6tM5D9cyB8lKwF7oMNO/eINNMMaSB
         O2iOc+jlxvxPoV2Bma2zBsAfUD1YOjsSWba6ppRwuV0A2Lw6jj/nhh20DskYvd0Y4AEN
         9KZP/ajRpGH18Cxn7xnHt0GmKnGNqC5YPfCQS1oFxTyhF8edFLn3nU1LVZTvdBJjgUCp
         xIRgqlY4zgLC/X6Ml1YGx71BH/TX1seC3XI3GTV6GmvBUWz/qXHWJqecRkTGoeVgdCqa
         8hSg1sfgdvqUHZNK9NvqNSlSePKySFnsfgcA6lDdnf3vppNI6pRc9RtPztV4x6FGtwUv
         xBCw==
X-Forwarded-Encrypted: i=1; AL+hErG7wT9rWmkPM0916LKodyicV0NxpGR2Yemst2ZUiBCwIvYGVDsh0uctLGAGUDxSSjr8FFw=@vger.kernel.org
X-Gm-Message-State: APuU4Z9jTSkfFTKhEs0b8az2uqw3TpsPqtVS+xaihHXfRxHGsQzbGv7H
	T6KN+oALeZp+hTw4Gf+IC1vHz7oUvCbsO5wiRbTNLXz/fJb6BBO071Z5
X-Gm-Gg: AZFdTZe+IGzEAhxxDxiHhrzHuNszRIgypMqtbVgMO/JHAk3p0R1grua3CgNuY3rJaXA
	kC0IdHll5zUJXN/Ultj0dOF8RDRp9BWmIZgN0Fqf+N5q93Xc9ANwBN+qsI/D+n3n2xdeAnaxUci
	LzzlgJ7jkBHbxr8HaRAxvx1lqEsYzNBJFnIFrmXkEWbpSUAU3+bIgFbg3GOWcOOf8kqZD57mPRM
	XKuZje50/NeJsQl07nJAoi3syJ29Gp8Pal1P2VUqXa4cAngii6cM1/GPsURwDnlYh5fz46S0uC0
	A+c5iJMVttcyHQGDKtygeZtmBuRIE97CYlaThh6IXoYzsMvUodfvJ1jUlQrYYBUAuKFZMEqCkJI
	bBvYOo8DIsMBkyuC9a6bFOnPG3LVi5mriTf78q9qmwXiP04wyXSQ2NgHpSOwDlkD1wDNju2L6xs
	tv1bTPYI4b7L2zdAU3ZKjhOAQFECCgnO5WXTiD/lxbo6+pfhjQ+yGVC5aNlX5aSD351cg4Id27F
	LvoZzpdpTnc+1cqD0tuOUro5v63KV8L1VpPC6Cung7rpKqY9bv4n/3kBpOI0UBqEQzeXEMTDJGB
	q5Wr7q0PikPK7wuCi4RT64/pzs1HnDyfuPHHDXoBEsWMZMt5ga5275gjiieCTRNqKOqB
X-Received: by 2002:a05:600c:310d:b0:4ba:7e6:53d6 with SMTP id 5b1f17b1804b1-4bc27a4d935mr7453935e9.33.1796933727439;
        Thu, 10 Dec 2026 12:15:27 -0800 (PST)
Received: from 164-37-236-41.. ([164.37.236.41])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4e341e7a242sm523213f8f.25.2026.12.10.12.15.25
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 12:15:26 -0800 (PST)
From: =?UTF-8?q?Mehmet=20R=C4=B1fat=20=C3=96zkal?= <mehmetozkal12@gmail.com>
To: qmo@kernel.org,
	bpf@vger.kernel.org
Cc: ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev
Subject: [PATCH bpf-next] bpftool: Only use -Wformat-signedness if the compiler supports it
Date: Thu, 10 Dec 2026 23:15:21 +0300
Message-ID: <20261210201523.335259-1-mehmetozkal12@gmail.com>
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
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Commit 8d86767be9c9 ("bpftool: Add -Wformat-signedness flag to detect
format errors") adds -Wformat-signedness to bpftool's CFLAGS. clang only
knows this flag since version 19; older clang prints "unknown warning
option '-Wformat-signedness'" for every file it compiles, 30 times for a
full bpftool build with clang 18.

Probe the compiler and add the flag only if it accepts it. GCC and
clang 19 and later keep the warning; older clang builds quietly.

The change was written with the help of Claude Code, an AI coding
assistant, and reviewed and tested by the author: bpftool builds
without warnings with GCC 13, clang 18 and clang 19, the flag is
passed to GCC and clang 19 and not to clang 18, and without this patch
clang 18 prints the warning 30 times.

Fixes: 8d86767be9c9 ("bpftool: Add -Wformat-signedness flag to detect format errors")
Closes: https://github.com/libbpf/bpftool/issues/189
Signed-off-by: Mehmet Rıfat Özkal <mehmetozkal12@gmail.com>
---
 tools/bpf/bpftool/Makefile | 3 +++
 1 file changed, 3 insertions(+)

diff --git a/tools/bpf/bpftool/Makefile b/tools/bpf/bpftool/Makefile
index 49dabf2ed..919d38154 100644
--- a/tools/bpf/bpftool/Makefile
+++ b/tools/bpf/bpftool/Makefile
@@ -69,7 +69,10 @@ CFLAGS += -O2
 CFLAGS += -W
 CFLAGS += -Wall
 CFLAGS += -Wextra
+# clang < 19 does not know -Wformat-signedness and warns on every file
+ifeq ($(shell $(CC) -Werror -Wformat-signedness -x c -c /dev/null -o /dev/null 2>/dev/null && echo y),y)
 CFLAGS += -Wformat-signedness
+endif
 CFLAGS += -Wno-unused-parameter
 CFLAGS += -Wno-missing-field-initializers
 CFLAGS += $(filter-out -Wswitch-enum -Wnested-externs,$(EXTRA_WARNINGS))

base-commit: b44c1fbc3808f72bebf59bad1cc1a00594b7d715
-- 
2.43.0

