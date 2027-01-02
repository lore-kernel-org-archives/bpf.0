Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.168
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895202;
	b=DPNmqD1IXPEWlRJDl+S6ZUSzFlGFsY8Lbo6U/jq96m4o1iuRMiZmDbWJpsjlsOyjwU3F
	 q/O6mpmTwjyRDrtV5UHKm8ZenD05mNuq1X17NO9uD784wm1TLbV2Ih51tYzYyL5lxAzlC
	 u9D9rhYga2Y6mm5JGYGZexzk76BeNARHQLDS3zx+DKjkV8Iah6cl+sgMMhu55ua9HktVr
	 HcLyJ8lzS9s0cl32xtIVDYrsGSeW9Fdnj/8EK+BdVZExozl6h0MGjSGO1FXYalHRKcbji
	 BhzYHjytGjCpX/vxjWrB1r+q0zRMuWSLK1YCBsmPzIL4ulxzuuVLkSu4COloVDV2Qqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895202;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=a5BRAvkuCySs2kyPnwehnaWxilIWcOHpKbeEJYV1jM0=;
	b=buxHJ2iGmTHFbEwTUIskWfGOxw1JepfsdX6Z9RJSja/kdYi50olcXBmtod6nSq8V3JSC
	 rpmpVLs5S2FSkCM4BdU7+o6NxxWXjNF+KWKkCUEgqEjvLJXGLBGzPCGoYYOZtjik6fa/5
	 1WTsoO3OMFb2/LudJCZOayqmbaF4CQzdYNU8wxFbnLonAgHnLpO3ZQeQ3NB0KLWyPH3xJ
	 Mz3SsFX7La9PFxp0QdxPvMwBkaE10hUoSwrUQpO/dnEPQwE8UUktlgKFqOamPIMzubs04
	 UJIMDz8z/Wq1LvYE8VJmHxErCnqxWJmkgh+wPYjQwyyzvLnL/ocEjsJpqeCs6LipIuA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vb1AfCAy;
	arc=none smtp.remote-ip=95.215.58.168
Received: from out-168.mta1.migadu.com (out-168.mta1.migadu.com [95.215.58.168])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80DA2606A683
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 13:06:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80DA2606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=vb1AfCAy
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RAVsFb8bEwVMhD9v9Npx3rdHr72Al0CzWxcuw0jB9xk=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798895199; v=1; x=1799499999;
 b=vb1AfCAyFUQvZc4JGzCl5foXOkvtfyWPOkX8HGEL+/LMhCpnAk5pNwi/SCY4fzSN4mvwkL/z
 jYMxznX0vtdWaJGoXzhRbtEXfvQCYIzYYdu0oy882TXhjDWo7fRms8Uk9AroXArnfYxdHehSTB1
 DXdBCBmHrFKEK/oW4RAxx3rQ=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 47d6e5aaf5d68ea0;
	Sat, 02 Jan 2027 13:06:39 +0000
X-Mizu-Trace-ID: 47d6e5aaf5d68ea0
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: chenhuacai@kernel.org,
	yangtiezhu@loongson.cn
Cc: hengqi.chen@gmail.com,
	vincent.mc.li@gmail.com,
	guodongtai@kylinos.cn,
	bpf@vger.kernel.org,
	loongarch@lists.linux.dev
Subject: [RFC PATCH bpf-next 4/7] resolve_btfids: Allow a zero register in the register list
Date: Sat,  2 Jan 2027 05:05:57 -0800
Message-ID: <20270102130601.362621-5-dongtai.guo@linux.dev>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20270102130601.362621-1-dongtai.guo@linux.dev>
References: <20270102130601.362621-1-dongtai.guo@linux.dev>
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

From: George Guo <guodongtai@kylinos.cn>

LoongArch numbers its registers from the zero register, so R0 has to
be register 0 of the list to keep the numbers of the ABI. Then the
zero register looks like a register which is read and written.

Clear the mask of a zero register, so that it is never one of the
uses or the defs. A read always gives 0, and a write does nothing.

cond_of() flips the condition when operand 1 is the zero register,
since match() takes the other source of "csel w0, wzr, w1". That is
only right for a select. "blt a0, zero" is a branch if a0 < 0, so
leave the condition of a branch as it is.

Nothing changes for x86 and arm64: their zero registers are not in the
list, and none of their branches has a register as operand 1.

Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/bpf/resolve_btfids/text_mc.cpp | 11 ++++++++---
 tools/bpf/resolve_btfids/text_mc.h   |  1 +
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/tools/bpf/resolve_btfids/text_mc.cpp b/tools/bpf/resolve_btfids/text_mc.cpp
index 48d5586b925e..256b36a03a30 100644
--- a/tools/bpf/resolve_btfids/text_mc.cpp
+++ b/tools/bpf/resolve_btfids/text_mc.cpp
@@ -175,7 +175,11 @@ bool read_regs()
 		}
 	});
 	ok &= for_each_reg(mc_arch.regs32, [&](unsigned int r, unsigned int) { d.regs[r].bits = 32; });
-	ok &= for_each_reg(mc_arch.zero_regs, [&](unsigned int r, unsigned int) { d.regs[r].nr = ZERO_REG; });
+	/* A zero register is never a use or a def, even if it is one of REGS */
+	ok &= for_each_reg(mc_arch.zero_regs, [&](unsigned int r, unsigned int) {
+		d.regs[r].nr = ZERO_REG;
+		d.regs[r].mask = 0;
+	});
 	ok &= for_each_reg(mc_arch.flags_reg, [&](unsigned int r, unsigned int) { d.flags = r; });
 	return ok;
 }
@@ -400,8 +404,9 @@ u8 cond_of(const MCInst &inst, const Opcode &o)
 	if (!o.cond || !holds(inst, o.cond->predicates[0]))
 		return 0;
 	code = o.cond->fixed ? o.cond->value : inst.getOperand(o.cond->imm).getImm();
-	/* Of "csel w0, wzr, w1" match() takes w1 for src */
-	code ^= reg_of(inst, o, 1, false).nr == ZERO_REG;
+	/* Of "csel w0, wzr, w1" match() takes w1 for src. "blt a0, zero" is a0 < 0 */
+	if (!d.MII->get(inst.getOpcode()).isBranch())
+		code ^= reg_of(inst, o, 1, false).nr == ZERO_REG;
 	cond = mc_arch.conds[code / 2];
 	return cond && code & 1 ? ~cond : cond;
 }
diff --git a/tools/bpf/resolve_btfids/text_mc.h b/tools/bpf/resolve_btfids/text_mc.h
index 1b8a38500bdd..bb2719f0861c 100644
--- a/tools/bpf/resolve_btfids/text_mc.h
+++ b/tools/bpf/resolve_btfids/text_mc.h
@@ -118,6 +118,7 @@ struct mc_arch {
 	 * alias is not a copy.
 	 */
 	const char *regs, *regs32;
+	/* The registers which read as 0, whether they are in REGS or not */
 	const char *zero_regs, *flags_reg;
 	/* The text_insn.cond of condition code 2 * N. Code 2 * N + 1 is its opposite */
 	u8 conds[8];
-- 
2.53.0

