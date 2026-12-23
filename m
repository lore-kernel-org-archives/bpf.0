Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.133
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798004872;
	b=MXzlelnozS2xWXMOuQm1NB9BJk8I9klg5/phjgzBjxz8fx/KhY7hKwrGqzZc2LmqpPcB
	 ZAp4Sj/bWu1zX/uYcOWWExC43tJ3tkYKIlGuHJ6tT39NQmHsLw/LDPZgJZtcQkcs4o5hw
	 t6OzX+n/uyfdwx5h31ckP9UKlwSFmDivX78KjvkXhgFQFPXpSF48/I6kb4iMx0qJapnQB
	 z6LM36azWSLITvVedNj4sJrBxhyyhY13U7ia0NaqQJ0tsei1Ns0op5BKlbedUBWqhIJXh
	 4BqogtZ8hFOdzTRRN1FhEsaLLMyu9wUmbKzrBqyksydBpWuD1S1sMzcJDqwAHJLn6Iw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798004872;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=mpRobgb8o8hgLnf99d2+f+FxyOqN47hO+oPBMcsuRPo=;
	b=Vxrc4FBC1ARk7TFC+Mj1MMC8D3kdOCfdpw4ciBWIvxA7no6tb0lzph6injX32EGziNRZ
	 6B/gsvXcisPqshFp4Qs7zsE0QD6bg5BgtwBaQHPCmUvEnrNxC5hkztUDPCnIDTUF7qUER
	 w7tgaKlG4M4icL1nekXYTCwYXo9D5+Yhh7x2eoCG8Dugq/aMWY0ES05vqDm6EKMKH/HZn
	 +2QdMQh3ffLfgywfAGSDQ8U/GIGLMMHa2ruNPxz4dfkOQlebHZEoOZco0VOsJcym11gCR
	 Rz9peiUpwXkoS+fDAasQODhrJT33MMsuibHldidu18RfRxPnwuk5nsabQDo1tHqLZSg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z/R5vF9N";
	arc=none smtp.remote-ip=74.125.229.133
Received: from mail-dl2-f5.google.com (mail-dl2-f5.google.com [74.125.229.133])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D6DD8606A31A
	for <bpf@vger.kernel.org>; Wed, 23 Dec 2026 05:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D6DD8606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z/R5vF9N
Received: by mail-dl2-f5.google.com with SMTP id a92af1059eb24-1bd2ee5d04eso684279c88.1
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 21:47:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798004871; x=1798609671; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mpRobgb8o8hgLnf99d2+f+FxyOqN47hO+oPBMcsuRPo=;
        b=z/R5vF9NQsL/6lWbbhYimAq9/8FhQefc3GW+rcvMTmAUzRpOnx9Mk3yqg6sDTUiha6
         hax7AtTHOFkrhue3ngmfr1O6pAPm8+dIlZXGdiuAcc2hcDNPkLqKpsa+OrfM+bemqqp3
         tp4qMsthXDIjWSJ2jMAMHJtnYLHG9cm4FIlr6rxfRKYCzg/eVqiQcBhArM+HIhLxOF7m
         yGEWr16ERmYzRD8tps3OL8GOCBJJtXUDxB8DHKtoyhWnoq0gt9dNHwicA73b5tn0dkiU
         fXZlmXvdyIYxZTVNytkb4gDkFjZv4gfVUprwuV8OY4EnWu76/X3v0DnD6vo/GNnRImsI
         CHyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798004871; x=1798609671;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mpRobgb8o8hgLnf99d2+f+FxyOqN47hO+oPBMcsuRPo=;
        b=XZ0lZTKPCb/4JElJs00DfCn6/VBT+ViFICjrPo3EATLtQve81xjCQc59Mxx0Pk/AhU
         EWiVN6cvI4c7c6w6ZyNkX+1nlTdCtannxprBr+NrJKLE/JdcAAlySwNIsJTAZAa+0OhR
         cXdx5vhqOeaTHvejc1qjmCtPLWxU+B38UZy4PSeOTQONxObApfFPehvb+VxDGXcBfF5m
         7/hezJ5yLaM0G4Rc5iKIDAXbkAFgIfsBhY9zPpKS2y82oU2M4u4OeePtlo9gOIOMWya3
         7uoZcySvppR2rXsrszFerxxIqcYOv9YG6Fb5xIFE+Ah1tW3s8gTAv9BeuLsfz3Xfquvt
         mYnA==
X-Forwarded-Encrypted: i=1; AL+hErGZr/hzt3CGPxe3VuP5H0PlBjN1CGUGeW1FNzUjSXmTTMD77w2kZx/CQ69XwS+f10+PtlQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uF7ZawUanrLf0I7Cl/ZuUfZV+3jJhGMBCTVzcwR6U69g2HG4tUA
	nj94tbWpRF6nkL+hKztwctsOupdQB3IUYauKZ9YrW0YINs2roe3yRw/n
X-Gm-Gg: AZFdTZfwdzamWW7u7vdxp9OPmnUQEDCey5Ux2dbdCUVtHMWWPqsTDVXm0dXvMESDvBT
	XlSclyYgU5EUB138sMVQWQOmHwLEeI2NhPvoLf+fTWxSAVI0FAqnGJ4aWVgpnPGIsCOUkaOPcpH
	KOGowSksxFkEEZQCIomhYItyeyblBD0FBPDWBgkF1sOoM3X1lJxoVC+9u70txDGkFrZd/Ge1iGo
	UrpoaRyrd2+TwF0AtYC2NBktj2Fir7Xmx6W9gZde0a3IvYitAPuUPWNfyvXbLuX+I6rmuUKjxV9
	DLCtP8FrZbtv0WE7dAJPPNikisPqYEWeuJFeefjSE2nva+pTrR6ub4RBvzxA1pXrZqdzfgaGQK+
	mI0v3wVJeNUxHwn9vhcxyxEsdbRZhQUg/IdCGMm3wWj3MwGPlBWHPznY32jaSsRxeJRPGkXcAZy
	wMKyKNN6QHTRRrrLsie7FZnn+kFsx2YSLenQHuA1sNH/uuCt5MEHfAlY5uOj9IWD5hZR8/LxPXH
	/iCdIeiFCP5kgMi4JViNKMwLIqdDemp8LChYHF4KOwVUJMEug8OjYlc+8ld2SftQ9IWDP1Hd4D6
	zf5bB2hO2iPCHNzACYN6A1PIIUFkJcDWFFo1r5ddsL4Dtoy7DJw=
X-Received: by 2002:a05:701b:4518:10b0:1b7:7f4e:7fbd with SMTP id a92af1059eb24-1c9b8c29e89mr4326636c88.19.1798004870820;
        Tue, 22 Dec 2026 21:47:50 -0800 (PST)
Received: from [127.0.1.1] ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1c16074af22sm38065383c88.14.2026.12.22.21.47.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 21:47:50 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>
Cc: Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org
Subject: [PATCH bpf v2 3/3] bpf: Take a char in bpf_strrchr()
Date: Wed, 23 Dec 2026 13:47:15 +0800
Message-ID: <20261223054712.3047320-4-li.richking@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261223054712.3047320-1-li.richking@gmail.com>
References: <20261223054712.3047320-1-li.richking@gmail.com>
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

bpf_strrchr() declares the character to look for as int, while its
siblings bpf_strchr(), bpf_strnchr() and bpf_strchrnul() declare it as
char. The kernel is built with -funsigned-char, so the byte read from
the string is zero-extended before the "sc == c" comparison. In BPF C
programs, where char is signed by default, a byte >= 0x80 is passed
sign-extended instead, and the two never compare equal.

For a string with 0xe9 at index 2 and 5, bpf_strchr(s, '\xe9') returns
2, but bpf_strrchr(s, '\xe9') gets c = 0xffffffe9 (-23) against
sc = 233 and returns -ENOENT instead of 5.

Take a char like the other string kfuncs so that both sides share the
same 1-byte BTF prototype. With the RV64 and LoongArch64 BPF JITs now
zero-extending unsigned 1-byte kfunc arguments as well, add a byte
>= 0x80 case to string_kfuncs_success.

Fixes: e91370550f1f ("bpf: Add kfuncs for read-only string operations")
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Changes in v2:
- Prepend RV64 and LoongArch64 BPF JIT unsigned 1-byte/2-byte kfunc
  zero-extension fixes (patches 1/3 and 2/3) so the new high-bit
  selftest passes across RV64 and LoongArch64 as well (Sashiko).
- Shorten test_strrchr_hi() to fit within 80 columns.
- Link to v1: https://lore.kernel.org/r/20261221065554.10647-1-li.richking@gmail.com

Tested in QEMU across x86_64, arm64, riscv64 and loongarch64:
  before: test_strrchr_hi  retval=-2 expected=5 FAIL
  after:  test_strrchr_hi  retval=5  expected=5 PASS

AI tooling assisted with finding this mismatch, writing the selftest
case and running the multi-architecture QEMU tests.

 kernel/bpf/helpers.c                                      | 2 +-
 tools/testing/selftests/bpf/progs/string_kfuncs_success.c | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index b35b37ca09f0..1ee410de90f8 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -4228,7 +4228,7 @@ __bpf_kfunc int bpf_strchrnul(const char *s__ign, char c)
  * * %-E2BIG  - @s__ign is too large
  * * %-ERANGE - @s__ign is outside of kernel address space
  */
-__bpf_kfunc int bpf_strrchr(const char *s__ign, int c)
+__bpf_kfunc int bpf_strrchr(const char *s__ign, char c)
 {
 	char sc;
 	int i, last = -ENOENT;
diff --git a/tools/testing/selftests/bpf/progs/string_kfuncs_success.c b/tools/testing/selftests/bpf/progs/string_kfuncs_success.c
index f65b1226a81a..e1a718df3229 100644
--- a/tools/testing/selftests/bpf/progs/string_kfuncs_success.c
+++ b/tools/testing/selftests/bpf/progs/string_kfuncs_success.c
@@ -6,6 +6,7 @@
 #include "errno.h"
 
 char str[] = "hello world";
+char str_hi[] = "ab\351cd\351";
 
 #define __test(retval) SEC("syscall") __success __retval(retval)
 
@@ -34,6 +35,7 @@ __test(11) int test_strnchr_null(void *ctx) { return bpf_strnchr(str, 12, '\0');
 __test(-ENOENT) int test_strnchr_notfound(void *ctx) { return bpf_strnchr(str, 5, 'w'); }
 __test(9) int test_strrchr_found(void *ctx) { return bpf_strrchr(str, 'l'); }
 __test(11) int test_strrchr_null(void *ctx) { return bpf_strrchr(str, '\0'); }
+__test(5) int test_strrchr_hi(void *ctx) { return bpf_strrchr(str_hi, '\xe9'); }
 __test(-ENOENT) int test_strrchr_notfound(void *ctx) { return bpf_strrchr(str, 'x'); }
 __test(11) int test_strlen(void *ctx) { return bpf_strlen(str); }
 __test(11) int test_strnlen(void *ctx) { return bpf_strnlen(str, 12); }
-- 
2.43.0
