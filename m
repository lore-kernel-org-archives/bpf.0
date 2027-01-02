Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=91.218.175.105
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895227;
	b=D1RnucPjyY/RQKhUkjMu0oOOgUu7ZNWNE3IOQ73Qr5XcNcIQ1ptzE+4iUKHEs5gJzHQ1
	 bN8l2RQVI1jhwM6XxVuMzNED0GRKRSOugBMiPDcsyYUDZW+N2c3WdZ4Fh856kskD2FjSK
	 x0ef1EPpuiGAorgGXRQVFCWEZSg5ExslrmkBSH9S36LmR2Iow6slluYH+J9NU/2ZFMtyG
	 DuT0WCueeJ2390ZAInq6cOcOXBzyXbpcpUrnng6yVsTwSOQ70kPlfConP1cLcFJMrlsIp
	 zWqrxbgd6Adx6zF52ShvSB3mYpBfIIdR4d+/gjwVH7cBOw48+CXhTO6bP8fiJpzJuBg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895227;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5iQWRk1p/nC0/RB7u14gFMw4L0bgxQIh+9s42ihboKI=;
	b=UfjHnftZ+9leLaNiswKw1xZaZjXBOeB5dtrikM+RkZ/ZN3de1ApA3Cgr3iTjWOkDm8zT
	 e7KIaFbAHAcjLmWcMcUK862Son7LaBCLur6C2OCZcKxmjfsIOWdavQwPj1DQqRUtku4Gf
	 nm3tvZQK38SX9xHHfY0g43FQNXqaSQ3wBaHQlFUZiLBPLLl9mozoV8DeYGyQfU5iwqG2c
	 Aqfq/FDyJ0aI39KAnABGnNXlcipurmdY9s4AX+GxpIoS6lceKEuumiLUMlptXMwXS79Da
	 rlekiK4IT2mGi2EAkYTAGRvkwf8sBGlrmLcViYuX7eHwdAA4NSi5mwYzYryk4dBj5Lg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=m6vgq86W;
	arc=none smtp.remote-ip=91.218.175.105
Received: from out-105.mta0.migadu.com (out-105.mta0.migadu.com [91.218.175.105])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7CF12606A31F
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 13:07:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7CF12606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=m6vgq86W
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=McGNzJbNMqgVOxuhd9jlkAlK9HNVUCjAZxnIPNVsMUQ=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798895224; v=1; x=1799500024;
 b=m6vgq86Wcdl3nDhWwv3Q0aGTHofOl+60JZbVYddJhAyTt7MucXQBRyx6973fT5Kie0XTrC5A
 kJWa+cPkGhMZELIjWkNMPCrqeQDWUhsNk7UrCc9iHAhlSBI/UC6O7phVfU3bIhJwUOg2j2oXJMu
 2JWsQqzNuMmLWp1ULFVDlwsY=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 7d603dcaa0dffdd5;
	Sat, 02 Jan 2027 13:07:04 +0000
X-Mizu-Trace-ID: 7d603dcaa0dffdd5
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: chenhuacai@kernel.org,
	yangtiezhu@loongson.cn
Cc: hengqi.chen@gmail.com,
	vincent.mc.li@gmail.com,
	guodongtai@kylinos.cn,
	bpf@vger.kernel.org,
	loongarch@lists.linux.dev
Subject: [RFC PATCH bpf-next 7/7] bpf: Allow CONFIG_BPF_FMODRET_SCAN on LoongArch
Date: Sat,  2 Jan 2027 05:06:00 -0800
Message-ID: <20270102130601.362621-8-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102130601.362621-1-dongtai.guo@linux.dev>
References: <20270102130601.362621-1-dongtai.guo@linux.dev>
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

From: George Guo <guodongtai@kylinos.cn>

Now that resolve_btfids can decode LoongArch64 code, allow the scan on
64-bit LoongArch. The checks for BTF, direct ftrace calls and LLVM on
the build host stay as they are.

The trampoline of LoongArch hands a0 to the caller, which the epilogue
of the program sets to the low 32 bits of BPF R0, sign-extended. So a
program which returns "w0 = -22" for an int function gives -22 to the
caller, as check_fmodret_retval() expects. Add LoongArch to the list in
its comment.

With GCC 15.2 and LLVM 21 on the build host, the scan of a LoongArch
kernel reports:

  FMODRET 9092 of 78423 functions are tagged, 0 of the 39614 which were scanned cannot be decoded

and the modules have 20786 tags. vfs_fallocate() gets
-95,-30,-29,-27,-26,-22,-21,-19,-9,-1 and do_dup2() no tag, as on
x86-64. Of the 55 functions in the table of the fmodret_retval
selftest, the tags of bpf_testmod.ko match for 54.
bpf_testmod_retval_compared() keeps -ENOENT, because GCC compiles
"err == -ENOENT ? 0 : err" in its caller to xor and maskeqz, which are
not a compare to the scan.

Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 kernel/bpf/Kconfig    | 2 +-
 kernel/bpf/verifier.c | 4 ++--
 2 files changed, 3 insertions(+), 3 deletions(-)

diff --git a/kernel/bpf/Kconfig b/kernel/bpf/Kconfig
index 307aa5a2b293..91f59b26309c 100644
--- a/kernel/bpf/Kconfig
+++ b/kernel/bpf/Kconfig
@@ -115,7 +115,7 @@ source "kernel/bpf/preload/Kconfig"
 config BPF_FMODRET_SCAN
 	bool "Find the functions which fmod_ret programs can attach to"
 	depends on BPF_SYSCALL && DEBUG_INFO_BTF
-	depends on X86_64 || ARM64
+	depends on X86_64 || ARM64 || (LOONGARCH && 64BIT)
 	depends on DYNAMIC_FTRACE_WITH_DIRECT_CALLS
 	depends on $(success,$(srctree)/tools/bpf/resolve_btfids/llvm-mc.sh $(SRCARCH))
 	help
diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index 03817f2f7ab4..2d410e629a78 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -20835,8 +20835,8 @@ static int check_fmodret_retval(struct bpf_verifier_env *env, int regno,
 	 * the value for an int function, so its caller sees -22. The low 32 bits
 	 * decide if the high ones are 0. Else the 64 bits have to be in the list.
 	 *
-	 * The trampolines of x86-64, arm64 and s390x do that: look here before
-	 * another architecture is added to CONFIG_BPF_FMODRET_SCAN.
+	 * The trampolines of x86-64, arm64, s390x and LoongArch do that: look here
+	 * before another architecture is added to CONFIG_BPF_FMODRET_SCAN.
 	 *
 	 * A pointer is compared in 64 bits. Its t->size is the id of the type it points to.
 	 */
-- 
2.53.0

