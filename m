Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306292;
	b=nIDDXAIOGw4lFL8t3km3Xbgw6VuchqGGoZVFSZlXn8MANi43D18JuQzEBI3V248LBxW6
	 ZOz4HTT/EOufKyxdT3wP2a5Ly/RRPRedUzIPAJpv7QjdzPV/eNuZ9cMnUxcbGFTAS8FyN
	 QKv5UF3rlZvW3v/4EBGjZcA8Q7mAViYQN7GgJ0mX3suwyfWBiDYc3A+ONl3pDRUpOaQm3
	 g/zKY2JufUUcCBRgknlQLBCOpO7HTnxAelI809Rudu2PBC3GIa6hIkiVO3qhpEfxxfN3b
	 8BAprcWP0humOFBH1uc6GnH2eVydD9uA/DGBV6OCiOJW38kgCojt3a0Ex96HBHQsM9w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306292;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=oeujaHEKvOeYIQov/qGxCZC5PNWL384FOeXk8usl6zU=;
	b=2+8AEUdpQRvDghqJlIvcq2uH6Mm5PwmWpYZFNMP1BWXW/+VD9ePbM1zVBaspYRYe73GS
	 dl2C3Jm99As3FUuU5gjtJuj81r1Sq+FvlOrf0qnPOj+cJ0Sz9fmVe6CKQMnk/YN0bgll+
	 aesVaYyalzlPnlJMyHLX7W9whfafNPMapv9EyX9Rl78iO/lOm9jgfQW98fhvGcQfDOqQI
	 RgANvpI5io1m5zk5uLAH24CH9GOhN+8yUOZIWtx7KWOyew38sGIbsuQNArfshIeieP/Ah
	 cTQRCc/0Uw+UwktIxUq/bbvVWbGG4ANIBkQMMadoaXrUtzVaeIxjmpDnKoVewgPYGzA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bsTKOtX6;
	arc=none smtp.remote-ip=209.85.210.170
Received: from mail-pf1-f170.google.com (mail-pf1-f170.google.com [209.85.210.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D89AF606A332
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 13:58:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D89AF606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=bsTKOtX6
Received: by mail-pf1-f170.google.com with SMTP id d2e1a72fcca58-8b2382bf051so7524960b3a.3
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 05:58:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306291; x=1796911091; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=oeujaHEKvOeYIQov/qGxCZC5PNWL384FOeXk8usl6zU=;
        b=bsTKOtX6L70YyBL1VDx7M0GBfgGX3b2ebuZ+JJ4/Dn3zHqksJjXmV1N6DHxnjkopY/
         h0DXNDiXzCzqy5u4adKB21MXn/QcWvudYVZDmBTXEseel1SmV8REFprPlyoJbJApK7Xv
         irDLoZkqtIbmoGDgd3BQrZQGgi8NWo0o6Ou+I34J3Gyb+WknBhW/g205Xgyij/x6+Qax
         Rp342uNWFoae5KSZljTwPuL9zizb5JkhbLbPycQpWcSXpBXMS/+dPcKhUOE8YFYJB+7y
         BeyjMVVffFLQ4hM0qIZNf+II7zwPp+tpRtOmJ/kEb+NaDVofL4mlWk4KFjc6MkB4v3ro
         vilA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306291; x=1796911091;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=oeujaHEKvOeYIQov/qGxCZC5PNWL384FOeXk8usl6zU=;
        b=hgR35/iEkJ8/i7v0J9yxd04zBjsWRZTL9YCtyMX8NoxhNolTKyeMhQI92KBTM2F4Ie
         PxpI543aYPVrGCpxesB/Wpg71mkThL5tpaOJCT+XoYK9d8nDLdK1ineq5h6V66PqhdjB
         qrUHhtom86UhRkSm7/+YogS+i6QfeNlLiEqKTwetosW1cLX3GouGFPKO8V6fRFfgdM24
         CvVJe7wqKBYb2qV6apBYdmPt0gWnzGz7l9ZBSZZT4Z3M1fuot8RfliVm2CljK/5z8H3x
         T7+JZy0tVY9q+Sj8aFwx/A84dgu1pCfHmzdGPfEmD3R5fDZFyA3wGjPreDtB9kb3tUL4
         iz9Q==
X-Forwarded-Encrypted: i=1; AL+hErGYClWCgAwDMrHB0UJvW5FUvQiCc4nio7DwbLWwEqnpjdfYCKiwWf9M/uc7dSLxZ7oRWoM=@vger.kernel.org
X-Gm-Message-State: APuU4Z9q5eEEysaAFyuKrHlWsqoZSeBpIOGEHAvDcE43wlm/EmjVeXIZ
	1njTtxfEg7ekcsxBncDJ7RqrLiH6HGBNVmzusH6yp2VBnPdrVTpUSRM9ihFEDyMdC+M=
X-Gm-Gg: AZFdTZd9jYBQFUZQuQJHZy5zseP2MEvYWPkuTNHta4cAYBOvAsUq1+9eLZy5xiGc/Bl
	es5PO4Vmu216r2BhLiQW7Z3tzLKbG6yPjJ2g64I9VTZ/RkNFH5K0rOr4AwhYyIf9b3qtV8pVinN
	OPfGivcWdqRF6qyfRfwRqwqcd3hAobXvHpPS23aly9A0Q/W0Bm5DGOcrw6uAqINGGMyUZlIFcKS
	CypWJ0GLqCTv/3vJOUTlIq/vX6o3J/E8ymz8rFrrHnt2v0rOa3K2u4axn6E7M8QydmfGyJGFdJA
	7HR5YC+yo/m4Mv0JEZT5VnjUieJCkc4+XntAfVyof6IBovinrDhmd7tGAMAk+PjURTM5+1Uyyw8
	u4ErD4d0PU5LsKB4zbQ9uGrtoJy7QO9f7oj8uCp2xoUMPhGfQ7Bd49Y7XGOFRWbgvM4NAUVA7pE
	UHD5i5rHIQJgOe1Nqp7XDqzJ0i+2TaiHO0ecntaza0cS62PyvL7/MM9EwqhIdLW+fa269RM6LSd
	kxoNLNU6OCbtcolbPkaQuKO9TInvlfZaZAEbN0UYe4nj/A+HpEp4HCANa2XfQi3a4o9M6jbLZ7x
	iy8VY8Wx2nxW5d3ZGEpEQEjrK1Wpd7gtFw6K26PRT31+7Dovickmxg5t3Za2jzpHOqSU
X-Received: by 2002:a05:6a21:798c:b0:3f9:9114:8048 with SMTP id adf61e73a8af0-4014c253962mr41619162637.43.1796306291061;
        Thu, 03 Dec 2026 05:58:11 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.57.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:58:10 -0800 (PST)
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
Subject: [PATCH v11 10/10] riscv: select HAVE_CMPXCHG_LOCAL
Date: Thu,  3 Dec 2026 21:53:28 +0800
Message-Id: <20261203135328.32990-11-cuiyunhui@bytedance.com>
X-Mailer: git-send-email 2.39.2 (Apple Git-143)
In-Reply-To: <20261203135328.32990-1-cuiyunhui@bytedance.com>
References: <20261203135328.32990-1-cuiyunhui@bytedance.com>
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
