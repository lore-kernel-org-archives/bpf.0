Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611226;
	b=KRj6hpiCypn1oewX7zs3qtPErG+KQUArOdx2LoLQoY/u3JWpiPbRAuc4vdvBMh0xjt3l
	 W2AuPxRm6lhDchzVPzndpfYDyeFWGy8aLxj7gaSCVj2rvtHTXHu9KD1qbm1dZWpr4Z68n
	 YsUtM54XxEao5iahjB/oQaE9ZRPq4rL6Zafk1zO6KWUizM2dVezdjwjXLEgFZBcCAOIWb
	 tZMeAcePzcmJN+1bckkMMqNBIbj9McxDQAjP2TCbrVMYQ5rb9GC84cVmM4K1lZSu/5Zfw
	 t7ClhXAaqC49Vl9xFI1Hfhh0IcBwY99psGB2Yp7aEBEEWCQYCNH0k/WsiuqEtdH88ug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611226;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
	b=A5XE3POSly+/BHhbpVijVWL65IiQprVajefjtJaCd8QJRMHeQZ4fLveRUPwSGNE7cVlN
	 8hTDn2PCGaWZLjkYV/h/0PzXBmAsMmnvIYeSoOfnP6GwUHQmwv3ucVvRRCUFQ0wiImFS2
	 lF8yRDk8SBFc43O26WIiTqSIFKWDFMENDyGJUTEmhGWQz/9J6RVdzwYwNpM/UVAMBsGqv
	 nF+RiBa2hmtwlpHs7eJ9AdcbR7s4X3yGkY7LAUlGH42uO7aeTjT/tJFUbTvwzwM+Wzt4W
	 lBXPWSERrF+/0cSTwVk/mL3Yh8gYxZVFHDSkDM2btKB3m13iHxvtFkoXQrQqfJme5Lw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=aTrwdyrT;
	arc=none smtp.remote-ip=74.125.82.175
Received: from mail-dy1-f175.google.com (mail-dy1-f175.google.com [74.125.82.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B2C9A606A33C
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 02:40:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B2C9A606A33C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=aTrwdyrT
Received: by mail-dy1-f175.google.com with SMTP id 5a478bee46e88-387504e1934so3000899eec.1
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 18:40:24 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611224; x=1797216024; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
        b=aTrwdyrTt75JW4ZoM5fDowB/nI+rFHb1+Y4euBL0756l4KfMK2EumIBHBdUoOU+zV2
         cy00aV1i6jZO8itBYs4avfOPLwjIYBDYZKCfKO6haWQL2rOGHnW1SUum+hFkICMW2K6x
         lHmFqTVtCCVwN0YVXpkJtqylKfoEd3IRCbdIWXqOlcd4HwRmSINXDaOiRdd1lbUeFoDq
         HScIyWPku1m0sTdTjORcAqwnas46FzBWGZdOb+rhqOTjzHXzHeiRyAMqJbOj2++mgRuY
         1jdNQidPvdfojZvusw3tVWUGi7xbfyvVaC8Vgwbx6UuBxXYci7bDWNmPU3JrECEKUvfp
         e6ig==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611224; x=1797216024;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=7pDwzjr17WQ9aUnkTHfItLY1s/LURmngYIa7Mvqu3cw=;
        b=xpX6JJq7ehHq4c2oBDU5EhQqV6cQb+k4fQQ0ectBdYcHmDBUUu+q/POdggTm0n+C4h
         vvSIRprdkQhCThEepSQrc3XoLEvrEAn/rvlDT8aEYzvj7qfcKVxEIcMe0UYZVEZuiOJF
         Hm9kpqWugYBl0RS4lWbdVfxv3FaPQ1P4E2qEzR6hL99YGiJgQTvnp8PJGBnwht32iPNU
         GutLIuSB79hLnygTRI2s00aT/uGlvio7ZyyAs/+HKp4AQoZnCRCARM2GO444R9Jr8/9m
         qIk7fXI8O++Nm1rRYpDjEmXRqz6g4szAJ4zTkbZGzBfeuKBNTz4r39Mc8yBjYAETLNhs
         Jk8A==
X-Forwarded-Encrypted: i=1; AL+hErEfxB7623duFYOUu1eI+rzsKoMS7FZjBjb1x+jgfbVKNNUoK+NM4IKMoKggU/gaHKCvuRs=@vger.kernel.org
X-Gm-Message-State: AB4q+uEqGechKJ1G1c6h8DwOXzwNuiRym2Y4tKCdEBfAXG6QT1leWfHP
	C3rIxHnRzAi4oV8gPYleUq1E8SCvP2vbsutl4O9z6rDE5+LC5ZrKyMUFO1ddUWtXbTs=
X-Gm-Gg: AZFdTZes6GvSnJyS09GwOwdV9coO9bUs9o2yCv4PkkQG5SzLdiVKCeEaMvC9x6u/ZCD
	O1+CK2VhNbB7eY3Adw6U3D4rp/eQV29MN9y8iDxqgIcLScY/WYgT3ZUhahYF2i70BFJjhj8zgD5
	QHSs/x27jUrKifJl5WVjHX07Yn8wENGjeyGYVNRiX5OB2VjoBGAJWKCk0GMpJ/XSr8tZji+1dO8
	ORoGRcBPVO3AVfINs937hFIUic8A9hSfdFteUuz238X9+0iv5mWYWszmu+52JmqHHBYyee0A49E
	xPN9wu6Nh3pyffibWhRVB0zi8UfEa1qoGQQ91ulADA5y0mYNrpSXcSSt26eHQbkMYW4P+4i3W1f
	vH0treYsMqonNtL9HgIRXSDI74Vx0EfJnp1wmWXZ+slr6drUPcXP3i1jpj3jVGCdH5OJXrT9Vm2
	jtK1rm5/m+GOdOJ/ugIrUo6EdEK8FHqUdsTFqFdQcs5tz1ASM59l1irD2gfqudn+Lbo9xZnG4mW
	noQAlofTrcbbhfWtJ06VE8YtOdQ9drfmAvFwF1tIM5v9lSimtkI0Cr6KRJx9yFZZRCkeTG3CVi2
	YdKYtvwl9/Do5TMG3fPxkJ8irrTl00viv2dvQdWpDG8d/f4IhsU4XOdV1tUDraOfbyP3NA==
X-Received: by 2002:a05:7301:705:b0:386:c6e4:5732 with SMTP id 5a478bee46e88-38751fbfe04mr9697732eec.3.1796611223640;
        Sun, 06 Dec 2026 18:40:23 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.40.06
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:40:23 -0800 (PST)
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
Subject: [PATCH v13 10/10] riscv: select HAVE_CMPXCHG_LOCAL
Date: Mon,  7 Dec 2026 10:35:53 +0800
Message-Id: <20261207023553.4591-11-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261207023553.4591-1-cuiyunhui@bytedance.com>
References: <20261207023553.4591-1-cuiyunhui@bytedance.com>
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

