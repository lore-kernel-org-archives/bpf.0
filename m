Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798499531;
	b=r75G8I6IBzlJZw95+GuNxcbySbZ4TN60WC37Y6/F+yTwQ13Dol0dbsWD9g+o9tSJhwtI
	 EhhWz498VUtcoZSqWwuK+J/rqftUqXy0iWw9gUkxizwe/6dM2hzAz0GiyU9hBxsE6ehAz
	 PBrNma5Q74+IIidvvcYUURrc2VF8NHgvXLla/qMg6jtBNAp7GFd0vAyTC5IvzKqwrgD7T
	 Cltynxt7QeeVYOesUws6xBEeD7UTKZR7XpMhRwLkjvxm9iEjVhM5nNYg0OMtQIL7fjCVR
	 iK3IdafjGkpQsr8rAjPSwHGZSsSnmm8/vVAghS1kkl8rR53nFuQ/wXdNK9aDNzlx3bg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798499531;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/eo9zFj6uKBxFvE728VDSCOnAmcW305JNfHgzvkVcg4=;
	b=l1T4OzsPO5egYWTOcQv9jDNvbBPra99ZKR1MCWkefnGFgu/ceREQrU4dE+r834lmhY7S
	 p57MSqnD/Z4e1SEMKto56BdT2UvgByo06bwuj3FxpyEP97anmJLxCs6ynJz24kkWhy6y9
	 hyqCYMpQAld/EWEfd+LNoI3bwciYVFZjIgL3v+3RTJLUuyIZjm4XBLF3kJtF0czfB4Xdr
	 OksohquNI9TGxd7tElvfXxXdpFG2KQmSvbScF37NQBM8uwtSuncWmBaL2sLm9Bqf72L4N
	 xJf9OWgJI3XtOFWyx8gGuFKPFdmPlhWM1xdYCN25K30OnhYDNoxtZVN8OOhNbPTfd3A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDH+NCaU;
	arc=none smtp.remote-ip=209.85.218.43
Received: from mail-ej1-f43.google.com (mail-ej1-f43.google.com [209.85.218.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DB34E606A684
	for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 23:12:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DB34E606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GDH+NCaU
Received: by mail-ej1-f43.google.com with SMTP id a640c23a62f3a-c566eb60272so895595366b.1
        for <bpf@vger.kernel.org>; Mon, 28 Dec 2026 15:12:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798499529; x=1799104329; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/eo9zFj6uKBxFvE728VDSCOnAmcW305JNfHgzvkVcg4=;
        b=GDH+NCaUr3SPJdyKLm0l6gK7OZ4/y5rxaLOgswHcYSq5mUFNAEKidIhMY9PMfLQ7K3
         WwUy+HhvnHzXBQ6aVVS6XVMGt3+mw3jJmmyTUv/qnvCd2qWhRdTXMpZnJd1mlz04Cobz
         b5jva9J7iZiPe8SRhEXXWFPevuu/w9+9yHyXhksoU0cwGtL9J6dxg/bN58LBeKqZh/8i
         PHTXoh7bKZkZZXw0EY1NoqEtku9f+V7ImNv9VYiTD++7E/3Ke/l+bmfuOfVuXj7jnA5k
         /FvBkXSIboX5oi93fyQPiceHcKshEoMcpgQrchUXx9jtheJB9k0OCImSC5fcrRyJh9F9
         S0Og==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798499529; x=1799104329;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/eo9zFj6uKBxFvE728VDSCOnAmcW305JNfHgzvkVcg4=;
        b=PDe866ROFHNAcxJOCvnKgIwQvSpkGGRpZ+6yVNPQefHi0r3XML3KjQf52pEJ22rLAs
         46nUdm5zPwZ7VEfcMPNQRO3Ev+yMJWVHOYctYZxvR4s7VtcwBBw0qpIlA6p2x+BBrkV7
         +kvDYsYxbF3Y/POHM+o+njf+E/iOoG6R0fat4Qx47QXI/BWl034r5Hx4xTaVClvybPYd
         98SA6KHDlP7dbqlEBwxK8B3N02FUV16oztFFbtFsvfl4iMdsO5GLPmV34d4H+LlVejIs
         9g6uakQrjDxDAdaOWrDnht4yABtk+UF0gh8FJt7Cy99b8c8nCxUPW+WwQVCTY1pTra2Y
         CJMg==
X-Gm-Message-State: AB4q+uHicsUNj6PhAY3PUjjlICUyFow2Kg7E4V64i2cC2Gd/9OSZ0zdG
	JI5m59+b8QhRYVcGMiXvzZZIHn99wBmepUPHmDPLwAWS5A93JL5vfHqE/TH/5bK263E=
X-Gm-Gg: AZFdTZePtK6dCFnJTVudF0zwTVjkdW+cg2HSbu58swIZDOSGwduW1hLfRrK89T3pA+6
	okTlmWm6Z2CwaZqNNqpemC5tCxC6UB4iZBgaAbKMYxq6P1Ul73N3LjZq2dymA8XwG8SDBTrYU5v
	KsWZhmxnhcySLCdrb5yYrScPHgIDF/AdLyE7NnpG3sc1DfMnEht97Nx33PC37y5rOvjWGWHHWri
	MyOHXyQL9sARsoolJpNYlIAfwZNp+qCztmH45p3Q605arVULvwhn0RAqh362UTxNTOmuBQOVBQE
	YLHI1J1p+3UJr0yEsWvaju1thgkWsR6ak9bdwt7ErKVC/WFfeBcU/3lnHp1MNaxVNJLSFTPRgL9
	3tZPFQEjNm4920Q8olIZM2i+yCzgtg6Q+qUGIi3rvCN372kxbU/idbOTzvjLdVPiQvFUSOkt/5n
	+7S78ba//FBmeajy+zzu6qX51b1BRBcbR2YVaFGBCMbidVhc5A3zTVeGY/ykoeDG5HonrYv1/Kn
	1kxj425WyFpIcfrB1ZSzJVHE3tfdSa8PeDYJjvjuEhPNEaAXC954GdhIYG9LwVG94qS80BvBiYy
	Tf/fu4ypbMB7FUxR1OCDNVsDsF/LIS0Fu3jARXUuNZT6BFSBZ3nIs3DA36EUkr5py48SM1/585s
	+kbHITMwsg7WAIMeXenFMBPQMstqFIpoD/xJu68p/rTa95hxvV0WI9qIsdnmGcRqlV6h7zcWl7z
	pRP3ueepdI8L6nQF40l1YREFm+5feqziRMGxYhE8ZR
X-Received: by 2002:a17:907:3fa6:b0:c55:71c3:b7a5 with SMTP id a640c23a62f3a-c59ea81af16mr1445067166b.32.1798499529259;
        Mon, 28 Dec 2026 15:12:09 -0800 (PST)
Received: from DESKTOP-NFZVUTU.localdomain ([176.240.168.105])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c5a41ce89bfsm248350366b.75.2026.12.28.15.12.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 15:12:08 -0800 (PST)
From: Utku Erol <utkuerol71@gmail.com>
To: bpf@vger.kernel.org
Cc: linuxppc-dev@lists.ozlabs.org,
	Alexei Starovoitov <ast@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Andrii Nakryiko <andrii@kernel.org>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Kumar Kartikeya Dwivedi <memxor@gmail.com>,
	Martin KaFai Lau <martin.lau@linux.dev>,
	Song Liu <song@kernel.org>,
	Yonghong Song <yonghong.song@linux.dev>,
	Jiri Olsa <jolsa@kernel.org>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	Hari Bathini <hbathini@linux.ibm.com>,
	"Christophe Leroy (CS GROUP)" <chleroy@kernel.org>,
	Naveen N Rao <naveen@kernel.org>,
	Madhavan Srinivasan <maddy@linux.ibm.com>,
	Michael Ellerman <mpe@ellerman.id.au>,
	Nicholas Piggin <npiggin@gmail.com>,
	"Ritesh Harjani (IBM)" <ritesh.list@gmail.com>,
	Shrikanth Hegde <sshegde@linux.ibm.com>,
	Utku Erol <utkuerol71@gmail.com>,
	stable@vger.kernel.org
Subject: [PATCH bpf v2 1/2] bpf, powerpc: Do not merge MOV with the next ALU instruction on PPC32
Date: Tue, 29 Dec 2026 02:11:49 +0300
Message-Id: <20261228231150.734223-2-utkuerol71@gmail.com>
X-Mailer: git-send-email 2.34.1
In-Reply-To: <20261228231150.734223-1-utkuerol71@gmail.com>
References: <20261228221547.711994-1-utkuerol71@gmail.com>
 <20261228231150.734223-1-utkuerol71@gmail.com>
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

When an ALU instruction follows a register MOV to the same destination,
the powerpc32 JIT drops the MOV and lets the ALU instruction read the
source of the MOV directly. The check for this only looks at the opcodes
and the destination registers, so it also merges when that changes the
result. For the merge to be correct, all of these would have to hold:

 - insn[i] is not a jump target. Otherwise a branch that skips the MOV
   lands on the merged instruction and still uses the source of the MOV
   instead of the current value of the destination.

 - The source register of insn[i], if it has one, is not its destination
   register. Otherwise it is read as an operand while it still holds the
   value from before the dropped MOV.

 - The MOV is not sign extending (insn[i - 1].off == 0). Otherwise the
   sign extension is lost.

None of them is checked. The result then differs from the interpreter
and from the value the verifier tracks for the register, so bounds
established by the verifier may not hold at run time. The first case
does not need unusual code, a conditional assignment followed by
arithmetic on the same variable is enough.

Remove the merge. This costs a register move in the cases where it was
correct, but the JIT does not track jump targets, so keeping it would
need new code that is harder to backport. src2_reg is now always dst_reg,
it is left in place to keep the fix small.

This was found and fixed with the assistance of an AI coding tool
(Claude Code) while working on the shift fix in the next patch. Tested
under qemu-system-ppc (mac99, G4) with pmac32_defconfig, BPF_JIT=y and
BPF_JIT_ALWAYS_ON=n, comparing the JIT with the interpreter on 12 small
programs that cover the three cases. Over three boots each, 10 differed
before and none after. A reproducer is available to maintainers on
request.

Fixes: 19daf0aef84f ("powerpc/bpf/32: perform three operands ALU operations")
Cc: stable@vger.kernel.org
Signed-off-by: Utku Erol <utkuerol71@gmail.com>
---
 arch/powerpc/net/bpf_jit_comp32.c | 10 ----------
 1 file changed, 10 deletions(-)

diff --git a/arch/powerpc/net/bpf_jit_comp32.c b/arch/powerpc/net/bpf_jit_comp32.c
index f5b9441cf46a..86adafddc372 100644
--- a/arch/powerpc/net/bpf_jit_comp32.c
+++ b/arch/powerpc/net/bpf_jit_comp32.c
@@ -331,7 +331,6 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 
 	for (i = 0; i < flen; i++) {
 		u32 code = insn[i].code;
-		u32 prevcode = i ? insn[i - 1].code : 0;
 		u32 dst_reg = bpf_to_ppc(insn[i].dst_reg);
 		u32 dst_reg_h = dst_reg - 1;
 		u32 src_reg = bpf_to_ppc(insn[i].src_reg);
@@ -349,15 +348,6 @@ int bpf_jit_build_body(struct bpf_prog *fp, u32 *image, u32 *fimage, struct code
 		u32 true_cond;
 		u32 tmp_idx;
 
-		if (i && (BPF_CLASS(code) == BPF_ALU64 || BPF_CLASS(code) == BPF_ALU) &&
-		    (BPF_CLASS(prevcode) == BPF_ALU64 || BPF_CLASS(prevcode) == BPF_ALU) &&
-		    BPF_OP(prevcode) == BPF_MOV && BPF_SRC(prevcode) == BPF_X &&
-		    insn[i - 1].dst_reg == insn[i].dst_reg && insn[i - 1].imm != 1) {
-			src2_reg = bpf_to_ppc(insn[i - 1].src_reg);
-			src2_reg_h = src2_reg - 1;
-			ctx->idx = addrs[i - 1] / 4;
-		}
-
 		/*
 		 * addrs[] maps a BPF bytecode address into a real offset from
 		 * the start of the body code.
-- 
2.34.1

