Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.201
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796968245;
	b=Om7hfJ3iBvuTQGYZ0WpJDqvnRM6SI/HPSeic45JKCJZkFyF3itka99XTwmag7NThOkvR
	 uWMBHcK9DsSUMFGM/Kh/h2Ue41VkkGAqhdEPbXZ+Vw26sLcpjVhubZndJMfINwsD+ElJV
	 Hlic5FUfVX8QQimVfscMFDmGzrBFb+4kt6RBoxJBAfRj+XX0A8da4bNz5dH0OWpsK9MOn
	 /KGm1zIEt5+cXEgncKP/C7hHmFSXUZqW+JGFfObFGfV4mozJJT7qYRQZnqeL6Ev2uaF8V
	 0HPsF7EFeu73V8jaL5picRr4xgtRVVrls51/PW6hc7AeY/WE+CM+q6F/nnyBuoXX3hw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796968245;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=gd36nmTc/RIVfyMarQlH7IObF3djswl7/HgpHycrXuw=;
	b=cXEzoWpVd+QXlegZyl9F6RLagBItMQGLRth1DkaTKdWH5N4Qos0box2s+dqmfP+b8ZJM
	 X0jhYCmprkk3Zw8iLLT7ZWhV5U98qlzCunWztdWyLJigxm7tDbPNfh3zarxwKg9SBmYgA
	 lnvvQ7QP+9m7zIv9UhE11VrBaUY6W+hHaXsk11+aPjs79ru2aI+NnBqAnLruhBead/VcZ
	 w+k/Qy35SykYSse7WtDrCDU5j3HctQsPfQgl7zE+toIVcDMz0ipaKC0zQMRHc4IOphGdg
	 9VHWiiwbtk/j+SP3ifb47bWOqq9Y1DWfcreJ/rBCeCWjOTfxgdcO2WyYEiwJnvxcP0Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AOpDZK6V;
	arc=none smtp.remote-ip=74.125.231.201
Received: from mail-oi2-f9.google.com (mail-oi2-f9.google.com [74.125.231.201])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4AE69606A31A
	for <bpf@vger.kernel.org>; Fri, 11 Dec 2026 05:50:45 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4AE69606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AOpDZK6V
Received: by mail-oi2-f9.google.com with SMTP id 5614622812f47-57391a89682so294971b6e.0
        for <bpf@vger.kernel.org>; Thu, 10 Dec 2026 21:50:45 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796968244; x=1797573044; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=gd36nmTc/RIVfyMarQlH7IObF3djswl7/HgpHycrXuw=;
        b=AOpDZK6VtfJYFCz/mP88xc9sV4ndPGNJmXbBE5hjAVBfGSby9qz9fOJxKHsvQR/qQi
         FJVxu7GrTFDpd9jnsXa7KDKSOc/Ebs3rvZah00TWCY/p1Hgo5QLQ3NMb552Aqq34TtcM
         tCAV6toyLsrBeErCHRSXBF2Th584xINl3MeC1OwCXowQDudn0uS12fvHxF7aRBuFmVPp
         IEl4yPI7p8xcYHSpujw9O2DDpPeopzg+n16vUMmGWJiInmdWoEpUwT9OIWEK0m2Jj1MI
         vB56XFD0VzavshYWf7mWRDklOX7CTWeGS42VLiwcr2AKk8jIsq+8ZyIwlYdyML9lvmc9
         xThQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796968244; x=1797573044;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=gd36nmTc/RIVfyMarQlH7IObF3djswl7/HgpHycrXuw=;
        b=R6Itsvm0iWc2wiqMVLwwyANCFRspuJaqIHIvlU+FPfY4IkhEbm+rNWBiE88UgyS99e
         q50atcGlP22nG7EQ76p7kTSms7InPqcGnyERKuXELR6JLcoC2QqzeNVXuDIjy87LAlWv
         K9QVrPJuuBKS2TaZHVlCCAKB1W2LCnFVtMEwGZkKgtdAKzXLFlh4BEYifuPfRcCeYjuV
         fZr/ZfmBSesdzP56QrrQAbpwHzaHv2835446+TJjn3rEKjPwgNhSgYFE0WiBYFanaUze
         mMQ/pEgJP9ThWdQYlHZd80EcOVmYV2W2mwadTNnv9/pvLY0O4EdPvNwqjK8UjUMSgVOF
         2CBg==
X-Gm-Message-State: APuU4Z8sdsBiZS3gnwSkPrzRFkbWeDJZzSqqiaUvyrdtlqKf2CYGIG6H
	CoXnq8i0TRLYpEmjXvJs75aKwe7RpxtppEdXkTz7Ac4v3f3hBQONwIXp5fj8/oZ47rs=
X-Gm-Gg: AZFdTZc6CFw73iuli2ylZGb7ezojViQrZtgaB2UO3BIkQKT6fiar8eNxs0UcahaUysr
	xC/RS1e8FSVtGeybEAmgB3tq9qmO6Y4XxD5YB0/ZCUAGidyo5eY32RlNRnEH00RLDTjDWCKWZX2
	EllZl3THOdyn5mqdG04Pzss/igdqp6FcbSg4Xnk1FZn2OXq8lWQHNWHpXuefHOHSnZ0y7v8gwnW
	PusBUmUOFbg35mL/0vdqzyIdRVNYbKThFdy6SiTnB0wQYmfmKIoYhdPn22cbzGJeKHG/9NSIb3N
	tosvnWQDamx8gGpHdvkPDqSefsTTtOgG2oVhBRqoQqrx3IOarnCm/Yp0lv2tcmBrGtpfxtCYdrR
	r9fCQy7PVhwvlamhg1e7SwmuiElXy6K8WBFoMsOM6YTsem4S2rGJnUdQVFgdpqD8ViESd6e//WX
	1App14ZkCgYO4rQLuiodB1izOijB5L9oWbC3QI0h6um5LI+/M79PKd7XPzxedFPegmvwHoyphix
	jxXc5bIW9QO7U1UCBK9XJHO1E+Y4nUSE2msRo8gBhMp6lbxejpSk7xngXJ14DFzm2Ad+VYKdt05
	r1YswC71CvK39gWlZVRvFBiv3hyHDCnKA3EeTwDAAu1iSKA9Jty1xv4Yox8SWdlZskxy+n9XExW
	z179K5q46gf2pXmXByRSsr2uFqxKN6Eq1mQc=
X-Received: by 2002:a05:6808:199d:b0:573:147e:341d with SMTP id 5614622812f47-57fc60f309dmr2102729b6e.40.1796968244083;
        Thu, 10 Dec 2026 21:50:44 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:1::])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57fce115acbsm420838b6e.14.2026.12.10.21.50.41
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 21:50:42 -0800 (PST)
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
Subject: [PATCH bpf-next v1 04/12] bpf: Keep R2 dead at a call of bpf_throw() that stands for the exit
Date: Fri, 11 Dec 2026 06:50:19 +0100
Message-ID: <b34421fda552425192347735a1a4318f7550cc23.1796968068.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796968068.git.memxor@gmail.com>
References: <cover.1796968068.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=2850; h=from:subject:message-id; bh=Zy9Ewt+O/1EHrmXLoUGTSR3Uk2pms9mLUaTp3kcy0iY=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIVu6r1VB+K6rxf8fLLNtrz5iPjvv9JvKX4JvN5t32x7t7HZ0 1/vQUcrCIMbFICumyFLyfx+T8YnK34G2y7hh5rAygQxh4OIUgIkomjAyLLC60ehqWMdeXxrq+IG5YW F988RXnBtTHnWVTD17eGNIHyPDhD1zjyZem3Li7hQFSbP1P+0b/1z9uMSwYu2xRTu/XlabwQsA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

A subprog that returns a register pair, has no exit insn and starts with
a call of bpf_throw() gets R2 marked live at its first insn. Only
hand-written bytecode has this shape:

  __int128 f(u64 cookie)
  4: call bpf_throw
  5: goto pc-1

  Program dump (loop_header? idom insn#: live_regs_before):
       -1   4: 012...6789 (85) call bpf_throw

A register that is live at the first insn of a static function is an
argument of it. So f() counts as a function that reads R2. Its BTF
declares one argument and is marked unreliable, and a call that leaves a
pointer to the stack in R2 is verified in the frames of the caller, with
that pointer as an argument, instead of on its own.

bpf_compute_live_registers() marks R0, and R2 of a returned pair, live at
exit_idx of each subprog after the dataflow, for the states that
unwind_frame() compares there. exit_idx is the first call of bpf_throw()
when the subprog has no exit insn, and compute_insn_live_regs() keeps
R2-R5 dead at such a call for this very reason.

No state needs R2 at that call. A cancelled frame leaves with 0 in R2,
and a state on the program's own unwinding gets R0 and R2 from
bpf_frame_live_regs().

Mark R2 live only where exit_idx is an exit insn.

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

