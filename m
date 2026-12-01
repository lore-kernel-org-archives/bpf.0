Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.72
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100119;
	b=mndpqF9exX9r1r9gyMVFqNZdyLhpPsRSlIwsy3F1bl6C5TgnxNaDOtboq7LMSe5Qp01N
	 mcuxEqR9TY4qB3ZDnz/xATEgmIKckkUMXU9eBvUBquOHlBfizE5lnTZP0r0xDn1QTjH58
	 OuIY0refJlAYsK4ifAiR9cQfJp3sH5Vuy8cY0Lpp16JbT+1DvXibUvCMdvFFzum3q/COS
	 VuvWzOEZt8g5jucRUJbzaNHuTr1al0eLY64NHXHlbri5DV4DwGOKklMb1XVCh3gkhXR43
	 dnLhVABXb8K+bwDTgGDPbRhdiEIB9abb3DgdQJ2/JDXCr6MWlTOEzj9TofHbwSwEwtw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100119;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=stVx8hG5z508ywkZziP7gLVUsj2699WCYPRhNyWSMt4=;
	b=axE9aYJde7TVezQhaY5DM9p343v2KN7NBWv99VdIs7fEAlGGVga36ditGelxSBSAXBop
	 cTRRpkhnUB1ZhRPlPUi2o70drtTcrwp0L7GqMyws9SbfRrN6aWxpjT0UKf+A3L9iz7shG
	 usQiMe18j76xMYocdgMwxSZrmepf41ChXkW0jT7FoT4+FUlaIOaSICtAWaqcOd66I1VEw
	 qAeOmFrjDVCrcGbjks6cPX2b9ZnfffNYUzszbQRZ6Cut7RIrpZ2E6jmmq2+VwHi/Y5YVf
	 4aUAfTt1e4R8PJIapMytf7zltuCp29SINJNvCDtBXTHA7FN99QO2dsuZLaHFlPPG0vA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UefbWeZ1;
	arc=none smtp.remote-ip=74.125.231.72
Received: from mail-oa2-f8.google.com (mail-oa2-f8.google.com [74.125.231.72])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 80028606A31A
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:41:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 80028606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UefbWeZ1
Received: by mail-oa2-f8.google.com with SMTP id 586e51a60fabf-48f1c6a7779so7741300fac.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:41:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100119; x=1796704919; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=stVx8hG5z508ywkZziP7gLVUsj2699WCYPRhNyWSMt4=;
        b=UefbWeZ1BfolVYor1PXtxEIcGjCYzFgEoT/2BZeADHAjQjc9Nl+4w0l/9Q9czTXL5w
         H7Z4W6LKWFJIfdbuIJUi27LFCCg1k2G+ZksYuHL0sWMzJ//VtAHAleShBQHoH2xFKBUA
         mDvPmV8oASoI0lHCKHXBcRAEya2UPiJHlFN25NmnRsmctWqIGU2OM9pK1dCvZSszM+/s
         GElcZ3QzQA4VX2kXSIotwyg7oRNh5vxM1uK47Gom6ZQ4P+0cdrqQYAo6Sx7aqgtF8Q6q
         d1ShyPmMBX+B/4l6HKV4TlwhNWkJh8ycRShd4gVDF0EZszSsLxC6r+MSJ/l+JQVFoBkP
         mEyg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100119; x=1796704919;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=stVx8hG5z508ywkZziP7gLVUsj2699WCYPRhNyWSMt4=;
        b=dxlUcHavHy8deBM3CmPPv/hnQKo/nBXAHTNRwAJiNyjhd6sTQQmXNcNBmCd+IS2tAC
         t6nRBbAsmcfdBdWnqJ184dbsUWA1FDsEoaOjmBNhw2jIDk6ylivG25OKcZ/iQUUKmVne
         8GQLpQ1W8/bBtjPnAOeoAmyOIQA+MRvye/ixIDLSYeb45XnoxFGe+QjHczM5+tRTvJQH
         rUjWNz2M8m+4Ot2QmPz1bjyM/zl7dnXGibsokZ70W2BZyp2l/xYntEeJFGbd3E5HJidI
         rtRQA9q6boN4nip3f9u3CMN00hdT9t0Q9Vj6w1wPcQCZbT6JnQKN+UPHWDnaj8NJF6Sa
         zxRg==
X-Gm-Message-State: APuU4Z8ekAM+M+jP54odOglOeRZPYB6JP6yCyr6rTaSD4ftjXalfitkQ
	Wzg3TcHnjspe696Vbds1lqVx/MdaLCUm4Ko5ISbsCg1WytPNY0XHjRhmTdJPm6hD+cc=
X-Gm-Gg: AZFdTZfVBRnCEqn7TDlCd2fb4fCmUlU7hf5DzT+4EST6mENzhRfeBPV9mybY+RvvbSA
	MSpBDUdcAFPT7oF3GfwvztCJKNJQHY2RCRBACcavOeznnEry22aqh4EQHY/TbuiSNX17E1UmrEW
	+huspfaX9bZ+eUDc8DG9Ka0O6Ij+ugfrqJWGGo0cAYcwfpwRVXch4O7jznG5IoFLyaSu7TE4vdO
	N8/l8VEamcoqrtAntTiKm961gYBc52w7TEWbT4DECgGQA41RkHyrIGCSR6KcyDKeSPaLa3Xo/7i
	l5kSbV25QKWDcKDKVBYCsGn3pUAPI9bIWq0Aq5Vjk8uLBYzRsngpGDUyma6Zyn1Trj5wkQmcJpu
	8QoVWdxNhZXqMqPHNsjqD09vzobTweN7N2OxOjmz/e5qiz1pRdOLD+v8s6oC7kBWzVRyOs4SLHl
	lvXz+/xY5knvPR51dkVwh4EdB6ourD7RtYbDxCI7hGVZOzI1ZXcMwo425rOTLPS98uanItxhI4F
	tWfCbjZ/7jDIPjNPBfrdGrHwkHPmQVfkGluMIy3xJvo9Jl3KzuJIBrkikJ7GzJwYyEcLcqGIxDP
	8PoXBtd4Zpkzal0AX/9Dv7VcjapzxZERtpZQZkyE3Jqqbh0Oqh03M8foUzQ1TdT44WSF68OoBBw
	AkfyG+8wltvybB/vzK55UtTL63kmPVuYIfPzW
X-Received: by 2002:a05:6830:82f5:b0:862:b4c2:d179 with SMTP id 46e09a7af769-863159beed1mr40738126a34.30.1796100118715;
        Mon, 30 Nov 2026 20:41:58 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:47::])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86316910337sm24354783a34.23.2026.11.30.20.41.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:41:57 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 38/73] bpf: Keep R0, R6-R9 and the stack live at a call of bpf_throw()
Date: Tue,  1 Dec 2026 05:39:05 +0100
Message-ID: <d4841e0e6cad7e582c97e1d926c7ec23b931e1d5.1796099737.git.memxor@gmail.com>
X-Mailer: git-send-email 2.53.1
In-Reply-To: <cover.1796099737.git.memxor@gmail.com>
References: <cover.1796099737.git.memxor@gmail.com>
X-Mailing-List: bpf@vger.kernel.org
List-Id: <bpf.vger.kernel.org>
List-Post: <mailto:bpf@vger.kernel.org>
List-Help: <mailto:bpf+help@vger.kernel.org>
List-Subscribe: <mailto:bpf+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:bpf+unsubscribe@vger.kernel.org>
List-Owner: <mailto:bpf+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
X-Developer-Signature: v=1; a=openpgp-sha256; l=3723; h=from:subject:message-id; bh=KGJn3l+8Je8W3236evDaOXQIJLhGr+7RS5tI0y9MQ/c=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb4G3yO5HPJkT3Z0tpa3PfUwNZfJmf6MjpBcws/rhm6/N rJc7SlkYxLgYZMUUWUr+72MyPlH5O9B2GTfMHFYmkCEMXJwCMBHfMwx/BVbw/FHnXPvarOLaHC2t2k Wzua6tNNaZ97l60Q2vQwIROxgZfhbwS+1NanIuqao/G9rNKjXnZbqJwJP43SWRsUFpKTP5AQ==
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

Currently only the argument is live at a call of bpf_throw(), because no
insn follows the call:

       call bpf_task_from_pid
       r6 = r0
       ...
       if r1 < 16 goto 1f
       r1 = 0
       call bpf_throw         <- r6 is dead
    1: ...

That stands in the way of a landing pad for bpf_throw(), which would have
to release the task here. A landing pad takes the pointer that it
releases from a location that is live at the site. The verifier does not
track what is dead: states that differ only in a dead register are the
same state to it. So R6 above is no location for the task.

Let liveness treat a call of bpf_throw() as a read of R0, R6-R9 and the
stack of the frame. R0 holds what an acquiring call returned until the
program moves it, and compilers keep pointers in R6-R9 and in the stack
over calls. R1 is live as before: it is the argument.

R2-R5 stay dead, and a pointer that is only there at a throw needs a
hidden slot. If they were live at a throw, whatever a caller left in them
would count as an argument of every function that can reach a throw from
its first insn. Where that is a pointer to the stack, a recursion that
loads today would be rejected with "recursive depth() passes a pointer to
the stack to depth()".

The frames of the callers are not affected: a landing pad at a call reads
what is live after the call.

bpf_throw() is the first insn that has no successor and reads the stack,
so remove the early return of update_insn() for such an insn.

A program with bpf_throw() or bpf_assert() can take longer to load: more
is live between the first insn of a function and a throw, so fewer states
are equal there. Nothing reads the newly live registers and slots yet,
because bpf_throw() still walks the stack.

Co-developed-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/bpf/liveness.c | 17 ++++++++++++++---
 1 file changed, 14 insertions(+), 3 deletions(-)

diff --git a/kernel/bpf/liveness.c b/kernel/bpf/liveness.c
index a7120ecb0e80..93f8d1686496 100644
--- a/kernel/bpf/liveness.c
+++ b/kernel/bpf/liveness.c
@@ -418,9 +418,6 @@ static inline bool update_insn(struct bpf_verifier_env *env, struct func_instanc
 	u32 s, w;
 
 	succ = bpf_insn_successors(env, insn_idx);
-	if (succ->cnt == 0)
-		return false;
-
 	/* All instructions of one frame array share the same mask width */
 	for (s = 0; s < succ->cnt; ++s) {
 		unsigned long *succ_live;
@@ -1873,6 +1870,13 @@ static int record_call_access(struct bpf_verifier_env *env,
 	struct bpf_call_summary cs;
 	int r, err, callee, arg_slot_cnt = 5;
 
+	/*
+	 * The landing pad of a call of bpf_throw() reads the stack slots that hold what the frame
+	 * releases, so every slot of the frame is live at the call.
+	 */
+	if (bpf_is_throw_kfunc(insn))
+		return mark_stack_read_all(env, instance, instance->depth, insn_idx, true);
+
 	if (bpf_pseudo_call(insn)) {
 		/*
 		 * analyze_subprog() handles static callees. For global callees,
@@ -2821,6 +2825,13 @@ static void compute_insn_live_regs(struct bpf_verifier_env *env,
 			 */
 			if (bpf_is_sync_callback_calling_insn(insn) && bpf_is_unwind_goto(insn + 1))
 				use |= r0;
+			/*
+			 * The landing pad of bpf_throw() may take a pointer from R0 or R6-R9, so
+			 * they are live at the call. R2-R5 stay dead: live, they would count as
+			 * arguments of every function that can reach a throw from its first insn.
+			 */
+			if (bpf_is_throw_kfunc(insn))
+				use |= r0 | mask_widen(GENMASK(BPF_REG_9, BPF_REG_6));
 			break;
 		default:
 			def = 0;
-- 
2.53.1-Meta

