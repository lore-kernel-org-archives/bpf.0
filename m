Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797895023;
	b=JeltqJTHFJ9414Gff7d5nyS6I9Fx4n7vGY4l6XQMTiNjethy46q6y1fPrE/rjpQi6G81
	 maKZjuPWpfzxpj9fzYqzkAF9KEMZazOfpS5/sdZNeHHQnBoiYuhZ3/Dvys/z6iAWEqsNt
	 KngqdtdXeS1AgIyYQOvk675WV2R7Kixw6ZsMttgrH+Yq02x/GK93I02cU8m2nzrcRM1Ad
	 vk/uElu7WQ8kFL1X7qHKPWZPzS6Eyh9irzgK8yspEqw2o0bC4Js53Y9Q+otRze7NYDBKP
	 qYZvvyvO83SaHcTiAif1bujpOQleDXtIV6fxqEbJ9yHmd0sxhQVK/yjW8uZKuPCii8A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797895023;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=VmgtraagAXgOYFQMl3SrIg/zxx/+sAboB6IVXCyokYQ=;
	b=IpNSc66FlXdHPUlwQGN8bjcskw57TrXJrgCzlpFFeyhIqdlT3YfQu/4SiRp1hWwqycUo
	 hgrRl8O60RVE5gLZ/shWgVvPINODPxbAQ+HVbBJBqaMSVF2HwqM7tt6xmcfTf4tRYBSw1
	 LNylzdIPnihLGA/C2PAwq58BWqaVXdKexZYJCXsCSvBWDkTAXq3oM+65cxRm33hemLLmm
	 mluNPb6Ky8AWJDx0FODsYSyqZUrvEW4mB7l2ak7YcU11n/3WBpExU4aF/+2OyXs0C3EiC
	 FYO6G+ttMiw92kJIDQ1wPwsnwue3RHnhlBrqOueleOLuZULIkfLCdK0yzPEeNyh0q1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBmY4pJl;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5F6C8606A680
	for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 23:17:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5F6C8606A680
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nBmY4pJl
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1b9b956ecso84924a12.2
        for <bpf@vger.kernel.org>; Mon, 21 Dec 2026 15:17:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797895023; x=1798499823; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=VmgtraagAXgOYFQMl3SrIg/zxx/+sAboB6IVXCyokYQ=;
        b=nBmY4pJllvsXTlXp+QqpYN+Mmbono3lU0fkjABtD//1cyRgF7i1ntVlHMjvXxM04fc
         L2jE98F45/nYGgckbEGepOsdS/I/nsi5VkrQuTVbwml4KmvEYuETwDtPkVCO2sWgRO2N
         yTD8TR2qKTt9BryJCF3VkHduWDEfU8WQhPvbdvbPNvZYpjy69ytRec8u8tUyHOYGraN7
         qdomseg3gpIoBK1njDzgIp3bfGj1vsD8wlFppmM6KD37NE96s8pH2esc1zXtYyG4AGgO
         VPaWAYJfxTvKVO8OTNqxDuAGJMZugYjNxGUuCfh8cAv/wdVYnPQY50rvzJ/5kQttjo7g
         sNWw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797895023; x=1798499823;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=VmgtraagAXgOYFQMl3SrIg/zxx/+sAboB6IVXCyokYQ=;
        b=aJDXCElbdsangtCufT/h+qSTC4PI/oo+5c7QSb8CP9H0VkHyfxYzSQuWc/Rj3KaPsA
         2WCpOzGyuQHon/bySBSHGIv3bTGyFWifKv2xRI1jv53GzfBrv/iN6NVuZ4ufgjRyA0k0
         1n9xVo8klm8lL7+vpcjnkQ48v4pvMGhlMTunRXlDhTqjSWg/Ocu7GTB6dITaPas7wgtb
         +Z5x0lJllVvf5IVs2XLOv5y6rBdtf4C9FmUqpm/c1E7X4d3Rz4wuKWHWcGrXDkKas+ye
         gBXs/GGKzoQPKZIERpvjrrY9Irc17BTauKIZdiMOFO2mzZRYIZYERX0nfiBZ4FASIxtC
         wN7w==
X-Gm-Message-State: AB4q+uGv18dtBhSeHYMDrnfqTF2WEDL2aw7QjBfNspFvaBYp7nWTDyIo
	0SbeMWqUbF8S2h55v5CJ/s1dnjhjwL21Zqqg31cKce8Z8JNREPf3LiSKWB6k3oP1
X-Gm-Gg: AZFdTZdh5/i+hWoShffXJyPkPt/YdaryiFLXyM07pA6quiowqluQYDnOnk1IPDaO7k2
	xyMtyyXcxXAlIBMw/wy1LxThpIANxRkenl/1l4T3KIDLs8TnDHBlj+kn92SpYj6TSJdnhA6qMmE
	bO/WXFEUX8F42zj4d3fV2tYb3J4WayKX2J3VFpqdpBK2BOlRUQe1uOyuDM3cy2WODuGGkwXoj/d
	YkN71A8ddkjlXhUztpakR92qhLlcNNL1FSFJp9s/S/31ttAmU8p4fc/2mad1kDiuAWGi+80WhnG
	9TaQ9Xt+BCQHJjaCO81ZrZuP/gXcmj8twfGcetPvx4QiMb6Sb1hTRPpq5wzZgRwkWn7F6B5Jq11
	Ly/Qa/LS97RE2zvpnv3pLRvk07YYXNL+Xm5d+PKUrPe8lRY+aQ8aQCdcbk2PaXzvYKXaPxVTxsa
	ai0IHhvZqTg/ZdbaTPJ68pji3n6Fc16TdoyOYtkKAXKqQJESgQJ9EylALXtcm2pMNljuGpoaSKw
	tCdSJ2E3IWocxbZjzYbtu7FzDUlev0KOu9tKmfWgr38Xc0t0OkXKMkdsiLATb948KnR724/DVLn
	BeJb9TCUzehNVwQk505FKVQSIUbAnBv1I7fdgx1i3ZhTeS8N1e3zSsD4//tPnPrg6j79y7skXFn
	awWrjnVDUvw9Fl7WlR130gyoSJKtf7EyeHe5oCVXWRPbb23t3tMtYeC8jhA==
X-Received: by 2002:a05:6300:218f:b0:42d:171f:6b15 with SMTP id adf61e73a8af0-430dd41b7b3mr207586637.38.1797895022862;
        Mon, 21 Dec 2026 15:17:02 -0800 (PST)
Received: from swarn-linux.netbird.selfhosted (w185031.wireless.fsr.net. [64.126.185.31])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce41d34fc77sm6872530a12.24.2026.12.21.15.17.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 15:17:02 -0800 (PST)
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
	netdev@vger.kernel.org,
	davem@davemloft.net,
	edumazet@kernel.org,
	kuba@kernel.org,
	pabeni@redhat.com,
	horms@kernel.org,
	shuah@kernel.org,
	linux-kselftest@vger.kernel.org,
	Swarn Priya <priya13swarn@gmail.com>
Subject: [PATCH bpf-next 5/6] bpf: Give the union of spilled scalars to a stack read at a variable offset
Date: Mon, 21 Dec 2026 15:16:42 -0800
Message-ID: <20261221231643.4148390-6-priya13swarn@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <20261221231643.4148390-1-priya13swarn@gmail.com>
References: <20261221231643.4148390-1-priya13swarn@gmail.com>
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

A read from the stack at a variable offset gets an unknown value, unless
every byte it may read is zero. When every value stored there is a
bounded scalar, the read is rejected later:

  volatile u64 v[4];
  v[0] = x & 63; ... v[3] = (x >> 18) & 63;  *(u64 *)(r10 - 32) = r1 ...
  return table[v[y & 3]];                     r2 += r10
                                              r1 = *(u64 *)(r2 - 32)

When the read is 8 bytes and every offset it may have is the start of a
slot that holds an 8-byte spilled scalar, give the register the union of
those scalars, with scalar_union().

Signed-off-by: Swarn Priya <priya13swarn@gmail.com>
---
 kernel/bpf/verifier.c | 49 +++++++++++++++++++++++++++++++++++++++++++
 1 file changed, 49 insertions(+)

diff --git a/kernel/bpf/verifier.c b/kernel/bpf/verifier.c
index bdc4fc45ce3..8281db139f3 100644
--- a/kernel/bpf/verifier.c
+++ b/kernel/bpf/verifier.c
@@ -4276,6 +4276,51 @@ static void mark_reg_stack_read(struct bpf_verifier_env *env,
 	}
 }
 
+/* An 8-byte read at a variable offset where every offset the pointer may
+ * have is the start of a slot that holds an 8-byte spilled scalar reads
+ * one of those scalars: give the register their union.
+ * Example: every v[k] of a u64 v[8] on the stack holds a number below 64,
+ * so v[y & 7] does too.
+ */
+static bool mark_stack_read_union(struct bpf_verifier_env *env,
+				  struct bpf_func_state *ptr_state,
+				  const struct bpf_reg_state *reg, int off,
+				  int dst_regno)
+{
+	struct bpf_verifier_state *vstate = env->cur_state;
+	struct bpf_reg_state *dst = &vstate->frame[vstate->curframe]->regs[dst_regno];
+	struct scalar acc;
+	bool found = false;
+	s64 o;
+
+	for (o = reg_smin(reg); o <= reg_smax(reg); o++) {
+		struct bpf_stack_state *ss;
+		int slot;
+
+		if (!tnum_in(reg->var_off, tnum_const(o)))
+			continue;
+		if ((o + off) % BPF_REG_SIZE)
+			return false;
+		slot = -(o + off) - 1;
+		ss = bpf_stack_slot(ptr_state, slot / BPF_REG_SIZE);
+		if (!bpf_is_spilled_scalar_reg(ss) ||
+		    bpf_spill_size(ss) != BPF_REG_SIZE)
+			return false;
+		if (found) {
+			scalar_union(&acc, scalar_of(&ss->spilled_ptr));
+		} else {
+			acc = *scalar_of(&ss->spilled_ptr);
+			found = true;
+		}
+	}
+	if (!found)
+		return false;
+	bpf_mark_reg_unknown(dst);
+	*scalar_of(dst) = acc;
+	reg_bounds_sync(dst);
+	return true;
+}
+
 static void bpf_diag_stack_read_invalid(struct bpf_verifier_env *env, int off, int i, int size,
 					enum bpf_stack_slot_type type)
 {
@@ -4503,6 +4548,10 @@ static int check_stack_read_var_off(struct bpf_verifier_env *env, struct bpf_reg
 	if (err)
 		return err;
 
+	if (size == BPF_REG_SIZE &&
+	    mark_stack_read_union(env, ptr_state, reg, off, dst_regno))
+		return 0;
+
 	min_off = reg_smin(reg) + off;
 	max_off = reg_smax(reg) + off;
 	mark_reg_stack_read(env, ptr_state, min_off, max_off + size, dst_regno);
-- 
2.53.0

