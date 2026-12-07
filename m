Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796611143;
	b=j+Xc2V1rb6atCm4rdGQJiyKwPMEd43XQ/cikz5sFJwOQr+vfIrQz3MfacBBOK4cXddyM
	 YaujXDPmiWfp13weG75DOknmjVtaSkamHpha2sGIBSHve3CFkwtqo7GmrZwtO1EfyIwhb
	 7S0xNfpyavtSHHGgX5Dvdv1vfIWtaRvHeAFOVNvTYb6bdzvCiWW1IZyOzuJ5MvYiPlwhB
	 cTwykLthKANM4qO+omU8w6fXyEUPUiXESWEMIbI0AL7LsmyAH48PrnQ9etCXt1qba2jGD
	 4GIz6KefFJ5NqATUBOLDwI+05ku4BpK/3dEyxMJzA3uGJpXyjnwFpLcqP2WuQ/8OiZw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796611143;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Subject:Date:Message-Id:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=BazdBpTasgq8P9qbIR9emgxfIRiJJAALM1u4VNlx3os=;
	b=yAMjOZOXZHIzNWgt6e5SRyFyzIGZY1vCvkwG1ZpARsdrykY8S72ZsGzSh/xnNPQZBWMg
	 8Hf6+zYUO+26sHeb3wYuVoH5ZzJ1yX1+z4PsNqf9EPCYyj5JaBfp+7WLh3odxgsxZadSm
	 RZpF7ABNyee5bmV9E+JmseWqKwR10RCVrAZ5EoYRjiWVGN98s4YJuG1is06ArkFsBKla6
	 fHt99KwD6/UKqxu+wrwvnc7M5zAnSjfzyra4T/06wJDjy5Y27QiYNGvC0ahUUeK5Ecrlw
	 +MtRfUC8H4P/71KHIruqXgkDHfzvEae4cClEWOirvv3HyTkLNtP7yHMTpo4LjViJppw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=bytedance.com;
	spf=pass smtp.mailfrom=bytedance.com;
	dkim=pass header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Eh7sES1v;
	arc=none smtp.remote-ip=74.125.82.179
Received: from mail-dy1-f179.google.com (mail-dy1-f179.google.com [74.125.82.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CA96E606A31F
	for <bpf@vger.kernel.org>; Mon,  7 Dec 2026 02:39:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CA96E606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=bytedance.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=bytedance.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=bytedance.com header.i=@bytedance.com header.a=rsa-sha256 header.s=google header.b=Eh7sES1v
Received: by mail-dy1-f179.google.com with SMTP id 5a478bee46e88-38699cf08dfso4329932eec.1
        for <bpf@vger.kernel.org>; Sun, 06 Dec 2026 18:39:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=bytedance.com; s=google; t=1796611142; x=1797215942; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=BazdBpTasgq8P9qbIR9emgxfIRiJJAALM1u4VNlx3os=;
        b=Eh7sES1veA1Q4/Mg7K8f6hRUD8Ve4R36PNRsSmAolqoWlvxBQ1flya4gWRvEPPwF0g
         OZgcdFvPPUuh+XqpuTU4U/KTpFrn9npRmkwYl8fwRLHQcImdVtIu+Fw61E8ql6k5tmto
         O1MAr3K0BGuHeCHHFRnqnszgccRsSKQKLrE5vQmuHlWyjiWgQDZhvlECLUI1pOEav31/
         Nl2Y8E3IRUK4KSZuYAOJlqZ+ifiUo9/O9fs7aQ6QVXKqSXPaJ3F8uSnDJfYfMavpoDKG
         NZDP/8cubCg8B5OXrp+keDHjKiPY1noPHSxgCYW3kDrNqXUAm4vdOaVXsrcuelqqs+6I
         S42Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796611142; x=1797215942;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:to:from:x-gm-gg:x-gm-message-state:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=BazdBpTasgq8P9qbIR9emgxfIRiJJAALM1u4VNlx3os=;
        b=fte7eaXukRLJWaV3F5aqbgLuYekwRVd8VPVgaoZduCO9MB6Z+otvo5FuoPN3eZTW1U
         9UBzJGCmE2ZH8VXUyRlzsuT/FhXHungyNV9q/5klJHQf/62COcvhR+NWYYTTVUpRhA5J
         Wr0vwNQ6C/iOH1icL3hgNyC1+z1mlTHJJUwBSupTdYmcPvQV4KJWSYi4sFe1ovWpSXq/
         +9aet+WFCMmGNBNFK5V/lJsJCne4F7eU312pXV+ghppSXvEqTBrrr3GVLT7LFIetOQQb
         rkL7Ci8UAN0rG1eH3WpfcWg4vipKP2i3vBYruea2WcOU36pfZqEEhOovjztf9D19Oo6F
         /+Ew==
X-Forwarded-Encrypted: i=1; AL+hErGBTXuZdxrmnLoQ5nMGBiIALK91LsW4Hr8b+LNqGrYVeXkzB9zAWsh7eSd7b1F8Vy9DPW4=@vger.kernel.org
X-Gm-Message-State: AB4q+uHzsbb4vA7m6V+E9jdZINQXdVnG5WtKiimnmB78kPrxM9BROftr
	pX7VxhgwZvDrvz+/20j2jXp7cvSrNMO0T+xqAUQaPSlySlaVYhqC4OQWL+nHX9+UZbY=
X-Gm-Gg: AZFdTZeDuqb/Gjiqbb+ezEpiSsn94RWqZLeIv6qeKuCIhILZiT0pPqhVk91eSNx6nnE
	ifqoQLLwIl1d8Qk+1DLNebvrbvzE8oYzOYP2xDMOgkAVF/+XEi5WBWrI1JBVwy2H0TKZneQzV4Z
	8xZdOymH9Z/PD4xvKK5TJAKjUzXyt8GvygTBf1qsiZGKvZnbtfL/sFceDJBfzaKFC5PqvQWwmOg
	O+iXh32THL5J3RThO6fBgNo0JEPoQ3LsKm0+djYgpJApjLqASHHEO3iDaxo4UV0YggiW4cnU32p
	b5Uwu9HVNT9Rzi3kQvxGu/mva8pkEGTYomxZ8ArqTx876aQIcJymdi70H3wfDqFyN6oXbWAInJi
	Y3m6oMrk4lHQg5lE5whiB4oZg7hbhuFia+XrA11SrPxojPZR5xUaZkmn3Z098hYlT7KxiAE0wC2
	QWcFnBPVr9mI1mwULAf0vxbj5Xh0Q4bqPSt3rbhR0KeEReInDM2g06Sd7CYDzbr9a5u4XW2exTB
	ksJWcc3uEx4NI7EjvbifPcEsq9n7zUrPyMknxfqNCgKzSoJPjsSMJGJ7s6r+QXlf2l15pcLx1sa
	teg7I1f2Lzgq/GVSEy7LhJJlODhrnCWwjYipwx7qk4a3xeSvp+0NDZmzwY0+xkx+V2Uf
X-Received: by 2002:a05:693c:63ce:b0:386:1920:ea0c with SMTP id 5a478bee46e88-387521b3e38mr7840395eec.37.1796611141853;
        Sun, 06 Dec 2026 18:39:01 -0800 (PST)
Received: from FR9WL0RHKY.bytedance.net ([139.177.225.245])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-3875224895asm36386314eec.27.2026.12.06.18.38.46
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 18:39:01 -0800 (PST)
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
Subject: [PATCH v13 05/10] riscv: implement preemptible this_cpu void RMW operations
Date: Mon,  7 Dec 2026 10:35:48 +0800
Message-Id: <20261207023553.4591-6-cuiyunhui@bytedance.com>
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
index b1ae9dd7f8b27..b31bcedbf55dd 100644
--- a/arch/riscv/include/asm/percpu.h
+++ b/arch/riscv/include/asm/percpu.h
@@ -228,6 +228,23 @@ PERCPU_RW_OPS("ld", "sd", 64)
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
@@ -248,6 +265,27 @@ PERCPU_RW_OPS("lw", "sw", 32)
 	_pcp_wrap(__percpu_write_64, pcp, val)
 #endif
 
+#define this_cpu_add_1(pcp, val)	_pcp_wrap(__percpu_add_case_8, pcp, val)
+#define this_cpu_add_2(pcp, val)	_pcp_wrap(__percpu_add_case_16, pcp, val)
+#define this_cpu_add_4(pcp, val)	_pcp_wrap(__percpu_add_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_add_8(pcp, val)	_pcp_wrap(__percpu_add_case_64, pcp, val)
+#endif
+
+#define this_cpu_and_1(pcp, val)	_pcp_wrap(__percpu_and_case_8, pcp, val)
+#define this_cpu_and_2(pcp, val)	_pcp_wrap(__percpu_and_case_16, pcp, val)
+#define this_cpu_and_4(pcp, val)	_pcp_wrap(__percpu_and_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_and_8(pcp, val)	_pcp_wrap(__percpu_and_case_64, pcp, val)
+#endif
+
+#define this_cpu_or_1(pcp, val)		_pcp_wrap(__percpu_or_case_8, pcp, val)
+#define this_cpu_or_2(pcp, val)		_pcp_wrap(__percpu_or_case_16, pcp, val)
+#define this_cpu_or_4(pcp, val)		_pcp_wrap(__percpu_or_case_32, pcp, val)
+#ifdef CONFIG_64BIT
+#define this_cpu_or_8(pcp, val)		_pcp_wrap(__percpu_or_case_64, pcp, val)
+#endif
+
 #undef __PERCPU_AMO
 #undef PERCPU_RW_OPS
 #undef __PERCPU_AMO_OP_CASE
-- 
2.39.5

