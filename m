Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798895211;
	b=11nEuVy4hH1tkI849OL+qhBgq6FxU8qNwPacwSe/O0L8fujIgawtP9QJfH41lN2nzuy6
	 hLsZnFEojNcMQKo3ylHgYhe7OpMNoooTggwFbWx9b5V0tNBB6HeZUX1BLCwEqF1FwyMlP
	 BdEkA0ZwVXF97UEQjX5ZOKZjGb0dN8sK4StRkHmQ3Fq66fTdS14aHR1A4o4GPVapjFB28
	 W8IXTqj8LM2fiXCrVuSDOXR3z95I2wMrVFQtFD8ysFt8QYMEwFQeLu789Lb4H89Kz99Gi
	 AD47MU3XCWEQIPhgmw67HhMipEB7mc+QHhwDHIm0q6hLUmWS/S0AXe6Y5Qdrx1rMZiw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798895211;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=jAIWYHGTRIsDLLnEv7V7BC4LVMkunBaU+SLPz6CPCQ8=;
	b=FLbdmAN+I34iWZ2St54xLbsNbOZ2R2mnG5TeSIhoNyeVAzc+M64hDNbYzof2Pduo7+Sc
	 VnXrjMH/cjI3wUjZGrXzM372W6d0uPxCQaDFoz7WNhEbsuj9GpZVwcrWEoCU/uh2iCWST
	 DVZLbwG60O+94Du1YvFgoswtkkahyi8cp1DgqJ5wohPA8Zr+MCKK6FGlOEdNkoSSbDRxR
	 DypJ8RnxviVGJcB2uAX0MkEKdaD4PR0qulB0dre/VtWh4kMdJGnUXwZNfpUvAastzdZ3q
	 5UttupOacDRbPBuPcUEiUtIBPg30NSLbFXcNK1FeKvgCPFZzhiI7tbnhP12mrTiZzfQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=E5HDjgfV;
	arc=none smtp.remote-ip=95.215.58.171
Received: from out-171.mta1.migadu.com (out-171.mta1.migadu.com [95.215.58.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange ECDHE (secp384r1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4D78606A685
	for <bpf@vger.kernel.org>; Sat,  2 Jan 2027 13:06:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4D78606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=E5HDjgfV
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=RW7e7MzZkVFqGj7WIBY3l4z4wxRIopCv+AN55zb4m+s=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1798895208; v=1; x=1799500008;
 b=E5HDjgfVcyH2hAHuRJWpTGRNRiZi9zoYOT/Y3ggOt4zOFzszFG4LHVBJyvDjJFtQbLx287Ej
 +odeecMn7lBIqiTYYbgFuV88ivWD8bxPdtiXfgOkadtTQY3RJz6euzUqJ782MOmZdqTq42cPMiW
 HP1K3kuDGekv5D+6/yGGEs8k=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 2a1a384904eedf1c;
	Sat, 02 Jan 2027 13:06:48 +0000
X-Mizu-Trace-ID: 2a1a384904eedf1c
X-Migadu-Flow: FLOW_OUT
From: George Guo <dongtai.guo@linux.dev>
To: chenhuacai@kernel.org,
	yangtiezhu@loongson.cn
Cc: hengqi.chen@gmail.com,
	vincent.mc.li@gmail.com,
	guodongtai@kylinos.cn,
	bpf@vger.kernel.org,
	loongarch@lists.linux.dev
Subject: [RFC PATCH bpf-next 5/7] resolve_btfids: Let a pattern mark a trap
Date: Sat,  2 Jan 2027 05:05:58 -0800
Message-ID: <20270102130601.362621-6-dongtai.guo@linux.dev>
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

The scan takes BUG() and WARN() from MCInstrDesc::isTrap(). LLVM does
not say isTrap() of the LoongArch break instruction, so a caller which
checks an error with WARN_ON() looks like one which ignores it, and
its callee keeps its errors.

Let a TEXT_OTHER pattern say that an instruction is a trap if its
first predicate holds, as the nop of such a pattern does. An arch can
then name the break code of BUG() and WARN().

Signed-off-by: George Guo <guodongtai@kylinos.cn>
---
 tools/bpf/resolve_btfids/text_mc.cpp | 7 +++++--
 tools/bpf/resolve_btfids/text_mc.h   | 5 ++++-
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/tools/bpf/resolve_btfids/text_mc.cpp b/tools/bpf/resolve_btfids/text_mc.cpp
index 256b36a03a30..9ac43ca63e6e 100644
--- a/tools/bpf/resolve_btfids/text_mc.cpp
+++ b/tools/bpf/resolve_btfids/text_mc.cpp
@@ -65,7 +65,7 @@ struct Opcode {
 	unsigned int implicit_def = 0, implicit_use = 0;	/* the first ones, LLVM registers */
 	bool unmodeled = false, sets_flags = false;
 	const mc_pattern *ret = nullptr;	/* of kind TEXT_RETURN */
-	const mc_pattern *nop = nullptr, *cond = nullptr, *address = nullptr;
+	const mc_pattern *nop = nullptr, *trap = nullptr, *cond = nullptr, *address = nullptr;
 	std::vector<const mc_pattern *> patterns;
 };
 
@@ -232,6 +232,8 @@ bool read_opcodes()
 			it->second->implicit_defs |= pattern->defs;
 			if (pattern->nop)
 				it->second->nop = pattern;
+			if (pattern->trap)
+				it->second->trap = pattern;
 		}
 	}
 	return ok;
@@ -431,7 +433,8 @@ int decode(const void *code, unsigned int len, u64 addr, text_insn *ti)
 	ti->defs = defs_of(inst, o);
 	ti->uses = uses_of(inst, o);
 	ti->load = d.MII->get(inst.getOpcode()).mayLoad();
-	ti->trap = d.MII->get(inst.getOpcode()).isTrap();
+	ti->trap = d.MII->get(inst.getOpcode()).isTrap() ||
+		   (o.trap && holds(inst, o.trap->predicates[0]));
 	ti->sets_flags = o.sets_flags;
 	ti->cond = cond_of(inst, o);
 	if (o.address && holds(inst, o.address->predicates[0])) {
diff --git a/tools/bpf/resolve_btfids/text_mc.h b/tools/bpf/resolve_btfids/text_mc.h
index bb2719f0861c..677f819c47c0 100644
--- a/tools/bpf/resolve_btfids/text_mc.h
+++ b/tools/bpf/resolve_btfids/text_mc.h
@@ -52,7 +52,9 @@ struct mc_predicate {
  * how LLVM says that MCInstrDesc does not tell all about an opcode: it writes
  * TEXT_ALL_REGS, unless such a pattern says that it writes what MCInstrDesc
  * has, and DEFS.
- * With NOP the instruction is a nop if the first predicate holds.
+ * With NOP the instruction is a nop if the first predicate holds, and with TRAP
+ * it is a trap, as BUG() and WARN() emit, if the first predicate holds. That is
+ * for an arch whose trap instruction LLVM does not describe with isTrap().
  *
  * An opcode which this LLVM does not have is an error, unless the pattern is
  * OPTIONAL: then it is left out. That is for an opcode which LLVM split off
@@ -93,6 +95,7 @@ struct mc_pattern {
 	s64 value;
 	u32 defs;		/* of TEXT_OTHER */
 	bool nop;		/* of TEXT_OTHER */
+	bool trap;		/* of TEXT_OTHER */
 	bool cond;
 	u8 scale;
 	bool optional;		/* the opcode is missing in some LLVM releases */
-- 
2.53.0

