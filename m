Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795888388;
	b=bTHERGhg6Rxr0NwcWV83ZloQTi9WgDcGdqaLiI/Y9+aApC35abRdlqjAho11T9FUsOV+
	 K0WhS1SJJsgkh4iS7urMYJgMfHZKg3OyQX0WM/mXbP8UPqFWg4L6+wM8q/OyDc4O4ZYQG
	 FR5GxCKBpa5S/1YkCA+4FQed1VqRcIIBQrIias/2JB2L1XOUQdQWsZnVCe9O+i0U/Hi7+
	 U71ZWnbixcZMPtOZISqXYOf6sJaV/5YqRpirlLvCzd2+QZzae/0ykN+QkoQHKSLEW7XB3
	 fI7+J194FsK7qNTTyoSbx+VKne/05m3U7wKqs09YPAaTDJ5EalgmkWGEsO3kCyFKOfg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795888388;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Content-Type:Date:
	 Message-Id:Cc:Subject:From:To:In-Reply-To:References:
	 Content-Transfer-Encoding:MIME-Version;
	bh=dW8fV5BhpFKTL9BnhpD8Sjy34YF2VbyezCmdTf5pcpM=;
	b=WXSKqmMxHHYXyxd17DcjfI4RRMlwaAb1zlJVOdT7wgCIqlSdj1nHKYkwpoAtL8uRI2iK
	 alX9oAmmBGwz/JwC2loD910RWC+f6he6c8+iAAg0bisSsTDwtYS8vsUVQGdGcnuQDhpa3
	 eIsyBXbfnfsMnUK5R8d9gA/FU0aVEWykcOK1g2Ea3zk7IW53ccYDE7XJX4d6eHtlnVLDV
	 BGCjEGSyS4zJVgXJWoswfXxk38DSdDbPq5oYYJjt5RklAoSYFpNu87qz7NFunIEZ35csE
	 lxwZtSb4IKyDSSMUvzdQZZM4i7FGVi7RHbDzF8jA4CIDIFzfnDvO2MMS+ZGGc6zAxtA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJP7LG1B;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5BB4E606A321
	for <bpf@vger.kernel.org>; Sat, 28 Nov 2026 17:53:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5BB4E606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BJP7LG1B
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8a4c72951b8so5829989b3a.3
        for <bpf@vger.kernel.org>; Sat, 28 Nov 2026 09:53:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1795888388; x=1796493188; darn=vger.kernel.org;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=dW8fV5BhpFKTL9BnhpD8Sjy34YF2VbyezCmdTf5pcpM=;
        b=BJP7LG1B1vTPfPU2xFOFZbjor2mdE7woVso8fnUAgAfb4xccNmyGsfZh9YeU7DKziw
         CYjdxkAiDmsd59ZZOcFFv7Cwgq2iBEL1/aWM9c8qMkbnYwfL7lklSh2YSPR92lXTikFz
         WF+ix8sWMDX0fZLkAw+8SM2gNYxsId6xtxB7+7KjjKrBPWp1REYlNrvnMg4URZIq0gYW
         JxGaT12CO8BdlU0rN9PlFfIyKxXktXytABsGiPki3R4n2H/ZhfHqM7G6iknhrNIVNaLK
         9vKYQvpPUOW7RTyrvn8/w38qeePcepSRCGIL128zpMNJVpWCv6AavmxUJWg23U2x8bu/
         g3kw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1795888388; x=1796493188;
        h=mime-version:content-transfer-encoding:references:in-reply-to:to
         :from:subject:cc:message-id:date:content-type:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dW8fV5BhpFKTL9BnhpD8Sjy34YF2VbyezCmdTf5pcpM=;
        b=ShWDxAofiWKMZaStZ9Jd9H+PjTUxldn43XFMdvlxd5sUdlVMoZAkrvgraNBucrZMJa
         Sf4lOfK9wDkbbxf1bqN/Hp/sy2U4hj2JdKCg91UgzW/+bnbNo21F3gc9W+XAaukVZ89x
         cVKB+kQ48Zua8b5Nbv4YIB0abwqF2QmZRcqZ81t5EwDaHbPgvDx/r8/M1m5ZjSzULqm/
         p/tBocC1NsBrQiESW/wDt62hH9uZUCLovzu8aUQTDfMfaGeQIDCTuD3K0N/9IsrGHwdO
         00lzVzQhFH+3pXO4fetrgHbYhr3i9YK7Ss4SokfhfyvkMd2PlQcOEoErYzI5GbywUFSe
         16oQ==
X-Gm-Message-State: APuU4Z+IAtaXQNHlvzgg6oLQt/UgS2gUPTfdvqXg0h8vICk1To++g9NZ
	BEGieXYExPjuROn2Aayn4HEdlolL/+AQr7zsDJDV9wrgFzKnPyHY1lIa
X-Gm-Gg: AZFdTZed3gL5FWoG3iBesv26u+8zGkr1ETbEdiWTizLzh9mG7V0zBHLFj0vDmBpLgIJ
	8rNEeYVSUuRO0UOsLl0knV3+4tVG3vrHwhtePMHAtly/x2e3/B+b4GWBrZU+3OZdjc5vr+Kku9R
	n3nQE7+PCZ4b+KcvsCjU2bVZIGuEuL7bYZh9g9ERVf+2t9IKf5dVcjuePQ2jRNa9bHEk5rgiIq4
	X1RFy+mzpb59K16JlwOwd7ZJntFGMyFAN+IZ0GG/3rPdgDk8P2Dl2ZHlh7Nu+bEVqCO6Ah2LQJk
	ja9yAbj5mvOFrh4rTJtX8UkEL1fSO/U6sLn+EnL5Zr49QUBPnCAAE/ciVhZVkNrsGqHgnHr8Ubo
	94jYZSTL1KdC1AZX1RewMRxe18wV1XdBbCDZeuuDiNNN5dKl5SdGfejkEiG2hr5EU8q0rJXEnBf
	4yJFBqEJ6YScubBICqK7K0zAnn6jLBGElg/7Nu1/yrhW9QBj1EULNc3U0dvAyp5FyVKCg/wyCjb
	2+RZvV6Ys9I57UqRLqO5YyiWAi1wDVwXnxr3NMVZjq3R8rcxLAQRzv6SgGqtLOTxeN+/j2WjaAF
	hfeY/5J2u2zW3tiq7F8IUSbUMgMHcAi/R+s0lBDFjuDU7nEkjHmsayMWdbkXjaIjNXHAoc1C8xV
	gfqp5Vif97m+f5sy9P73JtQs0QbxNApjN2RM=
X-Received: by 2002:a05:6a00:4391:b0:899:5183:acdb with SMTP id d2e1a72fcca58-8c8796a7efemr25148090b3a.1.1795888387284;
        Sat, 28 Nov 2026 09:53:07 -0800 (PST)
Received: from localhost ([153.61.198.253])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c87285c05fsm14713220b3a.17.2026.11.28.09.53.06
        (version=TLS1_3 cipher=TLS_AES_128_GCM_SHA256 bits=128/128);
        Sat, 28 Nov 2026 09:53:06 -0800 (PST)
Content-Type: text/plain; charset=UTF-8
Date: Sat, 28 Nov 2026 17:53:06 +0000
Message-Id: <DN71AV8VDTH6.1S8NU2DSICAU0@gmail.com>
Cc: <bpf@vger.kernel.org>, <linux-kernel@vger.kernel.org>
Subject: Re: [PATCH bpf-next v2 1/2] selftests/bpf: Move FUNC_REG_ARG_CNT to
 bpf_arch_regs.h
From: "Alexei Starovoitov" <alexei.starovoitov@gmail.com>
To: "Tiezhu Yang" <yangtiezhu@loongson.cn>, "Daniel Borkmann"
 <daniel@iogearbox.net>, "Andrii Nakryiko" <andrii@kernel.org>, "Eduard
 Zingerman" <eddyz87@gmail.com>, "Kumar Kartikeya Dwivedi"
 <memxor@gmail.com>
In-Reply-To: <20261128091007.25084-2-yangtiezhu@loongson.cn>
References: <20261128091007.25084-1-yangtiezhu@loongson.cn> <20261128091007.25084-2-yangtiezhu@loongson.cn>
Content-Transfer-Encoding: 8bit
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0

On Sat, Nov 28, 2026 at 01:10 AM Tiezhu Yang <yangtiezhu@loongson.cn> wrote:
> prog_tests/uprobe_autoattach.c and progs/test_uprobe_autoattach.c
> to fix silent assertion skips.

riscv still skips arg6, arg7 and arg8.

> +#elif defined(__TARGET_ARCH_riscv) || defined(__riscv__)
> +#define FUNC_REG_ARG_CNT 8
> +#else
> +/* default to 5 for others */
> +#define FUNC_REG_ARG_CNT 5
> +#endif

User space doesn't need this macro.
The skeleton takes the size of a[] from BTF.
No need for a new header and a Makefile.skel rule.

The diff replaces both patches. 

diff --git a/tools/testing/selftests/bpf/prog_tests/uprobe_autoattach.c b/tools/testing/selftests/bpf/prog_tests/uprobe_autoattach.c
index d5b3377..5d9e016 100644
--- a/tools/testing/selftests/bpf/prog_tests/uprobe_autoattach.c
+++ b/tools/testing/selftests/bpf/prog_tests/uprobe_autoattach.c
@@ -17,7 +17,7 @@ void test_uprobe_autoattach(void)
 {
 	const char *devnull_str = "/dev/null";
 	struct test_uprobe_autoattach *skel;
-	int trigger_ret;
+	int trigger_ret, i;
 	FILE *devnull;
 
 	skel = test_uprobe_autoattach__open_and_load();
@@ -49,24 +49,8 @@ void test_uprobe_autoattach(void)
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
+	for (i = 0; i < ARRAY_SIZE(skel->bss->a); i++)
+		ASSERT_EQ(skel->bss->a[i], i + 1, "arg");
 
 	fclose(devnull);
 cleanup:
diff --git a/tools/testing/selftests/bpf/progs/bpf_misc.h b/tools/testing/selftests/bpf/progs/bpf_misc.h
index 6b930cb..8a30827 100644
--- a/tools/testing/selftests/bpf/progs/bpf_misc.h
+++ b/tools/testing/selftests/bpf/progs/bpf_misc.h
@@ -270,6 +270,8 @@
 #define FUNC_REG_ARG_CNT 6
 #elif defined(__TARGET_ARCH_riscv) || defined(__riscv__)
 #define FUNC_REG_ARG_CNT 8
+#elif defined(__TARGET_ARCH_loongarch)
+#define FUNC_REG_ARG_CNT 8
 #else
 /* default to 5 for others */
 #define FUNC_REG_ARG_CNT 5
diff --git a/tools/testing/selftests/bpf/progs/test_uprobe_autoattach.c b/tools/testing/selftests/bpf/progs/test_uprobe_autoattach.c
index da4bf89..e59a4b8 100644
--- a/tools/testing/selftests/bpf/progs/test_uprobe_autoattach.c
+++ b/tools/testing/selftests/bpf/progs/test_uprobe_autoattach.c
@@ -20,7 +20,7 @@ int uretprobe_byname2_ran = 0;
 
 int test_pid;
 
-int a[8];
+int a[FUNC_REG_ARG_CNT];
 
 /* This program cannot auto-attach, but that should not stop other
  * programs from attaching.

pw-bot: cr
