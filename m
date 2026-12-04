Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796374952;
	b=bM1wlx8vQu8lHLJZh3BawKKdMmQLP5xCbjYVTQ1GpIrnK6ztS0iF1wwdqQ+YEG2e8YUE
	 Rm6c82iFhT/yREQndGhYo5sEGhRY/321LlVvJHgE5/JdWAp6WJ4hmEl8UXs+YcRg/KeFp
	 hDLZ72eZh5WeXvJhQYjcTtfiPMlsxkY+bG36Ssi08T2gtcwz7/NfBCK4wsjGZf1SAFYk7
	 Wfw/wXzntEcukXASg9+zNACE8EZitwgewxAJMeErMANnNQIDUTfzc9+4orFa4ZqVCf1Yf
	 AT+5n3JjOhT/COPUOdr6jvqY5DBd5FmCMox3NOqW8JWizuX6M9Q1Al8acGeI1WMH2Pw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796374952;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
	b=p4dJE1OyNaSi+P4Wnbeom+6AS9kMQNLhMT46y0cSqfi8OYhOL4t9+++l53xB1kj16Qjb
	 p+U3oPwxDgQKed5LNYK6+B72AMPaXyGA9FCjogSms40eWyRAGigVL/3wTdCx9WH/m3T5N
	 iWoUom3BS8m+of3/wF30akl/l7posdAjTXhepxQdCDz83/dGY7VbjXxG6rvuN9XdI+HBQ
	 9fs+G55oij28RfYxw3G/JIXUo5wj/Y4OBum8bVB/lNCeJInI5DJnU70skS3YAlgkvJd/U
	 zE+/VhpYM3zESr4SotpF4ZM635W9xMVgCwwS0g3G4tD2vgBXjd9OwbJ6frvOomrmQ7Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gN9nkOCn;
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id AE8E9606A322
	for <bpf@vger.kernel.org>; Fri,  4 Dec 2026 09:02:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org AE8E9606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=gN9nkOCn
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b59eb092f9so520392a91.1
        for <bpf@vger.kernel.org>; Fri, 04 Dec 2026 01:02:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796374951; x=1796979751; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
        b=gN9nkOCnTghuHm+J10PMOb9k57qknPW4IFskJPwbc7aQST6/j15mf6ZhP4b0FBt+xY
         KLX1Sq+pa3QyAAnm8m9rHL7J4NiW8Upw4XSfMordLNlMpy7GcsTKB+ixWMf0h6iOsWVl
         ZnLuyqviMLrkbCXneMdnVv1UTdfPSESBoMMddlFV2oyylFZlUf1ZUMPUx60ssV77jcuA
         4nhjASGUfPmn4zXZ4t9HGejhht4zoSy9V2UcOW+s6Ia5mxD2uQIG0QF/nof8soNmcDUI
         8o55sK4pvm75VriADwGcGjGKx+i+T8SjWbNm7SxFhG7fTpAtdIgXFt1Hbul21LaKVXxH
         IkdA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796374951; x=1796979751;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
        b=02yLlUoVBdL21RKOFbfCu8HKxvU0QcKMkthXYHG98YIXg9EE3t2IJLl7Ztnq2V1mhh
         CNhwoIG3KrIWl4Is+Z4D8tkDUsjJ7h3OCLa5f9PezmACyisq1k/OWcHdrq/uP6sOuPg1
         AERSoxecMyXUfNp5vXj1YaJfDXHCB8PmBJ0vw8zrm+F35PVqlvmIifgC0Ztq2ydEoJ/U
         m50wpbIdyYlezbZuN8PM59D6ADn6EguxIzQHUiASRhP2BT4Sf+vYAdV3z6WUiJ/80DDn
         FwlaH0PJWNktdEka8xtGO2ahIE8nUoxQhGNrIEZ5FU1vjXmSqhFTMsbYyVi/KBxEdM2F
         0rlg==
X-Forwarded-Encrypted: i=1; AL+hErFK0DG+nwe4mWn84u+Qjrjdc8GpiSEcAauhhn5LoYavhO/u7XboGtoc9n9+SUXN9a6nT2U=@vger.kernel.org
X-Gm-Message-State: APuU4Z+iDKcGIKoxgH3DBsmSAO2TKnQT1lxL+gnn0LnivxS/G71F9d0t
	cvqv1AIHQDhPMA7wBip9kJ+V3ScbOi8x5KoomFsvDTbQ6MAESkUnFVw+NAZ2prRkkSE=
X-Gm-Gg: AZFdTZdI0P7xltrAlKrDhizB7v3vyzfy6k0Uj49Jd8ly81pkfJnnv/sb8WxEfcN2tqx
	Mu0PEHfuVCdKmuccr7gJA9lpJFejkxr7YqFtFWhR0IYNdtV4/V9cnZxfQILLkT/GsZCqRWTUKyG
	9Ib/rbxt/UBVUxeMx+ZKT3OyIzNg3Ssy6wU6IL7R5Z05e3bTDEiPsCeVLvzveO9eNkRUL/so8Ru
	txGDvKJyabTif2SKBEimH+CxoYaz6EB7QZOGuXX2irA26gdeurLfNuELhXiUF5VhpiMHDHE5PiI
	SvaPoHmicxzMf6/6ehu8SwymuPWrzWhxLUkb9ziJpk/EP3HGTXT+hmJdhaZDeg7IG1O3GghflTI
	zoFfkzt0GqweOW7oX6apHxJ6q9EgsFnnG/GFFnwrsdE6RnuPjgzdHmQr3rrlSQ5yDvlL/biXzkh
	gAebj4Qp2/9iBrer5xNVB5V2fiNMOlGDYnHzJZ1IBpxHFd+IFpE0n9IJLCzCzZa1Y0TKEM66ESO
	z4IOXKfs2VYa8C0XDIz0ngxyMOTqPAvOwp+g+o/4bfIoMBsxTDwMkBlj/YQc+ED6cmrIDRU3gkT
	DFRzbSU+7KeH34Xabph9kvE6sZqewlHVX3fCgJmKCkiGFa1U+CLM9qKx8fQN+fD3fzc=
X-Received: by 2002:a17:90b:4c02:b0:3b5:32db:130 with SMTP id 98e67ed59e1d1-3b5e0619bd3mr740139a91.13.1796374950639;
        Fri, 04 Dec 2026 01:02:30 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7843862sm8255173a91.2.2026.12.04.01.02.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Fri, 04 Dec 2026 01:02:30 -0800 (PST)
From: Yunhui Cui <cuiyunhui@bytedance.com>
To: pjw@kernel.org,
	palmer@dabbelt.com,
	aou@eecs.berkeley.edu,
	alex@ghiti.fr,
	dennis@kernel.org,
	tj@kernel.org,
	cl@gentwo.org,
	oleg@redhat.com,
	ast@kernel.org,
	daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com,
	martin.lau@linux.dev,
	song@kernel.org,
	yonghong.song@linux.dev,
	jolsa@kernel.org,
	emil@etsalapatis.com,
	ihor.solodrai@linux.dev,
	bjorn@kernel.org,
	pulehui@huawei.com,
	puranjay@kernel.org,
	broonie@kernel.org,
	cuiyunhui@bytedance.com,
	dave@stgolabs.net,
	david.laight.linux@gmail.com,
	jszhang@kernel.org,
	tglx@kernel.org,
	conor.dooley@microchip.com,
	thuth@redhat.com,
	ajones@ventanamicro.com,
	ben.dooks@codethink.co.uk,
	rkrcmar@ventanamicro.com,
	samuel.holland@sifive.com,
	zong.li@sifive.com,
	debug@rivosinc.com,
	seanwascoding@gmail.com,
	andybnac@gmail.com,
	menglong8.dong@gmail.com,
	cyrilbur@tenstorrent.com,
	wangruikang@iscas.ac.cn,
	atishp@rivosinc.com,
	apatel@ventanamicro.com,
	arnd@arndb.de,
	nathan@kernel.org,
	nick.desaulniers+lkml@gmail.com,
	morbo@google.com,
	justinstitt@google.com,
	qingfang.deng@siflower.com.cn,
	linux-riscv@lists.infradead.org,
	linux-kernel@vger.kernel.org,
	linux-mm@kvack.org,
	bpf@vger.kernel.org,
	linux-arch@vger.kernel.org,
	llvm@lists.linux.dev
Subject: [PATCH v12 10/10] riscv: select HAVE_CMPXCHG_LOCAL
Date: Fri,  4 Dec 2026 16:58:58 +0800
Message-Id: <20261204085859.42277-11-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261204085859.42277-1-cuiyunhui@bytedance.com>
References: <20261204085859.42277-1-cuiyunhui@bytedance.com>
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

Select HAVE_CMPXCHG_LOCAL so mm/vmstat.c and lib/percpu_counter.c can use
this_cpu_try_cmpxchg() for local counter updates instead of masking
local interrupts.

Suggested-by: Davidlohr Bueso <dave@stgolabs.net>
Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 Documentation/features/locking/cmpxchg-local/arch-support.txt | 2 +-
 arch/riscv/Kconfig                                            | 1 +
 2 files changed, 2 insertions(+), 1 deletion(-)

diff --git a/Documentation/features/locking/cmpxchg-local/arch-support.txt b/Documentation/features/locking/cmpxchg-local/arch-support.txt
index 127e8159adaa6..c9811fb5ddfd4 100644
--- a/Documentation/features/locking/cmpxchg-local/arch-support.txt
+++ b/Documentation/features/locking/cmpxchg-local/arch-support.txt
@@ -20,7 +20,7 @@
     |    openrisc: | TODO |
     |      parisc: | TODO |
     |     powerpc: | TODO |
-    |       riscv: | TODO |
+    |       riscv: |  ok  |
     |        s390: |  ok  |
     |          sh: | TODO |
     |       sparc: | TODO |
diff --git a/arch/riscv/Kconfig b/arch/riscv/Kconfig
index 5d1bab5ff3316..11cbc682bd628 100644
--- a/arch/riscv/Kconfig
+++ b/arch/riscv/Kconfig
@@ -163,6 +163,7 @@ config RISCV
 	select HAVE_ARCH_VMAP_STACK if MMU && 64BIT
 	select HAVE_ASM_MODVERSIONS
 	select HAVE_BUILDTIME_MCOUNT_SORT
+	select HAVE_CMPXCHG_LOCAL
 	select HAVE_CONTEXT_TRACKING_USER
 	select HAVE_DEBUG_KMEMLEAK
 	select HAVE_DMA_CONTIGUOUS if MMU
-- 
2.39.5

