Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.138
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797005045;
	b=XbsQpqEA8zr65HhVPC/kEt045e1BI940wS+4CYL7QwedibXjD/ErDZIOoFA8KyA2yqIp
	 2MoblTg1JLmYR3+H33MmohkXJesk+pExYAsLkrfUmWKj/0UxtOiJSsWCzYBqPmERn+epO
	 T1O7MOxtawjSabvBghw1pDdlPOJhmXmRaE5hsFryyFvLkKi7QlMy7vyJvnT8DclGooVCh
	 k4YEOFquXseuHqYmOsG1ik9afniH3nF9UPWjMfhTW6aFmyub+6I/U2BKN9aS+5+BF8/FR
	 U+wmNHEcCDlhrnPdl6ykVgvi3lBRZ2L2hZ6p+bJTKlKx2fNavUn4QEVzdPqxEU0EvkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797005045;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=Ale+DpQ3Be30635ND0cNPum8oZDFHGRHPchHemERU10=;
	b=Zucy4aMypAgGd2YB1fQhEq7gN/EI9WNxZ5FfD18mCF63wqLyZM7CzmRUvwPhcTF9XhvU
	 +29kr6E5R8L5Upg/Gnb7P/gCpxJZuE/D92FBkFy5Xi5CseyUovRCBUz89+K5m94+VAFjV
	 vo45Gdr/A3r1Yr6zm4nHL6avMS00nblJRT+ml71+D6OUKlEQRCLLQy166jT8fOHeStFQF
	 B82eDz8zXv4pFfGeJtbww1pGwBUxlfBGCypGNL6QTMa+ZSR3F/yFSfnA93o3t95eRZpdz
	 wPEJsiisAOcsyeM6EVztWVXsENJ3Hh1SkJdDfYz/IdP8I1TSEoH3PU6xRpMvSVsCqpA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lC4mtQW2;
	arc=none smtp.remote-ip=74.125.231.138
Received: from mail-oo2-f10.google.com (mail-oo2-f10.google.com [74.125.231.138])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 20C00606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 16:04:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 20C00606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lC4mtQW2
Received: by mail-oo2-f10.google.com with SMTP id 46e09a7af769-864455b5ab8so299749a34.0
        for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 08:04:04 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797005044; x=1797609844; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Ale+DpQ3Be30635ND0cNPum8oZDFHGRHPchHemERU10=;
        b=lC4mtQW2Gb0dHcjbjRy7Cxfd4fPaavviZD8ZEzIPTye+rMbdKdqnSG1a2qtUuf+Md0
         gMW9Kkc8V6Ukf5HD9nxfBMXZ7UZX8E3wMrh97wSdQzuFb9n8w7r7or/ndUiGfMWmCuuE
         QRCINLH4v+8ai+Y/keihzlnQjz0OJOz4xkwAY7R5VYj5yh6cyOVNeXZMlvtEWpcUuJTI
         jtiUPZ3K6QKdqTzqAGNR2PAV2SwoVzbqEmDjHWa2Y/6G6b465IcDCYccfL9Fq0YzbzX0
         63hXhLdUKsx86Dh6IMwDOWcaOxV0nKGSzd/FE/BGEm8yx3z/oKs4nQ4+IBbUgdGpeIZw
         5K5Q==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797005044; x=1797609844;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=Ale+DpQ3Be30635ND0cNPum8oZDFHGRHPchHemERU10=;
        b=so9n0lPvIGLdsUJ4V/O6XHhkKUhF1sM3MTT+A9MzDHn2r7ktZaoyJcwxq3L6GjGQKX
         gI64lXRxo5wE5J5ubHhStlzHDO/Eiqhivbkup8hedmG2QAn6OLY6mlbNMlfkXsoo84Ev
         fWsguzEkbaOgrwzt0zEWA5fEDTX+Flb247DILkZq//Epp+vdjpDKFXtJfNQwKXFvL9Ue
         pq1676nkSxF4mmIynNQLF0g5puyVjqV9fyAhNeRWVzwf1iOkkiCyDbA+Lak7Gr4G4wW9
         pkxhp9ybiW8j9DnS5aLUrHvBbVR3bjdTGkBwTt8czWdGCZMqyWSkKRte2QUCDE0Uk3t9
         euww==
X-Gm-Message-State: APuU4Z+puG8O0EeD5l0Fk4xU8gplinvIP1tZ3lVg70xAAV9nxJqkDl+k
	s4AO2ms+j/XJfHK40IFtuzFAlw803g3EIhyXFvTqZZwKn+02JwpqHwmhnDEdPdziN2I=
X-Gm-Gg: AZFdTZdpq3l9I95y/pNvcroovT8YuPYFx+ir6jvoVhF55kVpf69OfR84PKDR+Dh3W6y
	xCsGMvqW2Km3YjLqLZrTtGyNAPF01rKqWM1s/OXRDwW1DZGjBnLEjGJ5O5XIy79dL82RIosl5zw
	ZZT+zHEBNSz5pdRPete1Qe8qCfgEq6z0ywehnxdzuK6FjJe7Ey+VnxzeyH4zjBS11ROO4VrcWot
	c7+mvdSY+z3ZFDXnj/SWQjFRxB/uXZaITpaRXUocpwHjnAFyVliZ3s4qiFbYFfMcf5xtzzTSzeV
	aaaTofQqaGTgjZFoDZSNMPa0ePhZgjZmoQ7qAndoWQ2AGUZ9URv1GoFUEU5Id8G3NS/w3QLyDq7
	8/p5vtQc3BySWPfhmcyYAbzsvMNV2jySRptB+e5rAGKZl1guTm2ECdK1tHOGkOLPuzCnUonY6NH
	VuZSTlHi3A75kSBTdEqMNVn5VlclMI9JI8yUEEKwO2w0ORrTYIXv5E1islQ9dqXqE7PDgdN/jqV
	6WKxqKbUvE5eHNH56DAu2WVzA1ERq4tOKPcdW8Xz3ivDkRNSZhHa/pr9zZYpA6u6yYooVShR/yd
	AfiMRntbzGVKr1u4m8wn4gQ4aPG8PCQQPHZ2kdqD7NN8+lUd3paWLt8/rrNAbvALZCqSNZOyhPJ
	O+FrUL/F5baihTwbfx8KRiIHpDzG9J5xlVYxW
X-Received: by 2002:a05:6830:43a1:b0:864:3d56:9f48 with SMTP id 46e09a7af769-8645bd0c651mr3646527a34.1.1797005043638;
        Fri, 11 Dec 2026 08:04:03 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:41::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86460876070sm1984454a34.0.2026.12.11.08.04.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 08:04:02 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Sashiko <sashiko-bot@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v2 04/11] bpf: Don't mark R2 live at a bpf_throw() call that ends a subprog
Date: Fri, 11 Dec 2026 17:03:47 +0100
Message-ID: <f64a6f331a3edf7043ee6af9d3aa587018036ab4.1796973424.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796973424.git.memxor@gmail.com>
References: <cover.1796973424.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2844; h=from:subject:message-id; bh=3qafnkRMjbG0CEwTMAOxs5Ci5OeKklM0MHljeRQ0y3w=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVt6ceG634927pl7O/3jga/7gk5f/ipQ4v6fL1p03gb3L7e/ 5G4/0FHKwiDGxSArpshS8n8fk/GJyt+Btsu4YeawMoEMYeDiFICJVHxjZPi7PPKG8EEbgavu7+5rfL lY72MQ8kphpx/72bzXcg/9XxUw/NP57eJxwad18Zcz21Ry91zIMBC/UFEQ0SZeMGmzw53uUj4A
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

After the dataflow, bpf_compute_live_registers() marks R0, and R2 for a
subprog that returns a register pair, as live at exit_idx of each
subprog, because unwind_frame() compares states there. When a subprog
has no exit insn, exit_idx is its first call to bpf_throw().

If that call is also the first insn of the subprog, R2 ends up live at
its entry. Only hand-written bytecode looks like this:

  __int128 f(u64 cookie)
  4: call bpf_throw
  5: goto pc-1

  Program dump (loop_header? idom insn#: live_regs_before):
       -1   4: 012...6789 (85) call bpf_throw

A register that is live at the first insn of a static function is taken
to be one of its arguments, so f() is treated as if it reads R2. Its
BTF, which declares one argument, is marked unreliable, and a call that
happens to have a stack pointer in R2 is verified in the frames of the
caller, with that pointer as an argument, instead of on its own.

No state needs R2 at that call. compute_insn_live_regs() keeps R2-R5
dead at a call to bpf_throw() for the same reason, a cancelled frame
leaves with 0 in R2, and a state on the program's own unwinding path
gets R0 and R2 from bpf_frame_live_regs().

Mark R2 live only when exit_idx is an exit insn.

Fixes: 1672958500c7 ("bpf: Let a state leave its frame at may_goto without an exit insn")
Reported-by: Sashiko <sashiko-bot@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/liveness.c | 18 +++++++++++++-----
 1 file changed, 13 insertions(+), 5 deletions(-)

diff --git a/kernel/bpf/liveness.c b/kernel/bpf/liveness.c
index 628f6f2d407e..948f19eefd9b 100644
--- a/kernel/bpf/liveness.c
+++ b/kernel/bpf/liveness.c
@@ -3007,11 +3007,19 @@ int bpf_compute_live_registers(struct bpf_verifier_env *env)
 		 */
 		insn_aux[i].zext_dst = def32 >= 0 && (mask_hi(out) & BIT(def32));
 	}
-	/* unwind_frame() compares states at this exit of the subprog, which may be dead code */
-	for (i = 0; i < env->subprog_cnt; i++)
-		if (env->subprog_info[i].exit_idx != U32_MAX)
-			insn_aux[env->subprog_info[i].exit_idx].live_regs_before |=
-				BIT(BPF_REG_0) | (bpf_ret_reg_pair(env, i) ? BIT(BPF_REG_2) : 0);
+	/*
+	 * unwind_frame() compares states at this exit of the subprog, which may be dead code. At a
+	 * call of bpf_throw() that stands for the exit R2 stays dead, see compute_insn_live_regs().
+	 */
+	for (i = 0; i < env->subprog_cnt; i++) {
+		u32 exit_idx = env->subprog_info[i].exit_idx;
+
+		if (exit_idx == U32_MAX)
+			continue;
+		insn_aux[exit_idx].live_regs_before |= BIT(BPF_REG_0);
+		if (bpf_ret_reg_pair(env, i) && insns[exit_idx].code == (BPF_JMP | BPF_EXIT))
+			insn_aux[exit_idx].live_regs_before |= BIT(BPF_REG_2);
+	}
 
 	/*
 	 * Forward pass: resolve stack access through FP-derived pointers.
-- 
2.53.1-Meta

