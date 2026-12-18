Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=95.215.58.109
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797628747;
	b=EKvkbOWEcBkMfuHqufns0lxO/yDaE067aVS7L8rP6bnK8iQmbJIVofrIxORwcpcx0fWS
	 k9U837tZb/pNm1qsg5ubZUQs4O1B6y+pLmjcn0V6PKIKXnGgFo2IF8iJpEPxC6+xZkn/6
	 2XEKdUclMu7akGYqg+aIUALVr6isgVBdXu0ykFtBH9Xsk1M8exPynalDIHRtT19+BfpUo
	 E1BZy2+1JaoFYLvoCDljYW40aeU0SKVIotXf9/d6CMHcQebQ/UsCxgBTrEgoYhhKoYtbw
	 6gbGQDIHlPBu9+auZVMIyzKQrxLKSkF06cxqRtrPN7tkSwcGkGJqT1vD2ck8R+1HyNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797628747;
	h=DMARC-Filter:X-Envelope-To:DKIM-Signature:X-Envelope-To:Received:
	 X-Mizu-Trace-ID:X-Migadu-Flow:From:To:Cc:Subject:Date:Message-ID:
	 X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=tvHoxPTQmZ6c/fyp1ouYX6EmlxYeJb3v3cFDqiesZ3k=;
	b=s1FEltr7ghj7ezYWz91ipGavtD5oGA7vd+hL3QnvDU30H5iYB+qiVpqq/FmM0TxRBShg
	 ybAOuU07DEVr9cziFk012NZ1f6S1CIAgxBrWIjttMto/um1rhhCrb22WKHNaEL1JWguqt
	 /zhJYog4uROOqSIMuxnGOwWYFzW5l3rOeKOzRwUHtO13SJ4U7MFvXXQsn9JU6XbZQ4bBi
	 zPQAFv1o7jfuI4xog2RtO6dSWpCKSSvoQcxy57jRA6l3A35p5Tv01TPiGONyKw+GusMNf
	 BWSYtJ6t5TuTAGUIgc/1tQZyPd68CZFIZoRlAAQGIKpbr2sXH2n020k9PlH0Te+zUwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=linux.dev;
	spf=pass smtp.mailfrom=linux.dev;
	dkim=pass header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qkg4zP1J;
	arc=none smtp.remote-ip=95.215.58.109
Received: from mta1.migadu.com (out-109.mta1.migadu.com [95.215.58.109])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D61C8606A331
	for <bpf@vger.kernel.org>; Fri, 18 Dec 2026 21:19:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D61C8606A331
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=linux.dev
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=linux.dev
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=linux.dev header.i=@linux.dev header.a=rsa-sha256 header.s=key1 header.b=qkg4zP1J
X-Envelope-To: bpf@vger.kernel.org
DKIM-Signature: a=rsa-sha256; bh=7TZMMmuPogDxTHkrgFfYd+XmxnDpT4ARBJYW7DZ4Ijg=;
 c=simple/simple; d=linux.dev;
 h=from:to:subject:date:message-id:mime-version:content-type; s=key1;
 t=1797628743; v=1; x=1798233543;
 b=qkg4zP1JIxKEWs+gPhApR1ALimRTN2gMPdXB9mjuQDukxWtnIWX+Mm0qtSsDYxbZ/+vrQhBB
 jBFNudV+J3zYxHqLstE/1vGmtzjif6Vz/Ve3sotmBG7uBd7uJTDzjaWkmuyt3avWpk7EdnBLTbF
 H11WIHc8zJ73w04jNlVGf57o=
X-Envelope-To: bpf@vger.kernel.org
Received: by smtp.migadu.com with ESMTPS id 4f67bedf59af785f;
	Fri, 18 Dec 2026 21:19:03 +0000
X-Mizu-Trace-ID: 4f67bedf59af785f
X-Migadu-Flow: FLOW_OUT
From: "JP Kobryn (CrowdStrike)" <jp.kobryn@linux.dev>
To: peterz@infradead.org,
	mingo@redhat.com,
	oleg@redhat.com,
	mhiramat@kernel.org,
	tglx@kernel.org,
	bp@alien8.de,
	dave.hansen@linux.intel.com,
	x86@kernel.org
Cc: hpa@zytor.com,
	jolsa@kernel.org,
	ast@kernel.org,
	alexei.starovoitov@gmail.com,
	andrii@kernel.org,
	gourry@gourry.net,
	ljs@kernel.org,
	martin.kelly@crowdstrike.com,
	andrey.grodzovsky@crowdstrike.com,
	linux-open-source@crowdstrike.com,
	linux-trace-kernel@vger.kernel.org,
	linux-kernel@vger.kernel.org,
	bpf@vger.kernel.org
Subject: [PATCH 2/2] uprobes/x86: Don't WARN if an optimized probe can't be written
Date: Fri, 18 Dec 2026 13:18:31 -0800
Message-ID: <20261218211831.137350-3-jp.kobryn@linux.dev>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <20261218211831.137350-1-jp.kobryn@linux.dev>
References: <20261218211831.137350-1-jp.kobryn@linux.dev>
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

__arch_uprobe_optimize() and set_orig_insn() do WARN_ON_ONCE() when
uprobe_write() fails, and user space can make it fail:
- -EINTR from get_user_pages_remote() when current is being killed.
- -ENOMEM when COW can't be broken, since memcg is at its limit.
- -EINVAL from __update_ref_ctr() when the process cleared the semaphore
  of SDT probe.

Kill the processes that call probed nop10. It warns in 8 of 8 runs:

  WARNING: arch/x86/kernel/uprobes.c:1186 at arch_uprobe_optimize+0x291/0x3a0
   uprobe_notify_resume+0x1c3/0x4c0
   exit_to_user_mode_loop+0x63/0x4e0
   exc_int3+0x1f3/0x250

set_orig_insn() can fail for the same reasons when the probe is removed.

Treat the breakpoint removal as best effort. arch_uprobe_optimize() marks
uprobe as not optimizable and byte 0 stays a breakpoint. set_orig_insn()
returns the error. Drop both WARNs.

This depends on the previous patch. Without it WARN was the only sign of
the bytes that set_orig_insn() cannot restore. Hence no Fixes tag.

Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Acked-by: Jiri Olsa <jolsa@kernel.org>
[ jp: replaced the fork() case with removal case in changelog ]
Signed-off-by: JP Kobryn (CrowdStrike) <jp.kobryn@linux.dev>
---
 arch/x86/kernel/uprobes.c | 9 +++------
 1 file changed, 3 insertions(+), 6 deletions(-)

diff --git a/arch/x86/kernel/uprobes.c b/arch/x86/kernel/uprobes.c
index b219e48734e5..5946e49b87c0 100644
--- a/arch/x86/kernel/uprobes.c
+++ b/arch/x86/kernel/uprobes.c
@@ -1170,11 +1170,8 @@ int set_orig_insn(struct arch_uprobe *auprobe, struct vm_area_struct *vma,
 		int ret = is_optimized(vma->vm_mm, vaddr);
 		if (ret < 0)
 			return ret;
-		if (ret) {
-			ret = swbp_unoptimize(auprobe, vma, vaddr);
-			WARN_ON_ONCE(ret);
-			return ret;
-		}
+		if (ret)
+			return swbp_unoptimize(auprobe, vma, vaddr);
 	}
 	return uprobe_write_opcode(auprobe, vma, vaddr, *(uprobe_opcode_t *)&auprobe->insn,
 				   false /* is_register */);
@@ -1197,7 +1194,7 @@ static int __arch_uprobe_optimize(struct arch_uprobe *auprobe, struct mm_struct
 	if (IS_ERR(tramp))
 		return PTR_ERR(tramp);
 	ret = swbp_optimize(auprobe, vma, vaddr, tramp->vm_start);
-	if (WARN_ON_ONCE(ret) && new_mapping)
+	if (ret && new_mapping)
 		WARN_ON_ONCE(do_munmap(mm, tramp->vm_start, PAGE_SIZE, NULL));
 	return ret;
 }
-- 
2.56.1

