Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.229.8
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798109183;
	b=S3iqKPzV5WjefhL7AFjHZ1XK/eR+RlfFl6MJplV5jz3m6o0sVjYz7+Qj3uY+R1bf5ypI
	 9gBZyMKHHLqDgeytQVU4DZPvtO+k29/LxdrWoVW8SjoL41UIczMZ6byMLjqNjQ0VmQcXg
	 xcYCUpYqUcKVntK3aLJUKQk6bKjSRy6Lf4Qjar1TQJq+Z5L/qqd3qKc/8LY+bhBa6lyF5
	 LWdhZnO5ErZljfrvT0pvM3FbsJQR31/eYJ2ERpcYTIEquih8PLoHdCUjAkgImDDapRmEM
	 I2HO2H/Ph3WjIoaJTobadNOlzE6MNt8R9pzazGilZPzO7PPY7wGRWX2u4Vpnyff16Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798109183;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:MIME-Version:
	 Content-Transfer-Encoding;
	bh=wT5QERhYxaAY/2h4Vm2HPuUmmZ39umobu5ucP7i4PUA=;
	b=YLT3fOHnieyB+aPjYQqP5wrwD9BKZfCyq0dZhfDtNXSpbH7q5GNHHLbR3DWDXebUxEnu
	 mvtEMIn/yXDOjMeJGnhKDppUryrFkovogOyZMPiSmQ2sD3BtAgzmxToVogUnFMLa0cgUz
	 +yPN52KHFkAKFxRO9/cz575Q24tUFiw8r2sQHtvNwR/rCg/EGjrAM1Rn4teI6f+6mrSth
	 z3yiHx+zprtxp+17P/E7C9Jy4g61jUe7xB4XCGpDFSVb5zRtF+WwHgOWhim5xwoXl4p+L
	 8Jyrf0jx+9WHvB1AB1vc9UsxV8X0zSroK7gPFR7MbljwqcSGZNAFmE2Q8/3JlqE/oGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mCd9YoNn;
	arc=none smtp.remote-ip=74.125.229.8
Received: from mail-dy2-f8.google.com (mail-dy2-f8.google.com [74.125.229.8])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91F92606A31A
	for <bpf@vger.kernel.org>; Thu, 24 Dec 2026 10:46:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91F92606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mCd9YoNn
Received: by mail-dy2-f8.google.com with SMTP id 5a478bee46e88-38ada2def17so2149061eec.1
        for <bpf@vger.kernel.org>; Thu, 24 Dec 2026 02:46:22 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798109182; x=1798713982; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=wT5QERhYxaAY/2h4Vm2HPuUmmZ39umobu5ucP7i4PUA=;
        b=mCd9YoNnqhQTI2R1sSqLxYPQJt3GIqDXXqAV2NKVDz4PBJcUo4l38/Dmg8uyCbeHO1
         xtcaWkIQKwyLmO8ZmP5Gv72rYTh3Z1rW5vM31cpeqfsa3OeLoCXDbWwpiselpoQ4xoSr
         cTRFtCBZjU6+sgl8+ROJcXinoYcmgQRSJFplDLA2AJvE0Bu4OPw9RZAYisMVHYxRgGB8
         rtWji/WaMU6A72qbtFVjoZsSBwAH+QJaQGX5th9ZX8Tq/YDhFyHHw+auK+UeDRqV7zsX
         gGkm3cwflUdb8feEAVnGGUuuchsWWqJDRlkiyO6mplEay3++OQil3qLK3fxRn+GCw96v
         pLlA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798109182; x=1798713982;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=wT5QERhYxaAY/2h4Vm2HPuUmmZ39umobu5ucP7i4PUA=;
        b=sKbJ9VlzwFqv9aL/j7DN/aslw+13bVkwEVyzGpSsLcDyqq3E2wHspp75yh4PG7KZI8
         bsV/mu3Pa/NKLhDg67TVgrHOTUCDUcxWeoL5sSsvuciNRpoYnycLDKc36VfCFeIisKy+
         96bzhmTzbkM4mYdbaEjNSNECa5dipGvBXTaIwbhydrdpZrP70/BcZtt8Lhe6Tw75AOE1
         FhTSqspJGbncAKJ6fTiw3eBrXpLsj16ps6volnDCeKlluIN3sK36qLdRaZsLXEEbD/Qd
         IDJh9yeMfJcJQPJ0ZVXxMKeY0PokBB3nqzyfks6ya2CfvizIBGxaWtFLcXmY6epZ+/7U
         KwoQ==
X-Forwarded-Encrypted: i=1; AL+hErGgEV0AR/3Q6lnB9ZNzAxhqKDkLTy4pmEMzasg47p5ttyDFc+OsI4PJAOA++VT3F89z2C4=@vger.kernel.org
X-Gm-Message-State: AB4q+uFi/cJTmuVUTwmU1WRPUi8QHH/NcExzIquGzZHm2Ithm9qZ8yMI
	opPfflnbEwcnnLLvsCEDMJhMIfbswH2fWReWIokgBDqooFvKS+rUGIGw
X-Gm-Gg: AZFdTZf+NVUAq00Ssxm0ZT1/BBte9e3kXdLekCtNlTvbsCbqoNBanFK0Q+pZhgXS9yC
	6TURIQvvZ+OIrWJO3bL8jS/Q4urcTcpxN4iaLgnPQ/WQOpTGjYGixgpl2oPAzcCOJZalteRa8cK
	meAsUBcT+hVXv3v07WsgjCAKmJM1A+4L1jfuDaxN7MNxbiMIuZvO4UbV2bfiNVzcrthP4ynmi5B
	6BFZ0th92qf+enhT3bbF904o9bqOG3KJMrfHXlnb3F+1nMg36s9DuloGPD8FbQCFzSq8qAGMOAK
	NqBcazDudxe/kzs9gme47xq4fVBJfz/7u06d+KbEzjZCMf7gfG6WhUEoB11xaIDRykYKBwHBrq8
	IVkRaVOfmO17XwcAQ1BrVyaRNbuSstlEYRfPcSD/5PZ7XFKFRTJhrGGYuGUw1Zp5QzrbTfr6qXz
	qCZpTookIRx/DjG6H/wRK7fSuVSaSFhaLkcu7152rzweEgsXC1QeOyTjDOPGts8u7LmESw+ZZIS
	L6ee1E95mvCcenq7+P/j5bQn/wKZeOriMAJcneDbfnfijLZWiXiwy6XQfgQk62OYkKCt7gXoJgN
	OCXaqO6W74GP+8SsrXWf7fCn8NVbVxao9lRqm/YYWqf4+Q==
X-Received: by 2002:a05:7300:d505:b0:38a:bcd5:59d with SMTP id 5a478bee46e88-38b27967c3dmr12273211eec.20.1798109181647;
        Thu, 24 Dec 2026 02:46:21 -0800 (PST)
Received: from MS-A2.. ([38.71.27.225])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-38d267a474csm1460677eec.22.2026.12.24.02.46.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:46:21 -0800 (PST)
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
	Viktor Malik <vmalik@redhat.com>,
	Yuzuki Ishiyama <ishiyama@hpc.is.uec.ac.jp>,
	bpf@vger.kernel.org,
	linux-kselftest@vger.kernel.org,
	Alexei Starovoitov <alexei.starovoitov@gmail.com>
Subject: [PATCH bpf v3] bpf: Compare search characters as char in string kfuncs
Date: Thu, 24 Dec 2026 18:46:09 +0800
Message-ID: <20261224104612.3158986-1-li.richking@gmail.com>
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

Plain char can be signed in a BPF program and unsigned in the kernel.
When a program passes '\xe9' as -23, bpf_strrchr() compares that int
with the byte value 233 and returns -ENOENT instead of 5 for the last
occurrence in "ab\351cd\351".

The other three character searches take a plain char by value, so
they depend on how the argument is extended at the call site. Match
lib/string.c by taking an int in bpf_strnchr(), bpf_strchr(),
bpf_strchrnul(), and bpf_strrchr() and converting it to char when
comparing it with a string byte.

Add a regression test for the last occurrence of a high-bit byte.

Fixes: e91370550f1f ("bpf: Add kfuncs for read-only string operations")
Suggested-by: Alexei Starovoitov <alexei.starovoitov@gmail.com>
Link: https://lore.kernel.org/r/DNRVTVJ1Y4WB.1ZPSVPHBDI7Y4@gmail.com
Signed-off-by: Li Ruijian <li.richking@gmail.com>
---
Changes since v2:
- Drop both JIT patches and convert the int argument to char at the
  comparison in all four string search kfuncs (Alexei Starovoitov).
- Keep the high-bit selftest from v2 3/3.
- v2: https://lore.kernel.org/r/20261223054712.3047320-1-li.richking@gmail.com

Tested with test_progs -t string_kfuncs on x86_64 and arm64 (139/139
subtests pass).
OpenAI Codex helped apply the review feedback and run the tests.

 kernel/bpf/helpers.c                                 | 12 ++++++------
 .../selftests/bpf/progs/string_kfuncs_success.c      |  2 ++
 2 files changed, 8 insertions(+), 6 deletions(-)

diff --git a/kernel/bpf/helpers.c b/kernel/bpf/helpers.c
index b35b37ca09f0..c0efe1cf3e0d 100644
--- a/kernel/bpf/helpers.c
+++ b/kernel/bpf/helpers.c
@@ -4142,7 +4142,7 @@ __bpf_kfunc int bpf_strncasecmp(const char *s1__ign, const char *s2__ign, size_t
  * * %-E2BIG  - @s__ign is too large
  * * %-ERANGE - @s__ign is outside of kernel address space
  */
-__bpf_kfunc int bpf_strnchr(const char *s__ign, size_t count, char c)
+__bpf_kfunc int bpf_strnchr(const char *s__ign, size_t count, int c)
 {
 	char sc;
 	int i;
@@ -4153,7 +4153,7 @@ __bpf_kfunc int bpf_strnchr(const char *s__ign, size_t count, char c)
 	guard(pagefault)();
 	for (i = 0; i < count && i < XATTR_SIZE_MAX; i++) {
 		__get_kernel_nofault(&sc, s__ign, char, err_out);
-		if (sc == c)
+		if (sc == (char)c)
 			return i;
 		if (sc == '\0')
 			return -ENOENT;
@@ -4179,7 +4179,7 @@ __bpf_kfunc int bpf_strnchr(const char *s__ign, size_t count, char c)
  * * %-E2BIG  - @s__ign is too large
  * * %-ERANGE - @s__ign is outside of kernel address space
  */
-__bpf_kfunc int bpf_strchr(const char *s__ign, char c)
+__bpf_kfunc int bpf_strchr(const char *s__ign, int c)
 {
 	return bpf_strnchr(s__ign, XATTR_SIZE_MAX, c);
 }
@@ -4196,7 +4196,7 @@ __bpf_kfunc int bpf_strchr(const char *s__ign, char c)
  * * %-E2BIG  - @s__ign is too large
  * * %-ERANGE - @s__ign is outside of kernel address space
  */
-__bpf_kfunc int bpf_strchrnul(const char *s__ign, char c)
+__bpf_kfunc int bpf_strchrnul(const char *s__ign, int c)
 {
 	char sc;
 	int i;
@@ -4207,7 +4207,7 @@ __bpf_kfunc int bpf_strchrnul(const char *s__ign, char c)
 	guard(pagefault)();
 	for (i = 0; i < XATTR_SIZE_MAX; i++) {
 		__get_kernel_nofault(&sc, s__ign, char, err_out);
-		if (sc == '\0' || sc == c)
+		if (sc == '\0' || sc == (char)c)
 			return i;
 		s__ign++;
 	}
@@ -4239,7 +4239,7 @@ __bpf_kfunc int bpf_strrchr(const char *s__ign, int c)
 	guard(pagefault)();
 	for (i = 0; i < XATTR_SIZE_MAX; i++) {
 		__get_kernel_nofault(&sc, s__ign, char, err_out);
-		if (sc == c)
+		if (sc == (char)c)
 			last = i;
 		if (sc == '\0')
 			return last;
diff --git a/tools/testing/selftests/bpf/progs/string_kfuncs_success.c b/tools/testing/selftests/bpf/progs/string_kfuncs_success.c
index f65b1226a81a..53b97fdb1b1a 100644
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
