Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.175
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980886;
	b=2b3CphTAkcYWMGqVJOS0VB/PgST5NKYscNpgRlsmIqKbFbjfMDlB8WbzAZJ3EAJfkMRi
	 tK75uojLbq6iP+669by1YkX2W9rLPXB2gqZbS0O2gtb81fMJJTw6zlVwcd6NMdEXE8nCc
	 qUcc4Jjj8iotNVNCe76QFjpmX8Fg8q0iEuKuhfCvm9TjTb1snfckh3rrVav8f7DIVsfzS
	 BdKBlp7x9GZigfOEvdyPMSAvGC1Hrk6DwDBOe4vcHL/YmIdbDLjqwz2yMHeQyyLCXaFXQ
	 gFGr7+77wVE8zN+Ozw3X4Nz0AW/5xYStrcnQOiGkE802TEhZsm09wfRBa82OhZnWdjA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Ia8HcYbL9oY008t3i1XlrHqoNa3nOaEddL9aboCCPgM=;
	b=AUjLxk39FxAO2R+eqHBPKHJi4oILglZ5AzDBCWvyjQu5NW5gSaVDeGfV54C0sFJnYPsP
	 kQrArOevoFjejs8VGJJQN9PAq/ofhPaxj6btNfs+ytWmS5reewk5SE+iH2X58CYKB45LS
	 H1mJtdjfKnMoUSMH0Ea6VSNAsLg+9cb4I/q1ns3PyIGuuzzKptvPgXrYTDVfJOvSDcX1+
	 YlaNZ8iy177eDOdLPiivQA4sL5tAIcOKnTfx/P4lhcEFi4Z9uiqzWd5ajr9YjQtetOL2W
	 7kSd1DnNVlP9uF8BZT7wsh/oEVhpahxUQqZYTZfwW0uGws/uFRjYMa46zwybYmwc+sQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4CIL7J0;
	arc=none smtp.remote-ip=209.85.214.175
Received: from mail-pl1-f175.google.com (mail-pl1-f175.google.com [209.85.214.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3213B606A333
	for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 23:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3213B606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=O4CIL7J0
Received: by mail-pl1-f175.google.com with SMTP id d9443c01a7336-2f59c999af7so10154975ad.2
        for <bpf@vger.kernel.org>; Tue, 22 Dec 2026 15:08:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980886; x=1798585686; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ia8HcYbL9oY008t3i1XlrHqoNa3nOaEddL9aboCCPgM=;
        b=O4CIL7J0gNBizxtkegaW4WCEEZ3pabKQfpr+AEhbKl980GToZV3c7R/dme31BrHYR6
         YfoGUSvQ1FNl3LsL9ol4bX124AzbQlIl0qLVeiigOamdpaOj01jy74EUv+gKAaSPFhG7
         V7K3z2Mqei//UvbGvVN3F7KzfVvuLUMLYk2tXvZpCMNrwiWJ56ZCGwsrmdPWqM/fgE5D
         9SZCIe+rYxTbGva7NQLBxo8tDTNkg5fMlY7mTtPa4akxPtSS39xA/yY0TS3nmvrw2EWb
         yQ8/u6QUMAUMpY0hZc/9ViIk2xj+o6ZkZa618phiyUezsDcVCCd73FIOy03NA+y9R0SB
         Bqew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980886; x=1798585686;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ia8HcYbL9oY008t3i1XlrHqoNa3nOaEddL9aboCCPgM=;
        b=L7hx/IkwLhy6gj2n79uX93vmCEpRV5uTXCE/AG1EtAI3wgLCnfidHTVNVNApeU1cpf
         Ry2CULtWYsIFLqIVL18AjmQaCB2ocCo112EoXNo0Do6OR6Ghquf3qTEtGFspM3Dey4Rm
         frqsJjddHZQx2rhkt+VAiUOuBvF4G0myjaEAm7WMmugCwVTtlPdS35ViD65aWU1SVrux
         f0kLHmPFbKhxXLbdRqyrMSWfJwXslHithIhy0uMrLejdxoAap1y7lKp5kccFmFXJgqLB
         USfJvbv+5yLtNmxadZtC0xHe9OAjATu37Dg5aAG15PWc5PH2e8Oh3afhDPg/glKE6Txk
         RLnA==
X-Gm-Message-State: AB4q+uFhO5L8N8uygxNHm5q+4+xboiaL7xoyBUxytkRN0v56a1UTfY9V
	1T4uEz8Aj8wYtSXnLDmVmh+3FNgHA8+oImxR7+NVhdjf169qPSgSD425zMrnhDhn
X-Gm-Gg: AZFdTZe7yiQaykVfSi4YJzKNBJZ2s9DCNJbpmTTjqtGuN+EmnLPTNvpc3Keswgw29ld
	WykZ+858fnBI5ifsNjaHVb/4zjHnxXwRrh4m6wglMRkTpI/sNRAhT2QF9P+GOlmvRpMCMWbroXp
	7EKTdheuSOanz3L+4+Rh/DuyCRzJWnlN+7O85us2v9ogUVNj/71AjajA/IFmY6etnoNyqcX/hVu
	iLd2RlRMz7m1GTQ6+1Rdc/ydt8sWmUg+xnOJwtZP2f/7BzlQTxQfyWDZ8wqNCzgEAKePbYulUiS
	YL9hWVZ+KVMSuRsKSzaevvX7OXYrbHktHKASJZU49aKIxh6GMpdXVE4MjxFso7Nraf7QwrDh3tJ
	OI2u+/HSha1I3VaI3PumLlSHckgGTSpzccqXY5jn3v19j2kczEVZyRfi0mLRyDancX3capCDPh1
	t5mwcHIvLRv8C2WybfsBS0MGETMyX+hNyCKnTvlj5+NqQIBLc/2TCVifX5zHriPbkp3Z5IGIJyD
	OLpi1skYYt1CfoV8d681op6WmHNBPEmIaT16tonieAFNmYz1QhQ7HI/xVhWNbLny2r9Rq/FhhVn
	6Lc+pg+mpAv4N4ulAmBk7bPTLrRCX4pM/Ly4wSY4opVlGZsGmNv4MoMHlRIXt1aHstca54+hQZd
	BnbX4jsFEBKwzCjvsAXjdj+WkbiM9He0NEjFRH/ybPX+WYNsVHrNTg99J3w==
X-Received: by 2002:a17:902:f651:b0:2f5:3bfb:320 with SMTP id d9443c01a7336-2f772339366mr29375205ad.41.1797980885590;
        Tue, 22 Dec 2026 15:08:05 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51c09dsm77729995ad.59.2026.12.22.15.08.04
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 15:08:04 -0800 (PST)
From: Swarn Priya <priya13swarn@gmail.com>
To: bpf@vger.kernel.org
Cc: ast@kernel.org,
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
	john.fastabend@gmail.com,
	sdf@fomichev.me,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next 2/2] selftests/bpf: Test stack writes at a variable offset over spilled scalars
Date: Tue, 22 Dec 2026 15:07:43 -0800
Message-ID: <20261222230743.19188-3-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261222230743.19188-1-priya13swarn@gmail.com>
References: <20261222230743.19188-1-priya13swarn@gmail.com>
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

An 8-byte store of a number below 8 at a variable offset into four slots
that hold spilled zeros: right after the stores of 0, after two paths
meet (where the slots that are not read again are cleaned), into four
slots of 4-byte zero stores (a spill of 0 and four zero bytes each), and
at an offset with holes that skips a slot the store could not keep (a
one-byte spill); each is followed by a table read with the value of one
slot. Unprivileged, they stay rejected, for the variable stack access.

Near variants that must stay rejected: a number that may be 15; a slot
that held 8 before the store, so that its value is 0 to 8 after it; an
unknown number, where the slot must be STACK_MISC as before; a read of a
slot of data bytes that the store may reach.

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 .../selftests/bpf/progs/verifier_var_off.c    | 284 ++++++++++++++++++
 1 file changed, 284 insertions(+)

diff --git a/tools/testing/selftests/bpf/progs/verifier_var_off.c b/tools/testing/selftests/bpf/progs/verifier_var_off.c
index bc45adafca3..caf178edbc3 100644
--- a/tools/testing/selftests/bpf/progs/verifier_var_off.c
+++ b/tools/testing/selftests/bpf/progs/verifier_var_off.c
@@ -805,4 +805,288 @@ __naked void stack_ptr_var_off_in_loop(void)
 "	::: __clobber_all);
 }
 
+__u8 var_write_table[8] SEC(".data.var_write_table");
+
+SEC("socket")
+__description("variable-offset stack write of a bounded number keeps spills bounded")
+__success __failure_unpriv
+__msg_unpriv("R2 variable stack access prohibited for !root")
+__naked void stack_var_write_spills(void)
+{
+	asm volatile ("					\
+	r1 = 0;						\
+	*(u64 *)(r10 - 8) = r1;				\
+	*(u64 *)(r10 - 16) = r1;			\
+	*(u64 *)(r10 - 24) = r1;			\
+	*(u64 *)(r10 - 32) = r1;			\
+	call %[bpf_get_prandom_u32];			\
+	r6 = r0;					\
+	r6 &= 7;					\
+	call %[bpf_get_prandom_u32];			\
+	r0 &= 3;					\
+	r0 <<= 3;					\
+	r2 = r10;					\
+	r2 += -32;					\
+	r2 += r0;					\
+	*(u64 *)(r2 + 0) = r6;				\
+	r6 = *(u64 *)(r10 - 32);			\
+	r1 = %[var_write_table] ll;			\
+	r1 += r6;					\
+	r0 = *(u8 *)(r1 + 0);				\
+	exit;						\
+"	:
+	: __imm(bpf_get_prandom_u32),
+	  __imm_addr(var_write_table)
+	: __clobber_all);
+}
+
+SEC("socket")
+__description("variable-offset stack write of a bounded number into 4-byte zero stores")
+__success __failure_unpriv
+__msg_unpriv("R2 variable stack access prohibited for !root")
+__naked void stack_var_write_zeros(void)
+{
+	asm volatile ("					\
+	*(u32 *)(r10 - 8) = 0;				\
+	*(u32 *)(r10 - 4) = 0;				\
+	*(u32 *)(r10 - 16) = 0;				\
+	*(u32 *)(r10 - 12) = 0;				\
+	*(u32 *)(r10 - 24) = 0;				\
+	*(u32 *)(r10 - 20) = 0;				\
+	*(u32 *)(r10 - 32) = 0;				\
+	*(u32 *)(r10 - 28) = 0;				\
+	call %[bpf_get_prandom_u32];			\
+	r6 = r0;					\
+	r6 &= 7;					\
+	call %[bpf_get_prandom_u32];			\
+	r0 &= 3;					\
+	r0 <<= 3;					\
+	r2 = r10;					\
+	r2 += -32;					\
+	r2 += r0;					\
+	*(u64 *)(r2 + 0) = r6;				\
+	r6 = *(u64 *)(r10 - 32);			\
+	r1 = %[var_write_table] ll;			\
+	r1 += r6;					\
+	r0 = *(u8 *)(r1 + 0);				\
+	exit;						\
+"	:
+	: __imm(bpf_get_prandom_u32),
+	  __imm_addr(var_write_table)
+	: __clobber_all);
+}
+
+SEC("socket")
+__description("variable-offset stack write after two paths meet keeps spills bounded")
+__success __failure_unpriv
+__msg_unpriv("R2 variable stack access prohibited for !root")
+__naked void stack_var_write_after_branch(void)
+{
+	asm volatile ("					\
+	r1 = 0;						\
+	*(u64 *)(r10 - 8) = r1;				\
+	*(u64 *)(r10 - 16) = r1;			\
+	*(u64 *)(r10 - 24) = r1;			\
+	*(u64 *)(r10 - 32) = r1;			\
+	call %[bpf_get_prandom_u32];			\
+	r6 = r0;					\
+	r6 &= 7;					\
+	/* a block starts at l0: unread slots may be cleaned there */	\
+	if r0 == 0 goto l0_%=;				\
+	r6 += 0;					\
+l0_%=:	call %[bpf_get_prandom_u32];			\
+	r0 &= 3;					\
+	r0 <<= 3;					\
+	r2 = r10;					\
+	r2 += -32;					\
+	r2 += r0;					\
+	*(u64 *)(r2 + 0) = r6;				\
+	r6 = *(u64 *)(r10 - 32);			\
+	r1 = %[var_write_table] ll;			\
+	r1 += r6;					\
+	r0 = *(u8 *)(r1 + 0);				\
+	exit;						\
+"	:
+	: __imm(bpf_get_prandom_u32),
+	  __imm_addr(var_write_table)
+	: __clobber_all);
+}
+
+SEC("socket")
+__description("variable-offset stack write keeps the value it may not overwrite")
+__failure __msg("invalid access to map value, value_size=8 off=8 size=1")
+__naked void stack_var_write_keeps_old(void)
+{
+	asm volatile ("					\
+	r1 = 0;						\
+	*(u64 *)(r10 - 8) = r1;				\
+	*(u64 *)(r10 - 16) = r1;			\
+	*(u64 *)(r10 - 24) = r1;			\
+	/* fp-32 holds 8, one past the table */		\
+	r1 = 8;						\
+	*(u64 *)(r10 - 32) = r1;			\
+	call %[bpf_get_prandom_u32];			\
+	r6 = r0;					\
+	r6 &= 7;					\
+	call %[bpf_get_prandom_u32];			\
+	r0 &= 3;					\
+	r0 <<= 3;					\
+	r2 = r10;					\
+	r2 += -32;					\
+	r2 += r0;					\
+	*(u64 *)(r2 + 0) = r6;				\
+	/* 0..7 if the store went to fp-32, else still 8 */	\
+	r6 = *(u64 *)(r10 - 32);			\
+	r1 = %[var_write_table] ll;			\
+	r1 += r6;					\
+	r0 = *(u8 *)(r1 + 0);				\
+	exit;						\
+"	:
+	: __imm(bpf_get_prandom_u32),
+	  __imm_addr(var_write_table)
+	: __clobber_all);
+}
+
+SEC("socket")
+__description("variable-offset stack write of a number that may be 15")
+__failure __msg("invalid access to map value, value_size=8 off=15 size=1")
+__naked void stack_var_write_large(void)
+{
+	asm volatile ("					\
+	r1 = 0;						\
+	*(u64 *)(r10 - 8) = r1;				\
+	*(u64 *)(r10 - 16) = r1;			\
+	*(u64 *)(r10 - 24) = r1;			\
+	*(u64 *)(r10 - 32) = r1;			\
+	call %[bpf_get_prandom_u32];			\
+	r6 = r0;					\
+	r6 &= 15;					\
+	call %[bpf_get_prandom_u32];			\
+	r0 &= 3;					\
+	r0 <<= 3;					\
+	r2 = r10;					\
+	r2 += -32;					\
+	r2 += r0;					\
+	*(u64 *)(r2 + 0) = r6;				\
+	r6 = *(u64 *)(r10 - 32);			\
+	r1 = %[var_write_table] ll;			\
+	r1 += r6;					\
+	r0 = *(u8 *)(r1 + 0);				\
+	exit;						\
+"	:
+	: __imm(bpf_get_prandom_u32),
+	  __imm_addr(var_write_table)
+	: __clobber_all);
+}
+
+SEC("socket")
+__description("variable-offset stack write of an unknown number")
+__failure __log_level(2)
+__msg("*(u64 *)(r2 +0) = r6 {{.*}} fp-32=mmmmmmmm")
+__msg("math between map_value pointer and register with unbounded min value")
+__naked void stack_var_write_unknown(void)
+{
+	asm volatile ("					\
+	r1 = 0;						\
+	*(u64 *)(r10 - 8) = r1;				\
+	*(u64 *)(r10 - 16) = r1;			\
+	*(u64 *)(r10 - 24) = r1;			\
+	*(u64 *)(r10 - 32) = r1;			\
+	call %[bpf_get_prandom_u32];			\
+	r6 = r0;					\
+	r6 <<= 32;					\
+	call %[bpf_get_prandom_u32];			\
+	r6 |= r0;					\
+	call %[bpf_get_prandom_u32];			\
+	r0 &= 3;					\
+	r0 <<= 3;					\
+	r2 = r10;					\
+	r2 += -32;					\
+	r2 += r0;					\
+	*(u64 *)(r2 + 0) = r6;				\
+	r6 = *(u64 *)(r10 - 32);			\
+	r1 = %[var_write_table] ll;			\
+	r1 += r6;					\
+	r0 = *(u8 *)(r1 + 0);				\
+	exit;						\
+"	:
+	: __imm(bpf_get_prandom_u32),
+	  __imm_addr(var_write_table)
+	: __clobber_all);
+}
+
+SEC("socket")
+__description("variable-offset stack write that skips a slot it could not keep")
+__success __failure_unpriv
+__msg_unpriv("R2 variable stack access prohibited for !root")
+__naked void stack_var_write_holes(void)
+{
+	asm volatile ("					\
+	r1 = 0;						\
+	*(u64 *)(r10 - 16) = r1;			\
+	*(u64 *)(r10 - 32) = r1;			\
+	*(u64 *)(r10 - 24) = r1;			\
+	*(u8 *)(r10 - 24) = 1;				\
+	call %[bpf_get_prandom_u32];			\
+	r6 = r0;					\
+	r6 &= 7;					\
+	call %[bpf_get_prandom_u32];			\
+	/* fp-32 or fp-16, never fp-24 */		\
+	r0 &= 16;					\
+	r2 = r10;					\
+	r2 += -32;					\
+	r2 += r0;					\
+	*(u64 *)(r2 + 0) = r6;				\
+	r6 = *(u64 *)(r10 - 16);			\
+	r1 = %[var_write_table] ll;			\
+	r1 += r6;					\
+	r0 = *(u8 *)(r1 + 0);				\
+	exit;						\
+"	:
+	: __imm(bpf_get_prandom_u32),
+	  __imm_addr(var_write_table)
+	: __clobber_all);
+}
+
+SEC("socket")
+__description("variable-offset stack write leaves a slot of data bytes unknown")
+__failure __log_level(2)
+__msg("fp-16=mmmmmmmm fp-24=scalar(smin=smin32=0,smax=umax=smax32=umax32=7,")
+__msg("math between map_value pointer and register with unbounded min value")
+__naked void stack_var_write_over_data(void)
+{
+	asm volatile ("					\
+	r1 = 0;						\
+	*(u64 *)(r10 - 8) = r1;				\
+	*(u64 *)(r10 - 24) = r1;			\
+	*(u64 *)(r10 - 32) = r1;			\
+	*(u8 *)(r10 - 9) = 1;				\
+	*(u8 *)(r10 - 10) = 1;				\
+	*(u8 *)(r10 - 11) = 1;				\
+	*(u8 *)(r10 - 12) = 1;				\
+	*(u8 *)(r10 - 13) = 1;				\
+	*(u8 *)(r10 - 14) = 1;				\
+	*(u8 *)(r10 - 15) = 1;				\
+	call %[bpf_get_prandom_u32];			\
+	r6 = r0;					\
+	r6 &= 7;					\
+	call %[bpf_get_prandom_u32];			\
+	r0 &= 3;					\
+	r0 <<= 3;					\
+	r2 = r10;					\
+	r2 += -32;					\
+	r2 += r0;					\
+	*(u64 *)(r2 + 0) = r6;				\
+	/* the slot of data bytes stays unknown */	\
+	r6 = *(u64 *)(r10 - 16);			\
+	r1 = %[var_write_table] ll;			\
+	r1 += r6;					\
+	r0 = *(u8 *)(r1 + 0);				\
+	exit;						\
+"	:
+	: __imm(bpf_get_prandom_u32),
+	  __imm_addr(var_write_table)
+	: __clobber_all);
+}
+
 char _license[] SEC("license") = "GPL";
-- 
2.53.0

