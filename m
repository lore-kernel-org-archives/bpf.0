Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796857098;
	b=djUM4T4xOV5urUAJWoVDtjP6MD9RZmE9+JLwaTEmQzvxmf0c73Oupc2z2GSCTVNuw9I3
	 7mwTrfHDZ+j7AMX7RfO7YnkDYSppF44DKb2kNuyJGteuAWj/upWyu/mZs+HfgXnBFJmq/
	 B4LRwkjRFsBKG8iW/IP0fzzR4FPpu2KRADZgvYMPpjGmiuFgJ6KVCB6l6QySyU4s9t+RB
	 6AENYPOakKPYqyanRJLlhJ3RRfq88d6Dkqyx6/Xw+ZQIu6redYHXh7aMO7l33NNabxTth
	 X8sIXurySuenb6ObL6aWnozCOqsRvjUL0cVOgTJgBwGbYvKaN/+T65+nIizuu7MYsQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796857098;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Axaaw3RFImTb7FkpySppz4K3yK8IDZFIXGVr9pRinFQ=;
	b=nQ2Kb8EeYfa8FL//uvHSmtFkMPRiGl96ezyUI+C/L/hwNaH8OvVkezvOS0sqLYDQ/XJM
	 hE2FzWZsqRv0lzi4ZPgXnqUSXgcJTf1YkWxerV5ynWHV2j21reAtSG36UWm5tnJN2n+6s
	 2/gQjcEiRqXl43wP7oc1gWbUZ/rQEUC/IgkwEzjOqXQaaPcWF7DIgHMuBQefDWP8cDzIV
	 p88SHlH/tLiMtHvmpNzXokZk7a/IkRdZtnyLatAyIblSH564hZWm4BhyKCyNnHd1SVtS6
	 GDFE+K7/T3LP0QIQ2gjKMYJXTJYGPnFOUXe9ydnjueTg7EtimMsLxYc2ArAQBjpzCrA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IM0XkBBs;
	arc=none smtp.remote-ip=209.85.214.172
Received: from mail-pl1-f172.google.com (mail-pl1-f172.google.com [209.85.214.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B74AA606A339
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 22:58:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B74AA606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=IM0XkBBs
Received: by mail-pl1-f172.google.com with SMTP id d9443c01a7336-2efddf749e5so1461025ad.1
        for <bpf@vger.kernel.org>; Wed, 09 Dec 2026 14:58:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796857097; x=1797461897; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Axaaw3RFImTb7FkpySppz4K3yK8IDZFIXGVr9pRinFQ=;
        b=IM0XkBBsjvBw1HGsy0y3S2akASgT2nOSp3j9WBkT8UCmSuft/ns67Pj8WNSH4cBb80
         RUG3Zrn1xlbhNbbCcMKLHV3ec9NRHo6L7U3gMLdQyJM/QVQfA8lGxvegtkn5U/NlOLoz
         Jj/G3RI6MTlCkzOic74u5/OBRJCVRdMu5rNeO8NARKeEC0873Ud0698AwXb8r0B0tjm0
         Qwys38iSb/4qtWD1krhLQdlSe5byd7TWCsREF4VW9sQLFrCX1O1csVxYoK60ky8Gt3a4
         a7D+4Jb0u0n0hcx3snpdsTMXp5/upxM4qe5qud7Jy2UsqDCESQrSfhR0fJYWCiEdu2os
         vcRw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796857097; x=1797461897;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Axaaw3RFImTb7FkpySppz4K3yK8IDZFIXGVr9pRinFQ=;
        b=0nf6jDqm0agMGGJ5e9tCi5zazJXoU2mrK1+tRXRE0T8s9T1jag0J65TopKkiQ/YMFS
         i2NlcJZ+cr1uJ/i2se2/PP+oUqdn7laH96tEPLA4BI4lwnV0AXQBNfOg+LWu/7bzLomM
         wE9QOwQUSvTfr2I2QWtfk2YvcBoA0V9qhxE02tLrqHUP8FlsGyjp9WY021FdTvxNKSqP
         Po6Z3V8DNmXXO+JOlSNlStiYzaASXzJKHpAiXvsjhBbE7ijbkAYnr8aLvyDxOeaNIYhc
         nkohz74xeQBRrZUA8P0q0OtxqVBsun1vYvJLlonrEfyXI0rv66B7aHnoEgmX+8vt+RUq
         HMiw==
X-Gm-Message-State: AB4q+uH6psQ1i+ijiRpVKBAS1/KZS3IhDKFSxeJkewT7M0q+LYg3u2PM
	VsLDMvocOYj829hQ1+9yQjl/mEJOMtN5uJSONnBB3WUmX54YPWzXCM/79tiUbA==
X-Gm-Gg: AZFdTZe9TL2jnx4V6i4CdjnfLJi4zKxazkytVLtz2YGhpuVp4dZm4zUYz6cLzr16R9Y
	vaNGoW27X9QkfikAhNI/Z+LfA+tzA/dLpAXxyQEoE9LZK/NIXtVhw1OCuUAAR0QNf8+BFTfWKWr
	O+ywcn6pU5atANJ8Ynj7MBl3Tsjk4UMYb5ZFU4ShU3qtlLCmUTeExu/HDICTxoThJzjcw+T8lBK
	0DqqrWajEtd2B+5hhhfWxMF6pvddH+J8uq3RTrNfe6ETA87YjpFORiPmEiUCUck6vzk0IcpdHPx
	PWkft41WyXMbmAcQxqSYKcgm49R/BHwFJUe77HJyrvG54HImyMWqMwsdSwzk1PkL+BmLdBRA3a5
	Ci2bwYwIZElEtb0tQURyQ/SYA/xnnAQ1HRfWtIXAGyTee7FrvVG9CWxU8MX60RwoWwcMuiSkqdg
	pk/Q3zNnWSBrcUlSB+PABKkZz5YkjTYp55m6HcWERASKBPQIGprvprrtbwHP+tWBA6WNXxHq1fQ
	C/vznB/OOJqN+2oqTMw3Xt6DQNbfMrXpwwU7eO3DVH/ae33sH5hr1G2w8Y0nflnmlRkkijWozKO
	Nvtuz4qmNGlh6IcbXB79MUJS0YeWsZ6DU9xK1uKQiENStNqlQDhpDazvPIJ4FlHHBWkRv/OAgS/
	RrEQwDQ5Lq+mDTI2Cnxajmadmtgt8wA2hk853vIOfnZHuIU04VPA7TQpoyOFsYbN0EQ/wQ9NyWQ
	==
X-Received: by 2002:a17:903:354b:b0:2e9:528c:b9ea with SMTP id d9443c01a7336-2f45733c81bmr6678555ad.11.1796857096772;
        Wed, 09 Dec 2026 14:58:16 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.248])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3c5eb3sm25608595ad.36.2026.12.09.14.58.16
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 14:58:16 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next v2 1/5] bpf: Factor out the state of a register loaded from ctx
Date: Wed,  9 Dec 2026 22:58:03 +0000
Message-ID: <20261209225807.3515667-2-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209225807.3515667-1-alexei.starovoitov@gmail.com>
References: <20261209225807.3515667-1-alexei.starovoitov@gmail.com>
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

From: Alexei Starovoitov <ast@kernel.org>

The next patch gives a program arguments in registers. Their types are
those of loads from ctx, so let both use one function.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
---
 kernel/bpf/verifier.c | 56 +++++++++++++++++++++----------------------
 1 file changed, 28 insertions(+), 28 deletions(-)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index e49382e654e0..7aaa40917ede 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -5411,6 +5411,27 @@ static int __check_ctx_access(struct bpf_verifier_env *env, int insn_idx, int of
 	return -EACCES;
 }
 
+/* @reg gets the value that @info describes. A pointer has no offset. */
+static void mark_ctx_reg(struct bpf_verifier_env *env, struct bpf_reg_state *reg,
+			 const struct bpf_insn_access_aux *info)
+{
+	if (info->reg_type == SCALAR_VALUE) {
+		bpf_mark_reg_unknown(reg);
+		return;
+	}
+	__mark_reg_known_zero(reg);
+	if (base_type(info->reg_type) == PTR_TO_BTF_ID) {
+		reg->btf = info->btf;
+		reg->btf_id = info->btf_id;
+		reg->id = ctx_arg_ref_id(env->cur_state, info->ref_arg);
+	} else if (base_type(info->reg_type) == PTR_TO_MEM) {
+		reg->mem_size = info->mem_size;
+	}
+	if (type_may_be_null(info->reg_type) && !reg->id)
+		reg->id = bpf_new_id(env);
+	reg->type = info->reg_type;
+}
+
 static int check_ctx_access(struct bpf_verifier_env *env, int insn_idx, struct bpf_reg_state *reg, argno_t argno,
 			    int off, int access_size, enum bpf_access_type t,
 			    struct bpf_insn_access_aux *info)
@@ -7899,35 +7920,14 @@ static int check_mem_access(struct bpf_verifier_env *env, int insn_idx, struct b
 
 		err = check_ctx_access(env, insn_idx, reg, argno, off, size, t, &info);
 		if (!err && t == BPF_READ && value_regno >= 0) {
-			/* ctx access returns either a scalar, or a
-			 * PTR_TO_PACKET[_META,_END]. In the latter
-			 * case, we know the offset is zero.
-			 */
-			if (info.reg_type == SCALAR_VALUE) {
-				if (info.is_retval && get_func_retval_range(env->prog, &range)) {
-					mark_reg_unknown(env, regs, value_regno);
-					err = __mark_reg_s32_range(env, regs, value_regno,
-								   range.minval, range.maxval);
-					if (err)
-						return err;
-				} else {
-					mark_reg_unknown(env, regs, value_regno);
-				}
-			} else {
-				mark_reg_known_zero(env, regs,
-						    value_regno);
-				if (base_type(info.reg_type) == PTR_TO_BTF_ID) {
-					regs[value_regno].btf = info.btf;
-					regs[value_regno].btf_id = info.btf_id;
-					regs[value_regno].id =
-						ctx_arg_ref_id(env->cur_state, info.ref_arg);
-				} else if (base_type(info.reg_type) == PTR_TO_MEM) {
-					regs[value_regno].mem_size = info.mem_size;
-				}
-				if (type_may_be_null(info.reg_type) && !regs[value_regno].id)
-					regs[value_regno].id = bpf_new_id(env);
+			mark_ctx_reg(env, &regs[value_regno], &info);
+			if (info.reg_type == SCALAR_VALUE && info.is_retval &&
+			    get_func_retval_range(env->prog, &range)) {
+				err = __mark_reg_s32_range(env, regs, value_regno,
+							   range.minval, range.maxval);
+				if (err)
+					return err;
 			}
-			regs[value_regno].type = info.reg_type;
 		}
 
 	} else if (reg->type == PTR_TO_STACK) {
