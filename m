Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796791341;
	b=tsnLM73MYxpVW/f/1mZbWqmobJFCWdIE8UDOT59W5ft2V1+30MPxjYWJfM/tPd0GkHah
	 2QKBvn3eq3KYmvh6dyc/kyo2bJRKoU3OjRugMlXkhGBs8EOOzfR9vUFqVtQE278+Oofap
	 j1NP3UOMrhQHT/wYbkLGVeuGrPbs+EQ86sa3K6KdK5XgbCCDRZQsPYts6yiwdABJElQ6H
	 8mR6HMdu+6OR3ZhmpulcU3oJR9flUIgwnpqtq56HDfyLLIyYm9GGRlcDOxpbNFQjyKimv
	 KBfhxH3FHlbGD8zYi9azS7iXR9nnf36rqccMAbQmLgE/7cM3ttEvUwdXb+N3cb9DNAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796791341;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=Axaaw3RFImTb7FkpySppz4K3yK8IDZFIXGVr9pRinFQ=;
	b=ZBo+RlPJygcawl9GF1J1ClqGOKj5ulizLO3dSoobSdC5Lfpk9585GK96LHgGjhAoYvw6
	 GRx1KqrXzlQmK9YuBuMZh+6QQSUV5KEtdBUzztB8vr70S8Au3QXbmdfQDY4n5A8rP4IIW
	 RcYsYGf8D6QlOGfuf3CKVIHHs+uPwaak6b8+xqyEKYbGYPXtlYYlBCE14DShkNaY+tt56
	 tdFMhUscepUakiARUGh5tGnBt45bbjD9zK3efUz09yyuXzmfSM4+FlUa1VFz36Qzh4aR/
	 z8UN6N224dr9tZt0xtTtQHDQm7QGwdrxZHzsloKoyBSR/rD7xszSfyd1S8r3xfMxVlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CdGtyfL2;
	arc=none smtp.remote-ip=209.85.214.180
Received: from mail-pl1-f180.google.com (mail-pl1-f180.google.com [209.85.214.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8BF3C606A31D
	for <bpf@vger.kernel.org>; Wed,  9 Dec 2026 04:42:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8BF3C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=CdGtyfL2
Received: by mail-pl1-f180.google.com with SMTP id d9443c01a7336-2f0458cc9easo5704785ad.3
        for <bpf@vger.kernel.org>; Tue, 08 Dec 2026 20:42:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796791341; x=1797396141; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Axaaw3RFImTb7FkpySppz4K3yK8IDZFIXGVr9pRinFQ=;
        b=CdGtyfL20QxbNY3+CFVZB8HHtNmCtrhk9s5brbiJP6S1+d0oP/h0fTu9OXSeDzvz+C
         BiCoRF+zCQjkuFCys4hki2q1My8yq9aJ7LXvkVlLVrMpxsII5tRPRrN6I4A3eK+SXWhl
         L0SWgKitDGAu5vGEqOlJ9k005MNLPc9EsJD4FYwldu3dV8bBEXgCvhcqThqB4CpRqiXf
         lXXgI0oo7jveQtEChSmqkLz6imU25QqfH+ZSVT+c/2YP89FfjoFKtUH7kWE0DHd+beAw
         wCYJDJNWk6RM+qQAPQdXmTZc5Av5lQTqhlXCi3ve1uDmmA3CVbPFrxervGRs7t36utX7
         4Vdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796791341; x=1797396141;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Axaaw3RFImTb7FkpySppz4K3yK8IDZFIXGVr9pRinFQ=;
        b=s37mJPC1CBc8m8lSfCzTFb/XtlgGf7tPjE/ybqzP4A34yi84eq9bz70qqY1ybSDZ/6
         0fNYaW0Fu2cU6Iw2S9xFP9LgFKztN5mBsuvugHXI5Dyt8o8e8mjgAqg/fNc7iDOU9Kwm
         IfbYcuE1pZAIbSs3an45RPvKe/4MCU9AfUNjT1TgTX3CSXaITLzwrs+kzlGdaqpx37+y
         7hREI+Rvy405cH1YPS94kFTI1voJHDAKJJrY4lDqff1HlHYUvTQ5h/zmEV2yq5s8JXaV
         UF30u7BGgRx16OmNpDg7JnF/uIDyee6jRq8IGrdgW1qdoHGt8Q4gV7GfoX1DptcjOAMr
         9DGg==
X-Gm-Message-State: AB4q+uHnatj4Jgz4+tfbFM91LHn3QrUoaeUWkbMsXCJwchEQaAl8Av4g
	3mYMp/ieI58zD7uFWMQLh2ykC68hzBlw2XUX+SI8HGe1cSPZAtMHVfBPT3M/FQ==
X-Gm-Gg: AZFdTZcTPhI9w0xHTYgv+eKtut/py4OfaQejQm83KUgAiZ6i+jIfEuUwVEJ1b7A08SF
	ck/0s8gghgnQ5FNRxoEfMzqhwdss1EBm10Bi3qs08LYfV+roeMiZRJEIPSWGQAlFcg7CO8ckTX9
	uX8vWDwpeGHl1SUSBuj4ZUtFYiTmjYPYLVLQZx1dNqZSbPuq2lPJ/MX+giZmQ/AkhQuPYfLjrpG
	9RYuCG7Rz2kCLPbmWpwVnSQcrmaFIrdg7uCDLwmJxpY5w7gJI54rb1aSvXkJv5ABTC7OwMLNwQU
	2e8Jy6kert5qPYBor+xY1+7NTdhW8tHy7O1LaLoIdP5jC89mzhnV2YPOdxgms8+uM5qq6TmUcPq
	KK8mQ6QSC9n8lqy5TogaYal7EAgaxdARdoKoorlDxJ+i0EmI+8JIUpoEhgctSqxWKhePPmI4sVX
	LGzjawBL6ZLjmfJbNtnqYfxOQJy9Ct0BUhnsqru5c55XNNiCngLwyRoYSrct0khXsIy11YF+iSp
	8nZ0PnH5zkVUoWm0ZbLVld8811SWz/CxUuimpuPd1wEHyCejG5e5CoK33ahzIOizXLIDh/rutYK
	1JR9oGLb5M5tL0/5ula6aUDHjh4xFotB3ZUizddFeqJxOQSKfXxs+iVh5rzgDlNlW9kBCdYQpek
	ufWwt6cHlPwQ8gXxRmWXZUZoDQ8YUMNcliZJf+nEbcjT6q4zaPDSG6WEFusemlNDdx52H33BmtQ
	==
X-Received: by 2002:a17:903:984:b0:2ed:2b43:483c with SMTP id d9443c01a7336-2f42c54a7e3mr15759725ad.38.1796791340706;
        Tue, 08 Dec 2026 20:42:20 -0800 (PST)
Received: from coder-ast-ast-dev-ml-0.tail2dda0.ts.net ([153.61.198.241])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f42c3b571esm6949165ad.15.2026.12.08.20.42.20
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 20:42:20 -0800 (PST)
From: Alexei Starovoitov <alexei.starovoitov@gmail.com>
To: bpf@vger.kernel.org
Cc: daniel@iogearbox.net,
	andrii@kernel.org,
	eddyz87@gmail.com,
	memxor@gmail.com
Subject: [PATCH bpf-next 1/5] bpf: Factor out the state of a register loaded from ctx
Date: Wed,  9 Dec 2026 04:42:08 +0000
Message-ID: <20261209044212.1251242-2-alexei.starovoitov@gmail.com>
X-Mailer: git-send-email 2.55.0
In-Reply-To: <20261209044212.1251242-1-alexei.starovoitov@gmail.com>
References: <20261209044212.1251242-1-alexei.starovoitov@gmail.com>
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
