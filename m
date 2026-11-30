Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.44
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796061165;
	b=a5grgFyGu9jXa6cg9dDxO03TwfGMPEMkLnvIsYXBE1fJFhA8/kvLvsBqYjNdZ0IR2A0Z
	 N4/VL12tHQpAyPDigZgg7fXP6kglFAS77UmkZwvP/85HPdLkLjrj35FYLh8gUhcEItZ8Y
	 eMA/aQ4xzbuDr6UhtgQyLiq1wqoLsqM4J2gFLn9/sAaX6ynGUzlX8jwc4GNTvyMcN4XFH
	 x+hiDzggyYjvtfvqeoAPUgIIY3b2R0tsrwUpvKRqvjjOxma+/8Sru4Fb0FyMmj3+rinQq
	 Uj0rQCuhpvnBdG3VeZdGeGwDDOcfv7j6XJQYijai8xDMPQ5t5v0y0UsuVyXehQLNF3g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796061165;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=S0123mJwe81bpdDEk7vQ73hgPUEjMf6ajlqLQxM160E=;
	b=4/re6ahgnkGeMQz6FVg0gB7HtZyw9goc5vFjopC2HYzJqM4s0uR9Pq2zgEjjNtV9SKpf
	 Kz8avXMyIfaqjkJDvWyUJjfsH9xefklwVvU1+aRdA7JpFy48xMGp9sQ52LalknWmVJEVE
	 XmNzz9K1dqKicLROfk1D3BiMg2ugh70qoF/RkNVZhfCkoN5mI8UpphyMZMMZc0zSd4Brk
	 px5ITiNShl7Kx9bsJxdtS9ZZToqRY/sK8E7z5c6IpEjn8krctDtTkxOf3BJnSgJ77/CwR
	 KfmYBlX5LXpa+/+5ruwNkCTqHi07/Vz68xWBEoT5YZ2OKZOOxH9NKsMqwzRQSsco2Bg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dfF5EzGk;
	arc=none smtp.remote-ip=209.85.221.44
Received: from mail-wr1-f44.google.com (mail-wr1-f44.google.com [209.85.221.44])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E307606A329
	for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 17:52:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E307606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=dfF5EzGk
Received: by mail-wr1-f44.google.com with SMTP id ffacd0b85a97d-4c8fef0a906so216606f8f.1
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 09:52:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796061163; x=1796665963; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=S0123mJwe81bpdDEk7vQ73hgPUEjMf6ajlqLQxM160E=;
        b=dfF5EzGkWjfZVhCQcpAFKbOaCPTynay6gxeQmta2JpBbn8XdaOGYFU47Nr1eLTsRgX
         bBqnnz0CVTv0zoA/twBOocqvWJB3XQYl3bkvFt22utyprkly8JPfekVtlha36vQ2ylOP
         8hNPjBVAaclWjflT2Fm+c09s96GDdHZm7h5aJuc/ygeIKLz00qR+N1Xjd9M+OvT5XfWL
         M/vsDB1EcVKo+9V5ix2J21pc6HnoN7LXuBTCROqxe+eMytiOr/IpW2N7QU2RU4ANEXiv
         oxGkk8oIE/Zhwqs1rGxcmIv09g/TVn8TZk+wBu8C/kO0uceOqCgnA5IUiryWFZlo6son
         BEtQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796061163; x=1796665963;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=S0123mJwe81bpdDEk7vQ73hgPUEjMf6ajlqLQxM160E=;
        b=sNFMd0Z8xkS/CSU+j/v6rsCJWAU/NlPb4m3h5fJw6EsQzhSMCBD5BtmZfRfzOA9fc7
         yF/mYCI/yF/ibl9ueXhhcgARZg0nr3JIk7oltLjPXK29qpHLdVnENy5/DTe6sFKdAykh
         fJ4JykdA2pXyNpoUILmKVnTVAtsT4uvQw72vNePMdLzgxx0kobRlSf/rccUNNvtpUcwu
         ovrvZ4ywUS/wX2lnjf345785FAGnHu6EX406d8UWadq8DNffvc9vaYq/gMNXo9X8UfRZ
         x3cQcbjTnbB9SfzB10ScmbAeyQmQMb82nsTL1WM1WS+GuYH9jZjqXpnxbm0LH0lErzmS
         at/A==
X-Forwarded-Encrypted: i=1; AL+hErHmwAG2Ds63ChGD7rTKcv5AwslqjrrHpzichKVuIT5DcVfqbwwhjrXyLhAT2lkNm1zndZU=@vger.kernel.org
X-Gm-Message-State: APuU4Z9ZjR6Kxn0LWo+T0zzgUkVOXMHHawGdQpVurZXs5gPKoucm54fd
	qfwX0oAuK4CRpmRc9oqRVVZV3DuHzqotq2qh27xU0ieBBHh7osg/IE70
X-Gm-Gg: AZFdTZejo73AlzzPV4AtwkMMJVgzNRI01vei1HaRo+DFJGEOH+18VeJrpxSO7junDaD
	fhpCiLbIoWY4JZLyFplIGv9rsCY5DMyJ5NBAoaEX3XXPgVivLQiCYZmEOfh9+L3cOEr9jKydDr6
	O9BbY9ZO1cOiBwoHR4/eZaC7RfhMP9iVsdqTp0w8BEbe3zvj/9JfwUvbyuTHHcjzXJEX6ryytZf
	A57Br1z6Aq8hxhAFlaG9HzM7DaFyw8C97q5PbT8z5hc+3VI7LS/GGD9/nKJafu7FI7mWTr/PQ7f
	3sEAK+yMQleyP89YRypyXLbUl1B4484VLHU3ZY326o1T+qTlnfK8yjtJ+SnGt4sTwIYj0lYjmpr
	oEjFQt4XwOlbf7iUPzYiVrSJ7h6P3WZArpXyEPGof5xH6T7lB79AoWrBb3PC9KxjXZKWNlDzMIP
	spqRqy1GcEr1nhvOqtBbK6Ren+nfu4NIHlv4k7rWKax+wa2gKG3AHNrSNjp8Nm/jvOgPVAyeZl8
	0a5hcCFXaV3kKV2NHzHcrD06NrpqtaiKcA5/7tg6bL4MCYhPnl238B7F5ZToOD+1vQVbkAGmI1Q
	+jVOO6fvVNZYfjCp/PBgr1pcRXrj8OZJYCRaAFPIf5Qazyo/ZJgAFtWKzPATtzscbxou
X-Received: by 2002:a05:6000:2997:10b0:4a4:d03b:ef34 with SMTP id ffacd0b85a97d-4abb0e46a3bmr53280935f8f.17.1796061163386;
        Mon, 30 Nov 2026 09:52:43 -0800 (PST)
Received: from localhost.localdomain ([2a04:ee41:4:b2de:1ac0:4dff:fe0f:3782])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ab9cf005f2sm55159452f8f.45.2026.11.30.09.52.42
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 09:52:42 -0800 (PST)
From: Anton Protopopov <a.s.protopopov@gmail.com>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Alan Maguire <almagui@kernel.org>,
	John Fastabend <john.fastabend@gmail.com>,
	bpf@vger.kernel.org
Cc: Anton Protopopov <a.s.protopopov@gmail.com>
Subject: [PATCH v2 bpf-next 5/5] selftests/bpf: Test fmod_ret on functions that return a pointer
Date: Mon, 30 Nov 2026 18:04:22 +0000
Message-ID: <20261130180425.150703-6-a.s.protopopov@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261130180425.150703-1-a.s.protopopov@gmail.com>
References: <20261130180425.150703-1-a.s.protopopov@gmail.com>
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

bpf_testmod_retval_pointer() returns ERR_PTR(-EINVAL) or NULL. Expect
the tag "bpf_fmodret_retval:-22" for it and check that a program on
it may return ERR_PTR(-EINVAL).

Check that vmstat_start() has no tag: it takes a seq_file, returns
void * and may return ERR_PTR(-ENOMEM). It needs only CONFIG_PROC_FS,
which test_progs needs anyway.

Signed-off-by: Anton Protopopov <a.s.protopopov@gmail.com>
---
 .../testing/selftests/bpf/prog_tests/fmodret_retval.c  |  2 +-
 .../selftests/bpf/prog_tests/fmodret_untagged.c        |  2 ++
 tools/testing/selftests/bpf/progs/err.h                |  5 +++++
 tools/testing/selftests/bpf/progs/fmodret_retval.c     | 10 ++++++++++
 .../selftests/bpf/test_kmods/bpf_testmod_retval.c      |  2 +-
 5 files changed, 19 insertions(+), 2 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/fmodret_retval.c b/tools/testing/selftests/bpf/prog_tests/fmodret_retval.c
index 281c6192e570..ef2a57f52dac 100644
--- a/tools/testing/selftests/bpf/prog_tests/fmodret_retval.c
+++ b/tools/testing/selftests/bpf/prog_tests/fmodret_retval.c
@@ -24,7 +24,7 @@ static const struct {
 	{ "bpf_testmod_retval_no_effect",	"-28,-22,-16" },
 	{ "bpf_testmod_retval_err_ptr",		"-34,-14" },
 	{ "bpf_testmod_retval_no_branch",	"-14" },
-	{ "bpf_testmod_retval_pointer",		"" },
+	{ "bpf_testmod_retval_pointer",		"-22" },
 	{ "bpf_testmod_retval_argument",	"" },
 	{ "bpf_testmod_retval_notrace",		"" },
 	{ "bpf_testmod_retval_variadic",	"" },
diff --git a/tools/testing/selftests/bpf/prog_tests/fmodret_untagged.c b/tools/testing/selftests/bpf/prog_tests/fmodret_untagged.c
index 9f4b0586fe8f..aeb70c75e7ff 100644
--- a/tools/testing/selftests/bpf/prog_tests/fmodret_untagged.c
+++ b/tools/testing/selftests/bpf/prog_tests/fmodret_untagged.c
@@ -11,6 +11,8 @@ static const char * const funcs[] = {
 	"sock_map_delete_elem",
 	/* A helper */
 	"sk_skb_adjust_room",
+	/* Takes a seq_file and returns void * */
+	"vmstat_start",
 	/* By name */
 	"copy_from_kernel_nofault",
 	/* By prefix */
diff --git a/tools/testing/selftests/bpf/progs/err.h b/tools/testing/selftests/bpf/progs/err.h
index 38529779a236..be3100752d35 100644
--- a/tools/testing/selftests/bpf/progs/err.h
+++ b/tools/testing/selftests/bpf/progs/err.h
@@ -25,4 +25,9 @@ static inline long PTR_ERR(const void *ptr)
 	return (long) ptr;
 }
 
+static inline void *ERR_PTR(long error)
+{
+	return (void *) error;
+}
+
 #endif /* __ERR_H__ */
diff --git a/tools/testing/selftests/bpf/progs/fmodret_retval.c b/tools/testing/selftests/bpf/progs/fmodret_retval.c
index ae2332bff2f0..bc1c4f351625 100644
--- a/tools/testing/selftests/bpf/progs/fmodret_retval.c
+++ b/tools/testing/selftests/bpf/progs/fmodret_retval.c
@@ -10,6 +10,7 @@
 #include <bpf/bpf_tracing.h>
 #include "bpf_misc.h"
 #include "bpf_experimental.h"
+#include "err.h"
 
 char _license[] SEC("license") = "GPL";
 
@@ -108,6 +109,15 @@ __naked void zero_extended(void)
 	::: __clobber_all);
 }
 
+/* NULL calls the function */
+SEC("fmod_ret/bpf_testmod_retval_pointer")
+__load_if_JITed()
+__success
+void *BPF_PROG(err_ptr, int value)
+{
+	return value ? ERR_PTR(-EINVAL) : NULL;
+}
+
 /* A privileged program may return a pointer, but not here */
 SEC("fmod_ret/bpf_testmod_retval_called")
 __failure __msg("R0 is not a known value (ctx)")
diff --git a/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c b/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c
index ba48f0f393f3..7765a05275d6 100644
--- a/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c
+++ b/tools/testing/selftests/bpf/test_kmods/bpf_testmod_retval.c
@@ -131,7 +131,7 @@ static __used noinline int bpf_testmod_retval_no_branch(unsigned long left)
 	return left ? -EFAULT : 0;
 }
 
-/* Not an integer, and an error which is not returned */
+/* ERR_PTR() is an error, NULL is not */
 static __used noinline void *bpf_testmod_retval_pointer(int value)
 {
 	return value ? ERR_PTR(-EINVAL) : NULL;
-- 
2.43.0

