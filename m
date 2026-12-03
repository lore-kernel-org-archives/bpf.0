Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796306205;
	b=cOANS9sc8NBvj4SjBG58p7y4oOCD0ecr6FgVvNgnyskXCooGyzePVvpsmZ/oIpsfWvka
	 5dqG9t7jEAzKafiQDH2RAKM6NSdigLMY2K473+ahBNNnwwwyXk86rhji/H3SsyMCxCJCz
	 zQZO88VSVg57fQd/p+eMAHWstOcH98iCyHh1PBdsob3P3AkBDE5oArYzH3w4RRIeQmlh5
	 nK75+1Q4OrdgRUP9V7aKdujV4sRBr/3rbl7NR27PXhZ41ZO8TEpPNesgstLyWLhpscqzH
	 JK0DtAryOzMIXmSWqo1hSnYEtI6q/C9JlhEIT6kNkW6unORBZcneU2uUADXVLkB3/ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796306205;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=3EC8n9xv81a5pvCkA6n8xjKUjUhx2vN8/fGE7IrAyBo=;
	b=gRXs0DvANcx5JLESNywrxAsmDJJxAAHHolS9+5TObcddfq5jachxCe+TPnfcI41wjQUS
	 LjjJaoMjeQFyY0jcWc5MpU9/3ofbYkGWHHbMFJAX4p3PO8IMyjRtJSPXi6dzvtdewAl/s
	 AzqcEDZgu/a+wFv+hqwseX0KYPu0OLlW3QYPeZrHQyZoait2lbhfjeWwOTwlFZG7oOlz/
	 ramnrgWb48aVZ9D8l3OOKR4GfrTQ0IvEPjh6jpJRfFCTjGX/uyCOLv3SfspGcrvoM0cbi
	 jKlkAnr2cf2G+05IzeEYZPTDdALSJffqnVQ7nawmc8y6uM92FeFTfGWX4ONgCOpeV2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=eDn9iw85;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76762606A32F
	for <bpf@vger.kernel.org>; Thu,  3 Dec 2026 13:56:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76762606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=eDn9iw85
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-cde0daf3a2aso6315098a12.3
        for <bpf@vger.kernel.org>; Thu, 03 Dec 2026 05:56:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796306205; x=1796911005; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=3EC8n9xv81a5pvCkA6n8xjKUjUhx2vN8/fGE7IrAyBo=;
        b=eDn9iw85yTmJTuzJs7/R6zrYHHfu6YXX1UOifk+k0YJ/ZDXp/i3US4jP3d9GO3Y11y
         0LfMnwaofnZCJOTUUjeQeMJtChcJQaP1wsO9oIKjJX2/8asAXbKIHBZBFWmw2Pq5WE/x
         OBwz/Xrm0a7cO+lS8iQfZHraOuvGT1jj2YjOgzPbrnIS9L1cP1G275ZHLI/ZpmfxfQ/4
         mh/A8iWmRimLOzSrv9BgIFt0Ry3sIHpSjSRaQfpX/D95VUWYUrIP/S97rHeK7i25hQ72
         vdZ7Ae1UvIRw+OZmA/aMUdgzQhDSBlkDO41a8eZsjocQEeJn27VfDiCmbHXER9B2rkh0
         V9gQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796306205; x=1796911005;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=3EC8n9xv81a5pvCkA6n8xjKUjUhx2vN8/fGE7IrAyBo=;
        b=gUBn00WVD8HaH3l+BI4N2/Q5jU+UewWwDjkeWmibyP+JIacjskPsJMlVF42OA9TwU9
         fs5UkKspJKBKdkEuyBGZlX/c52b5JmFl4bxUkEhimeJBZk/ZnuD6WOKZXkoPEZFaU8hU
         0flLrv6pDFBwgPscqxiPYUmKATGfoO9N+W+FYkUkRVP6F8B2GhhHewtcCUtWxG+lJNMt
         ABiQFRTV/EiDnuRv2zEBb3h2IARl7O/0K8gpzHPaFO6T/zFuB8VSoMFf1JXbtgWLDW9v
         TH42oCHvgoqcOpsiryBD1RB76D7n3FQFetU8q+ksSFy3dK4oEj8ao8HHZFwqfL9YiWnp
         dq4A==
X-Forwarded-Encrypted: i=1; AL+hErHYbY6pPh+WOVCUkEfUgjurLUJS3Mq2iuQMaaaUNDQIqm7wfgVFZG8lR7PW4zVVDySHAQ4=@vger.kernel.org
X-Gm-Message-State: APuU4Z+Z0D0+8q//UT8RSUm/35fS494KyItkCorYO48edm1enV+0yW5/
	FOwqzjJwA19DoKdVv0vT0LhhpgnSiTSU/aIJHvWObg/fqu6m5aLYvRARXI98lMoU1kI=
X-Gm-Gg: AZFdTZcSg3tjDeHgp0qF/tww/ODNafwNRJ8rjy4a3NBrkCLHKuikSas/0VlkguKrXGr
	ZNTp6di3XVHUA9kwFVKp7mFXwwydH6r2aOyWMRyYq4jvfCxR8B5zGqtfun7JuFPQpGSpb8CQYlZ
	tURTw7ZcHI4BiXp+IxlPrQlNxyZsiPDZ8H1X/XP4mGckOZik1iIDpLs4jwPR+/Ub/fCQjtvv6Y+
	WBacc1nUW+sOagaPFO7tuxCBAp12LtdhlJe1weYgvT8V3kcRWcS/sbRTko29vUuLspUM/j2eBen
	9tzFGwYvCQa9dOtZ+JhAek1S/qHt9V3fH4/iZ2TD6J48W38KKQtqBvtyEBja/viSavRCH4yLchq
	7MBBZPT0nloFz5neGtZztDeUYESvNX+hRVw5U4nzIqUsNCGUdkpY0S8Cd6LYisW1JIK0hQSWqDA
	tlIjVpK4n/wnUG0NvB14h+Q03N4QNZVNNSqxyp0XwiQqUuVZeeDHCQogYaNZ4pwRB8Kl8h60BBy
	hzbnPBspv4pIeCPXuypqqQqkFgq8pPHRhijNHO1wDVUiRuVPK3tqYvms9q0m0k37zwDyBexmZzE
	JGO0+Qxk9b9qqCKcV5c9D1dJNQOjgzuODXe2XIxDnE8iMAwxpYIkcDV2XfVCoZIFxMsYS7Og9d9
	6Gw5XObtwGNW19Q==
X-Received: by 2002:a05:6a20:a10e:b0:3d3:adbf:7781 with SMTP id adf61e73a8af0-4014c94a78bmr45960052637.22.1796306204649;
        Thu, 03 Dec 2026 05:56:44 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.244])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8c872e4aca2sm23807023b3a.32.2026.12.03.05.56.27
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Thu, 03 Dec 2026 05:56:44 -0800 (PST)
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
Subject: [PATCH v11 05/10] riscv: implement preemptible this_cpu void RMW operations
Date: Thu,  3 Dec 2026 21:53:23 +0800
Message-Id: <20261203135328.32990-6-cuiyunhui@bytedance.com>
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

Apply the recoverable per-CPU address handling to addition and bitwise
AND/OR operations. Use the common RMW helpers through the void wrapper
to make the updates atomic against interrupt handlers without masking
local interrupts or disabling preemption.

Link: https://lore.kernel.org/r/20260826010748.zphu3wh2hlm4t4o2@offworld
Signed-off-by: Yunhui Cui <cuiyunhui@bytedance.com>
---
 arch/riscv/include/asm/percpu.h | 38 +++++++++++++++++++++++++++++++++
 1 file changed, 38 insertions(+)

diff --git a/arch/riscv/include/asm/percpu.h b/arch/riscv/include/asm/percpu.h
index cd88618889494..e39210ddd5026 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -221,6 +221,23 @@ PERCPU_RW_OPS("ld", "sd", 64)
 PERCPU_RW_OPS("lw", "sw", 32)
 #endif
 
+__PERCPU_AMO_OP_CASE(add, 32, .w, +)
+__PERCPU_AMO_OP_CASE(and, 32, .w, &)
+__PERCPU_AMO_OP_CASE(or, 32, .w, |)
+
+#ifdef CONFIG_64BIT
+__PERCPU_AMO_OP_CASE(add, 64, .d, +)
+__PERCPU_AMO_OP_CASE(and, 64, .d, &)
+__PERCPU_AMO_OP_CASE(or, 64, .d, |)
+#endif
+
+__PERCPU_8_16_OP_CASE(add, 8, .b, +)
+__PERCPU_8_16_OP_CASE(add, 16, .h, +)
+__PERCPU_8_16_OP_CASE(and, 8, .b, &)
+__PERCPU_8_16_OP_CASE(and, 16, .h, &)
+__PERCPU_8_16_OP_CASE(or, 8, .b, |)
+__PERCPU_8_16_OP_CASE(or, 16, .h, |)
+
 #define this_cpu_read_1(pcp)	_pcp_wrap_return(__percpu_read_8, pcp)
 #define this_cpu_read_2(pcp)	_pcp_wrap_return(__percpu_read_16, pcp)
 #define this_cpu_read_4(pcp)	_pcp_wrap_return(__percpu_read_32, pcp)
@@ -241,6 +258,27 @@ PERCPU_RW_OPS("lw", "sw", 32)
 	_pcp_wrap(__percpu_write_64, pcp, (unsigned long)(val))
 #endif
 
+#define this_cpu_add_1(pcp, val)	_pcp_wrap(__percpu_add_amo_case_8, pcp, val)
+#define this_cpu_add_2(pcp, val)	_pcp_wrap(__percpu_add_amo_case_16, pcp, val)
+#define this_cpu_add_4(pcp, val)	_pcp_wrap(__percpu_add_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_add_8(pcp, val)	_pcp_wrap(__percpu_add_amo_case_64, pcp, val)
+#endif
+
+#define this_cpu_and_1(pcp, val)	_pcp_wrap(__percpu_and_amo_case_8, pcp, val)
+#define this_cpu_and_2(pcp, val)	_pcp_wrap(__percpu_and_amo_case_16, pcp, val)
+#define this_cpu_and_4(pcp, val)	_pcp_wrap(__percpu_and_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_and_8(pcp, val)	_pcp_wrap(__percpu_and_amo_case_64, pcp, val)
+#endif
+
+#define this_cpu_or_1(pcp, val)		_pcp_wrap(__percpu_or_amo_case_8, pcp, val)
+#define this_cpu_or_2(pcp, val)		_pcp_wrap(__percpu_or_amo_case_16, pcp, val)
+#define this_cpu_or_4(pcp, val)		_pcp_wrap(__percpu_or_amo_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_amo_case_64, pcp, val)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
