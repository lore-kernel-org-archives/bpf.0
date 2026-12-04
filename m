Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796403742;
	b=v5xMZMnbmnc7qvUN3RYEJB5kMmQpDcxxhCchS5gBROuWK/OOs6tqsyKKGmU0/IYS5Nsq
	 ssrf2vRwkvNUDHlyQbKAI9Glf4EvavKE7S0DV5jcZt7g8bwEWskllAlrjj8WLBrbBJR0L
	 zH4pAST/enuoyP0cFttMi9/gT1kVS58WNr9LOzWiFwOxyOz2eoWV6nwxnvWwj6Ae6gDvQ
	 PhVRODiGQTTlET4NfZwtw85ueVi6QyTgHjfVTfpT2Uydh2qa4sXM42os6xxWwHvMh4f9D
	 NgGw+tpvbTZSGvSFvJMX+nLPYlySwPo739BGKLnTyIfrbOMMoas4aiUCf8kmoz92cSA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796403742;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=PVWrLVGMFrbmcjVUyxxxCTur0s0M63ThSaEVgKGsdsM=;
	b=G7/tQWic4l7qpePuLStc7mDt54AiSE3+Fu1Ise5Q3EGgSxpVMRuLL9hFsa9urVW0P2tQ
	 QWvoJlK9DUIy5/wbPzv3hkOxAnFPkBIU5utImp0JmTq4xZPag1sNssS1H2Vk4vmUJERcv
	 eEtvQc3dBfU2Lf0y6bHzoPo+7Y2fORO6Bs9cp+eM8RRM29DgloR9WfV4cVi+g4PeY+7rR
	 8yHzGEkiDtPILpRbK34lL4EFqcoGXupDB74wHkSD2KTXntgBWNyag5F94aDfBEUY6grMq
	 K8EX82JXQfiuOgIweOYlK+fQAMCYEqMcK9wZXzgItz/X14KnvyzYrO5CwsgitYiYW4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c15q3A+r;
	arc=none smtp.remote-ip=209.85.221.51
Received: from mail-wr1-f51.google.com (mail-wr1-f51.google.com [209.85.221.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F55D606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 17:02:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F55D606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=c15q3A+r
Received: by mail-wr1-f51.google.com with SMTP id ffacd0b85a97d-4c84abcb549so974049f8f.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 09:02:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796403740; x=1797008540; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=PVWrLVGMFrbmcjVUyxxxCTur0s0M63ThSaEVgKGsdsM=;
        b=c15q3A+ruTY1qrogONP6OQhXkYgHHZXSxPwB++vz3Y5lggrGfYeMzycZ9g3M5ryZaH
         icCIAHTv/2krgyRazCSYla3L16eGiSb0KJH4G0mjtKQ1t56/5Hbq6CpSQeUG3V3TyR9K
         EOPr1EwADv2AuFa8OAVZB3uu8m0c6V+Pt1/K+D7gHUTVtvlaLZ1TP9MajNWitWkuIIA2
         24wVORGgnfQPz6STV5ix6nVInHif8PkbwELZ2FziGIVnxvNIB1Uvy0aK56gvRd+dIoLd
         5+pAB8Pqcb0wbmuxEfgFbYIGuxIrJUdooAiQfj/+iXjJT+kLuBw72cPEfccWB+M4ke1A
         Cmog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796403740; x=1797008540;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=PVWrLVGMFrbmcjVUyxxxCTur0s0M63ThSaEVgKGsdsM=;
        b=eNkbKEWEYhaJFLS7aic6kz60wk6FVmFuL7AV+c82qpVP6yB1nmy9REOBxhByzgJqXw
         wb2DAsV2n2rO68OFe54INj1GWnaZ9nBNBtB2Bdg/kCpKxjN0CiAes8/7mphrtTK+KBiD
         kEEwYOYxRJUdveepymXzEvNXqagmslM8nvA1VX5J9evM/SjIJQfOkX6ZX11miJve+DI2
         0JxpGub2x/pbwyzh77+qmr9/PU7mHhc6Ij+7W63Z6mw086SEqi76M/S85tvpJWgnLnGL
         CfSs+7WehQl/QsVF8jJ1/h0ltlB3ulrDu8310VVvS8h+Dj/VbnouzgKxzdJ7Qfx7bwcI
         qOkg==
X-Gm-Message-State: AB4q+uEhJjKTJ2Bg/U/DL7a01FdIkMU6VeaLQonXJQIv/ghL/P+Ep2BP
	NIy3qaFqo4D87g9vWUQcMNImKe9TiQaS+Ef4o/xUj4yGGtzNCfja+dc09xdGgADQziB4Ng==
X-Gm-Gg: AZFdTZeNM1uoCSrpI2Huz3zN9Y6VmHn0DZQOYJq0MQXj2LtAQClVxHIkP9ee2XBlzx2
	XcUsgqC7SMd+J3gLndlTsDqyy3NyV+FUiVHBXJrt/D+a4QTjNmGk4dclwo1KiwQTKQbRnG87F1N
	zenPpm6dndbAkNtdACUppaSZBxTJIvl2ymUwi/g9bVMZOCG5peOrO+GGMnqhR7gP92cw5QRQ+sq
	34gUbnE6yiHy9i2AtH19oL3elFXXLQcjJg7bYhGiLM9DY8JsAKniGkkwlElbhFgC5QXqgGnvsTa
	54zox7Gob53jMYrpK1PLyteOuNmVnptn1+5ABaaW8THZUATCDAUtHpGbLG7Wvs4z6bhTRVtiUQ9
	qT/IDZA3WmcOGW5r9KVbHIFU26NOc93IbC34UUkWvLMVUmqx+/61OWBxBaje4Fsgu841qf7Pkqg
	ZrQowMFu4ax9vPy6Yen1hSMnxV6a9axXZ1WljuxCwjIqv7bP1kcgtmJ4zELFq97QBEDqjIJFe/Z
	mJfrAjDKH8accMLphyiDd9whyHxo02dcGVmTVSkF5+KaB5eJ3+hmI/F4Ge1+01kr9ivvzgfmtN1
	HqMNTbjEdaOF1QBe12CGdRarGj0ZDbSCTAITOVK0Eu3II1QmBfW+xL7n+Wl5eBftM9QBvNfnl/b
	vkH6hWYcPjqQLZvSCFLQE+qzHYs7d/aBkiciTi7XzvXA4hJeNZTtzMg==
X-Received: by 2002:a05:6000:601:b0:498:be72:6371 with SMTP id ffacd0b85a97d-4d1e9285a14mr5665009f8f.21.1796403740136;
        Fri, 04 Dec 2026 09:02:20 -0800 (PST)
Received: from localhost.localdomain (static.160.129.13.49.clients.your-server.de. [49.13.129.160])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4d1723b8aadsm6375493f8f.18.2026.12.04.09.02.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 09:02:19 -0800 (PST)
From: Arsalan Yavari <arya48.yavari79@gmail.com>
To: bpf@vger.kernel.org,
	Quentin Monnet <qmo@kernel.org>
Cc: Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Arsalan Yavari <arya48.yavari79@gmail.com>
Subject: [PATCH bpf] bpftool: Fix address comparison in kernel_syms_cmp()
Date: Fri,  4 Dec 2026 20:32:06 +0330
Message-ID: <20261204170206.73462-1-arya48.yavari79@gmail.com>
X-Mailer: git-send-email 2.54.0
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

kernel_syms_cmp() subtracts two unsigned long symbol addresses and
returns the result as an int. On 64-bit systems this truncates the
difference to 32 bits, and on 32-bit systems unsigned differences
above INT_MAX become negative.

When /proc/kallsyms contains addresses at least 2 GiB apart, such as
low per-CPU symbol offsets alongside kernel text and module addresses,
the comparator can return the wrong sign or 0 for distinct addresses.
This breaks the qsort() ordering of dd->sym_mapping and causes
bsearch() in kernel_syms_search() to miss symbols or match the wrong
entry.

Compare the addresses directly instead of subtracting them, matching
cmp_addr_cookie() in link.c.

Fixes: 7105e828c087 ("bpf: allow for correlation of maps and helpers in dump")
Signed-off-by: Arsalan Yavari <arya48.yavari79@gmail.com>
---
 tools/bpf/bpftool/xlated_dumper.c | 7 +++++--
 1 file changed, 5 insertions(+), 2 deletions(-)

diff --git a/tools/bpf/bpftool/xlated_dumper.c b/tools/bpf/bpftool/xlated_dumper.c
index 5579173a6..d527fdfdf 100644
--- a/tools/bpf/bpftool/xlated_dumper.c
+++ b/tools/bpf/bpftool/xlated_dumper.c
@@ -19,8 +19,11 @@
 
 static int kernel_syms_cmp(const void *sym_a, const void *sym_b)
 {
-	return ((struct kernel_sym *)sym_a)->address -
-	       ((struct kernel_sym *)sym_b)->address;
+	const struct kernel_sym *a = sym_a, *b = sym_b;
+
+	if (a->address == b->address)
+		return 0;
+	return a->address < b->address ? -1 : 1;
 }
 
 void kernel_syms_load(struct dump_data *dd)
-- 
2.54.0 (Apple Git-157)

