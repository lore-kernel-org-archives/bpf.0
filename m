Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=114.242.206.163
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796015134;
	b=jG7JpxYZXD/+NNes07Hyk52maH2NtdnfXi2h+3iXhBMMc1bsfo6OnnyH6FaMZ19c8b04
	 y435Hn1lvE25IlPv8AgB9i9Ct1PIzcr2VWNH9X6hGXvDvUOTwCx6whtStAigxzTh+jWul
	 /hLAXms9diXQAUqpUxRz9p6q5spsF7I4/T33cA82dYeMKyDG9xCk9Yo0g4Ed0X4mBjxQK
	 G601pI/WBkcBdfVyCGWOlgMiA9I2fyvDhEmDFXUNcItWURijSpLH4upXP7ZeDuxM8gQmA
	 DQwAQJ2GdTt985qh30MkQj/tabkL5bui9smRsmAGm4W9S3u7HjVgonWM20bcrI1VS/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796015134;
	h=DMARC-Filter:Received:Received:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding:X-CM-TRANSID:X-CM-SenderInfo:
	 X-Coremail-Antispam;
	bh=VYbY5NNp7WYXmYvtxoAWPKZVTV/x9U7RgtUMuI30qNo=;
	b=d7ODp2WwF8pAtzDHtanx15ppYRsY5FNT7u+bY6SSSHhWHbqphzHEerh3BfByRQV7qvOU
	 UvBfXJgEElzx0vyNZAUAZ0+AB47KVHI0xTHfH5eXc3vkPhcTIIlojb2n/tkGtly1TYDKK
	 USSgBR1hevhDApgYDcPNEYFwioxmtBqlLy+Q4muRUp4nh4pGcXISiomPH1gIGVG5eRsrK
	 SXxSRdei6tnIXm0CyORHI+5wMJYEFH9lFKgALnl5CH0QtWsllVczc3cQVuuYFNkYm0/Tq
	 8OIyS58B1/lBbn3BMHLK87AT1EXUqSLVyovMZLo0qsQwbddm7kAim3QHkVW8WyXPx1Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=none header.from=loongson.cn;
	spf=pass smtp.mailfrom=loongson.cn;
	arc=none smtp.remote-ip=114.242.206.163
Received: from mail.loongson.cn (mail.loongson.cn [114.242.206.163])
	by smtp.subspace.kernel.org (Postfix) with ESMTP id 51B33606A327;
	Mon, 30 Nov 2026 05:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51B33606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=loongson.cn
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=loongson.cn
Received: from loongson.cn (unknown [123.138.236.242])
	by gateway (Coremail) with SMTP id _____8AxdvAbBA1rVykkAA--.35884S3;
	Mon, 30 Nov 2026 13:05:31 +0800 (CST)
Received: from linux.localdomain (unknown [123.138.236.242])
	by front1 (Coremail) with SMTP id qMiowJDxxMwZBA1rri44AA--.18425S3;
	Mon, 30 Nov 2026 13:05:30 +0800 (CST)
From: Tiezhu Yang <yangtiezhu@loongson.cn>
To: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>
Cc: bpf@vger.kernel.org,
	linux-kernel@vger.kernel.org
Subject: [PATCH bpf-next v3 1/2] selftests/bpf: Fix uprobe_autoattach test
Date: Mon, 30 Nov 2026 13:05:27 +0800
Message-ID: <20261130050528.21781-2-yangtiezhu@loongson.cn>
X-Mailer: git-send-email 2.42.0
In-Reply-To: <20261130050528.21781-1-yangtiezhu@loongson.cn>
References: <20261130050528.21781-1-yangtiezhu@loongson.cn>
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
X-CM-TRANSID:qMiowJDxxMwZBA1rri44AA--.18425S3
X-CM-SenderInfo: p1dqw3xlh2x3gn0dqz5rrqw2lrqou0/
X-Coremail-Antispam: 1Uk129KBj93XoWxAFyxury5ury7Xw18Ar43urX_yoWrWr1rpa
	97urW7KF9aqw43ZFyUGayUWF4Fqr4qvr15Jrn7t34fZr17Gr4kJw17KF4Ut3Z8GrZavw15
	Zw47trWrXFWxZFgCm3ZEXasCq-sJn29KB7ZKAUJUUUU5529EdanIXcx71UUUUU7KY7ZEXa
	sCq-sGcSsGvfJ3Ic02F40EFcxC0VAKzVAqx4xG6I80ebIjqfuFe4nvWSU5nxnvy29KBjDU
	0xBIdaVrnRJUUUkYb4IE77IF4wAFF20E14v26r1j6r4UM7CY07I20VC2zVCF04k26cxKx2
	IYs7xG6rWj6s0DM7CIcVAFz4kK6r1Y6r17M28lY4IEw2IIxxk0rwA2F7IY1VAKz4vEj48v
	e4kI8wA2z4x0Y4vE2Ix0cI8IcVAFwI0_Jr0_JF4l84ACjcxK6xIIjxv20xvEc7CjxVAFwI
	0_Jr0_Gr1l84ACjcxK6I8E87Iv67AKxVWxJVW8Jr1l84ACjcxK6I8E87Iv6xkF7I0E14v2
	6r4UJVWxJr1le2I262IYc4CY6c8Ij28IcVAaY2xG8wAqjxCEc2xF0cIa020Ex4CE44I27w
	Aqx4xG64xvF2IEw4CE5I8CrVC2j2WlYx0E2Ix0cI8IcVAFwI0_JF0_Jw1lYx0Ex4A2jsIE
	14v26r1j6r4UMcvjeVCFs4IE7xkEbVWUJVW8JwACjcxG0xvY0x0EwIxGrwCF04k20xvY0x
	0EwIxGrwCFx2IqxVCFs4IE7xkEbVWUJVW8JwC20s026c02F40E14v26r1j6r18MI8I3I0E
	7480Y4vE14v26r106r1rMI8E67AF67kF1VAFwI0_JF0_Jw1lIxkGc2Ij64vIr41lIxAIcV
	C0I7IYx2IY67AKxVWUJVWUCwCI42IY6xIIjxv20xvEc7CjxVAFwI0_Jr0_Gr1lIxAIcVCF
	04k26cxKx2IYs7xG6r1j6r1xMIIF0xvEx4A2jsIE14v26r1j6r4UMIIF0xvEx4A2jsIEc7
	CjxVAFwI0_Jr0_GrUvcSsGvfC2KfnxnUUI43ZEXa7IU82g43UUUUU==

Commit bc72742bebec ("selftests/bpf: Validate arch-specific argument
registers limits") originally included the header "progs/bpf_misc.h"
in prog_tests/uprobe_autoattach.c so that FUNC_REG_ARG_CNT is defined
when checking argument assertions (arg4 through arg8).

Commit 8c2b5e90505e ("selftests/bpf: add bpf_for_each(), bpf_for(),
and bpf_repeat() macros") removed this include, causing the macro
FUNC_REG_ARG_CNT to evaluate to 0 in the preprocessor and silently
skipping all assertions beyond arg3 on every architecture.

Define a[FUNC_REG_ARG_CNT] in progs/test_uprobe_autoattach.c so the
skeleton takes the size of a[] from BTF, and iterate over the array
size of skel->bss->a in prog_tests/uprobe_autoattach.c rather than
relying on user-space preprocessor macros. Also use snprintf() to
keep the original "arg1".."arg8" subtest names in verbose output.

Here are the test results on LoongArch (default FUNC_REG_ARG_CNT
is 5).

Before:
  $ sudo ./test_progs -v -t uprobe_autoattach
  ...
  test_uprobe_autoattach:PASS:arg1 0 nsec
  test_uprobe_autoattach:PASS:arg2 0 nsec
  test_uprobe_autoattach:PASS:arg3 0 nsec
  #659     uprobe_autoattach:OK

After:
  $ sudo ./test_progs -v -t uprobe_autoattach
  ...
  test_uprobe_autoattach:PASS:arg1 0 nsec
  test_uprobe_autoattach:PASS:arg2 0 nsec
  test_uprobe_autoattach:PASS:arg3 0 nsec
  test_uprobe_autoattach:PASS:arg4 0 nsec
  test_uprobe_autoattach:PASS:arg5 0 nsec
  #659     uprobe_autoattach:OK

Fixes: 8c2b5e90505e ("selftests/bpf: add bpf_for_each(), bpf_for(), and bpf_repeat() macros")
Suggested-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Tiezhu Yang <yangtiezhu@loongson.cn>
---
 .../bpf/prog_tests/uprobe_autoattach.c        | 25 +++++--------------
 .../bpf/progs/test_uprobe_autoattach.c        |  2 +-
 2 files changed, 7 insertions(+), 20 deletions(-)

diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_autoattach.c b/tools/testing/selftests/bpf/prog_tests/uprobe_autoattach.c
index d5b3377aa33c..f8f486a443b6 100644
--- a/tools/testing/selftests/bpf/prog_tests/uprobe_autoattach.c
+++ b/tools/testing/selftests/bpf/prog_tests/uprobe_autoattach.c
@@ -17,7 +17,8 @@ void test_uprobe_autoattach(void)
 {
 	const char *devnull_str = "/dev/null";
 	struct test_uprobe_autoattach *skel;
-	int trigger_ret;
+	char buf[8];
+	int trigger_ret, i;
 	FILE *devnull;
 
 	skel = test_uprobe_autoattach__open_and_load();
@@ -49,24 +50,10 @@ void test_uprobe_autoattach(void)
 		  "check_uretprobe_byname2_rc");
 	ASSERT_EQ(skel->bss->uretprobe_byname2_ran, 4, "check_uretprobe_byname2_ran");
 
-	ASSERT_EQ(skel->bss->a[0], 1, "arg1");
-	ASSERT_EQ(skel->bss->a[1], 2, "arg2");
-	ASSERT_EQ(skel->bss->a[2], 3, "arg3");
-#if FUNC_REG_ARG_CNT > 3
-	ASSERT_EQ(skel->bss->a[3], 4, "arg4");
-#endif
-#if FUNC_REG_ARG_CNT > 4
-	ASSERT_EQ(skel->bss->a[4], 5, "arg5");
-#endif
-#if FUNC_REG_ARG_CNT > 5
-	ASSERT_EQ(skel->bss->a[5], 6, "arg6");
-#endif
-#if FUNC_REG_ARG_CNT > 6
-	ASSERT_EQ(skel->bss->a[6], 7, "arg7");
-#endif
-#if FUNC_REG_ARG_CNT > 7
-	ASSERT_EQ(skel->bss->a[7], 8, "arg8");
-#endif
+	for (i = 0; i < ARRAY_SIZE(skel->bss->a); i++) {
+		snprintf(buf, sizeof(buf), "arg%d", i + 1);
+		ASSERT_EQ(skel->bss->a[i], i + 1, buf);
+	}
 
 	fclose(devnull);
 cleanup:
diff --git a/tools/testing/selftests/bpf/progs/test_uprobe_autoattach.c b/tools/testing/selftests/bpf/progs/test_uprobe_autoattach.c
index da4bf89d004c..e59a4b8d1891 100644
--- a/tools/testing/selftests/bpf/progs/test_uprobe_autoattach.c
+++ b/tools/testing/selftests/bpf/progs/test_uprobe_autoattach.c
@@ -20,7 +20,7 @@ int uretprobe_byname2_ran = 0;
 
 int test_pid;
 
-int a[8];
+int a[FUNC_REG_ARG_CNT];
 
 /* This program cannot auto-attach, but that should not stop other
  * programs from attaching.
-- 
2.42.0

