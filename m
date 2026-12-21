Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.9
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797836163;
	b=TFpcZ/SLHiOVV4X5GQ38/caD2S2nQDFDfgUjvrrEUlliPLNzzOq+UGiVX5oZPcB8P9LT
	 WbUP0GJaWGvQw74YkzBrPer7Cn3cQW3qa+et5ZAO+wco+d4SgwSqEeC4GNl/hYu8sN4He
	 MJ9UZMTMlnqjFwxlV+9TE0q2Dl2Cf03+dv8ZK4cEiLzBKrQeKAsWlC31ncOwqfQQLjYLm
	 id7S9sqJbiq3/ccFcZ07JhbiZc5E23mWeAEHn/MQO5kWmGPEVv3dcUU0oOY/wN/QIdotN
	 Spp9zJdzLIOj1PAjo4H3ERLbkorK5FyQfuHXcMNpKIsECfmoSwv6ZeeGu8q9OXYvrDA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797836163;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=BzImeTCQ2+ijbSHpGsAal/wiqDwe8WfzvJ7HkN795+Q=;
	b=rvDxsHUp+ETA7L5wwF/ojC/cI+2VTfwSxT2iz2iuxCEiNPqOYpOP/BR3XoujLAcAqf2E
	 V4D8t9reZo2WuLPhOFjrMbdC+0je1S93xIVpaR3Rj2RP6XevLd3df08BrEIiWdJoiKhKa
	 vce0hu8IFOWAvlGfX8R2p7F+iayExoK5LnGSTjMe0sPX1BdNXyk3H88VavlRmONCh9zvf
	 VjjNxyCJ4cLcmVKf2z1UtlblVLEno97iyxqJlr37OWBR1v2p+/8a0Jzrqs0b9iOTlKzN6
	 BGM/97+F/SPPXPKZ3aM+XKcYu6BHLLOZtFfo8x3DBYT2bPWfrrVqu9sDYovMzQ3Ar5w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QhNUtKOO;
	arc=none smtp.remote-ip=74.125.229.9
Received: from mail-dy2-f9.google.com (mail-dy2-f9.google.com [74.125.229.9])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 81DC8606A335
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 06:56:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 81DC8606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=QhNUtKOO
Received: by mail-dy2-f9.google.com with SMTP id 5a478bee46e88-36a6ce64b95so948752eec.1
        for <bpf@vger.kernel.org>; Sun, 20 Dec 2026 22:56:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797836162; x=1798440962; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BzImeTCQ2+ijbSHpGsAal/wiqDwe8WfzvJ7HkN795+Q=;
        b=QhNUtKOOgeUWjev2ID+UNqZukGFMMJU03KDuZie+ZF5uL6u+3RH9wZ6OMYB70vfJRl
         o0e2L1kl62gr6ZD0bIViEiMcdkjDAEy778pfMKaBWnOd4D/DaOnd65eJTJQkKsTeTD9O
         wbe4x28Zuogkw8zdgHWGrSo49RckUaIawSYbddLt6r98BgXICJejigEn6pI3inaACyXO
         47/zgZhA1+tIJRlsPs55NXMk0L9XFwW93Ms117rLNHQ2vhX7OR/6B47aVxFfvMxMINKX
         aJQRPry0AAiuC2LmjBgrXHtACryGu5cgODPYOoPxMYCVy27wTI8Pahzp0xaOCQffKdH3
         k01w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797836162; x=1798440962;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BzImeTCQ2+ijbSHpGsAal/wiqDwe8WfzvJ7HkN795+Q=;
        b=bOeoYKMwc6kCRoCWXpUHhWVPgYIU7FN2ndiHV2PkZDxDiIpeMU4LYbWY0sSiXDd6l1
         BLePrfc0vOCDJ0OhZBZ/vX3+esMmebylRkAw1KMobAHnHVmMjZpXbmsgULAtEymFNXuB
         lOo27uYNc6EbprnEmodBL67WSehwkvs2YhA/G9IYtHItO7rpGnWFOe7SUlLsIA0Hp5fm
         SUJooMQnt1HlnuXq+B6o6pr+IVG7YSxdXM6WX0InPzzXjqElA4fzCl1kq5jMPCOWxFFM
         RU3L4UL1jjXyapxAgfhWNAAfZnlbwH+Iutql5is03/iIi1zQvMq7Wh4UscpAkuTNNYwD
         xsuw==
X-Forwarded-Encrypted: i=1; AL+hErEclc4yR92o0RZEOo23xejpqQQHacRgQj2mcWzjuZFKfojWC43IU1FMOv48EuzSsNV7vp4=@vger.kernel.org
X-Gm-Message-State: AB4q+uEB8+a09yUQQlzHdx/Ue/sRqoe18zGtwN3whP3/gWFiRY2cWe1r
	8UvpKUguXlKMKeA21XMByFbDlEv9KdIkd/65ockrN0Bz8ty9HT9nfYOm
X-Gm-Gg: AZFdTZc2kfoQ1j5FyQBwrWvrsO80C56Wfgnc0k5A0S/0c2QOidy3BjPG1iyFVkkg7Ko
	lASu5OOGniPlInXtZDulHkUC2OLMB2MhVOab7E5R37sXS+ZZKf80ce92QwSIUK7746kZisXdHOG
	AvK6dE3OsmEph5g+t/d4BHJipx0nWnwUoIr9YD/aU+T8WZ14G+dhrfsrvte6Fabh8Q+f37h/iyi
	h/aRbBpXOWSUCH8pppmuPCEYSL2JOtGy+3UwyT0yR0LqknBhor14khrDiKXRbTzHsN3+T3mdTmj
	99Zyl9zYP+K+yogT3VF+QrNmWwICXCj5Z0vBzKk1FCb2URSlo2RuBGNQd71z9BC6OFscyB52kOg
	+06FG/jA8p7v7z1stcP6WY/g1Njf4OFt1MEsWyVU7Q07LP8IN4gxW1s1dMz9mK9a8Xx0Tv5RQ4e
	9IyHh92Ulu3/IpwkqBXaotXXukWtJwK/7LxA0o0cqxv1ZNX3mJgjvTgUituzcq2KBK3PKACseDw
	hrgSDl+x/h2YwYs9faobCFlB5Ah/cFm3EkLP9L04Gwu/CWeVGg4L0nh5szgqx3MC9ch8TE2C3Qh
	AMDV+7yUwtGBpRvg6rDWTOAYbT6xjDycGtIfaVqOJxueIWM=
X-Received: by 2002:a05:7300:5410:b0:384:2662:a7fe with SMTP id 5a478bee46e88-38a99fef17cmr10115083eec.1.1797836162472;
        Sun, 20 Dec 2026 22:56:02 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38a9a366873sm22000030eec.18.2026.12.20.22.55.58
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 20 Dec 2026 22:56:02 -0800 (PST)
From: Li Ruijian <li.richking@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Shuah Khan <shuah@kernel.org>,
	Yuzuki Ishiyama <ishiyama@hpc.is.uec.ac.jp>,
	Viktor Malik <vmalik@redhat.com>,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf] bpf: Take a char in bpf_strrchr()
Date: Mon, 21 Dec 2026 14:55:54 +0800
Message-ID: <20261221065554.10647-1-li.richking@gmail.com>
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

bpf_strrchr() declares the character to look for as int, while its
siblings bpf_strchr(), bpf_strnchr() and bpf_strchrnul() declare it as
char. The kernel is built with -funsigned-char, so the byte read from
the string is zero-extended before the "sc == c" comparison. A BPF
program built by clang, where char is signed, passes a byte >= 0x80
sign-extended instead, and the two never compare equal.

For a string with 0xe9 at index 2 and 5, bpf_strchr(s, '\xe9') returns
2, but bpf_strrchr(s, '\xe9') gets c = 0xffffffe9 (-23) against
sc = 233 and returns -ENOENT instead of 5.

Take a char like the other kfuncs so that both sides are truncated to
the same type. The BTF prototype changes only from int to char, which
the verifier treats as a scalar either way. Add a case with a byte
>= 0x80 to the existing string_kfuncs_success test.

Fixes: e91370550f1f ("bpf: Add kfuncs for read-only string operations")
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Tested on 7.4.0-rc7-next-20261216 in QEMU. The test_strrchr_* programs of
string_kfuncs_success.bpf.o on x86_64:

  before: test_strrchr_highbit  retval=-2 expected=5 FAIL
  after:  test_strrchr_highbit  retval=5  expected=5 PASS

A raw BPF_PROG_TEST_RUN reproducer gives the same before/after result on
arm64 (strrchr with c = -23: retval=-2 before, 5 after).

Claude and OpenAI Codex assisted with finding this mismatch, writing the
selftest case and running the QEMU tests.

 kernel/bpf/helpers.c                                      | 2 +-
 tools/testing/selftests/bpf/progs/string_kfuncs_success.c | 2 ++
 2 files changed, 3 insertions(+), 1 deletion(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index b946fc4f8517..27d3007e7d0a 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -4211,7 +4211,7 @@ __bpf_kfunc int bpf_strchrnul(const char *s__ign, char c)
  * * %-E2BIG  - @s__ign is too large
  * * %-ERANGE - @s__ign is outside of kernel address space
  */
-__bpf_kfunc int bpf_strrchr(const char *s__ign, int c)
+__bpf_kfunc int bpf_strrchr(const char *s__ign, char c)
 {
 	char sc;
 	int i, last = -ENOENT;
diff --git a/tools/testing/selftests/bpf/progs/string_kfuncs_success.c b/tools/testing/selftests/bpf/progs/string_kfuncs_success.c
index f65b1226a81a..286414388d8e 100644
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
+__test(5) int test_strrchr_highbit(void *ctx) { return bpf_strrchr(str_hi, '\xe9'); }
 __test(-ENOENT) int test_strrchr_notfound(void *ctx) { return bpf_strrchr(str, 'x'); }
 __test(11) int test_strlen(void *ctx) { return bpf_strlen(str); }
 __test(11) int test_strnlen(void *ctx) { return bpf_strnlen(str, 12); }
-- 
2.43.0

