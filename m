Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.231.74
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796100232;
	b=e/N5HOD1m2tGb7qdaE5O1u1nMjRgRIXimyVOq+CnH2oM5ri4deMpWjOBxeE4bXXn/36n
	 ZYaKeaLgK+z//UlucfifPGwXmlTmHlkFRQ1B9n+GQ2g4sjIvdXk8Q/Yazkx81pm7FYOC8
	 VVsxEZU3L9u4SHfQAJgCFcsI2/uBesUrs6eb9VlW3q2aizszmj6doVTfQW/xCxIm12UYu
	 VWaZ3E757CxegMwP8XNCKz+5bHHt38jrNXWBA5d5wNlLAMOwox7oGJ/20tBbZ3kTb2i/a
	 CPyYhY+R2WnQoKiLTZeBtvUSF+Ty5dg2nRvStG25AoeIVZneYt1OYwWIlsGdCQzEGvg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796100232;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 X-Developer-Signature:X-Developer-Key:Content-Transfer-Encoding;
	bh=LA2cPqB2XjRXTGfVMHy+VPtgREBa+cbpDzViWUOFeoI=;
	b=0ZVKVhqQLSLniPjc50jGKQakqmqVP3Uo37FQAIigpPNbwGULDC0xOkgN5iWJKCkJo+d6
	 t87VE8aR61YADOhxqcDfyDCOWES1kp8feRsLDjwdfc4SJxuu0PZeF3wSmj3la/lvt+PVc
	 oTmErxw5BZpBzY0AcjkcwVWo47DM/WBUpQzWYX70xJ+/O9pWQheNgwEnJh41lJpf6rl31
	 +MoS+Ur/Hvxzs0v//E7IVkhf4LvVl1FkRvlccsrlN+Ftg2tfhTl7xiOU04BBC8zF9cIde
	 JUeVFeNt3qlHDFUNnwnrrSEiHFWBgOwsp13DAOsHK9ruYbFT8rxgAC+HdIASpwLtOdA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ml7U6oLE;
	arc=none smtp.remote-ip=74.125.231.74
Received: from mail-oa2-f10.google.com (mail-oa2-f10.google.com [74.125.231.74])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 33F31606A329
	for <bpf@vger.kernel.org>; Tue,  1 Dec 2026 04:43:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 33F31606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ml7U6oLE
Received: by mail-oa2-f10.google.com with SMTP id 586e51a60fabf-4b592eda75aso3100579fac.0
        for <bpf@vger.kernel.org>; Mon, 30 Nov 2026 20:43:52 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796100231; x=1796705031; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=LA2cPqB2XjRXTGfVMHy+VPtgREBa+cbpDzViWUOFeoI=;
        b=Ml7U6oLEkCBIRszd3LY3xcx9tj3dxYHE2CVnFSMkrD3YC59PCIXqzlZ3HMrFIL6CCL
         RxsVW5TGWA1atuibTKIVyNOZiSRMIMQU9Ckf7tq+tiB7qjs0R6fVmpx5TtyoNOYoL4p0
         zCEbv4k57/ruMkJS1bP88/5jtWwojauq8YK2Fcw0ZvDYuggK/VCQ/jtnwnLbATeI7g6o
         Cu3OQndQMbb0FGi5oru6S6177pjLmvVipRZMPNmDLCSa+Ir6cxA1wF/lqs6FEYln0O/5
         K5MkPo343etXF8uX9NDbngKYozSRcufuWRYRDpx9E6Yfpfiy4Q/V+jiWhre38WSK+umA
         WjWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796100231; x=1796705031;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=LA2cPqB2XjRXTGfVMHy+VPtgREBa+cbpDzViWUOFeoI=;
        b=UHkt7v1rMYXpRlXc81W2xSDPeGd8yNTm0PsbVE3BPUwgdUFmsp+N5zUBHpRab2gLVe
         r7mku4ZnzbhmIaU6Ao9xKl06Ktx2Fh+nUKoZjyR7CglqcYOPhP530ghsydlIE3x1Mtal
         YVApnLF2VpPFXcufrVOgMHDoktEsdvqJUC3fmIjz+1VhvC3HfWQlRMexwzUxvh3aZLMB
         RZxEzUsuE+RyDGb0zN2VQe2w5laDdtIvhUvT+Ny1qBwZ4455N1OXp5W7pjumx0msPbdd
         DBfZrM7fgn28lyUYzXK0gLgK+HNPNw7fbdDIniOgmCQPq/AeWY18yB+Vr2ae7yO0S24o
         uNyQ==
X-Gm-Message-State: APuU4Z8uvG3M3v7WiYGK3aKEMal9i++HACpE5zwQ5OlbDhVSICrwn5Tt
	KTrRfF4gDZTp9Xzef9oNysktwbw/aXc3U6Gvmclrw1QkQIffHBgALBcQD50zKOOGvbM=
X-Gm-Gg: AZFdTZeOVEVUA+C360bn0GUWkQNW9g17330gUH2VKW67mMBkDD/kHElYUxp96lh4TPv
	GZwpsoJzZmP1BWN9DHp1dmENwGPuTdwwa0xgPvX2CUg6aUK4Zkrtghf0NBV0BQJMzKwDhMbeAta
	Bt1oeLoB0m30J3IaCDJvk87TkHHSDj+f/D5wg/OdCq1+IYkckO0R+DtTDxeul4KH1jpH6PsfRK6
	cUaS2N8z9kvBhOlsQlMoKQESOFOeCDhUY1YB3NFyrzzMZb3302/fQfoUbroS9Ca2kxGFcVsj2N6
	JthAutm67hfK2u26hmQHYu5ySZzdAMShLrPZZFTQkxKirypTM54DVc/qv3vCMYk9Jr1GO8io5+A
	YLYQd7PKpw2id+iZTwCN+1MwzENNBgAYPDZ8zrXWAKCz7qxFtBzTBeuHNdd7z+ftxF8WJ7Vn53Q
	jCGMfpJh+kN9CpmMF+kNqfb/tkxfjMGdxvHgMGvSQBqk5Zr403swzD+g1miFeEJn8oD38TeSpuM
	Qn992RQaCrhfKpeM+DJgmGhmnYw1aq27XBk/OiZfmPsJWCbfDM7rJf8C5daK3/knn7GiPyqE223
	doA/OXhGXZNpwNbd7VfrZX6owqY2duzlWMC1s8WWdP7aIjkN+HgcF2CjDYCNV7JMV1K236xgepq
	Qm2LxzTVJn9w51wibwpuT9DTyuMorD+i7+5Q=
X-Received: by 2002:a05:6870:c26e:b0:47b:7709:5568 with SMTP id 586e51a60fabf-4bc8259a824mr33562432fac.10.1796100231234;
        Mon, 30 Nov 2026 20:43:51 -0800 (PST)
Received: from localhost ([2a03:2880:10ff:c::])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4bc5fc97bb2sm30451795fac.9.2026.11.30.20.43.48
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 30 Nov 2026 20:43:49 -0800 (PST)
From: Kumar Kartikeya Dwivedi <memxor@gmail.com>
To: bpf@vger.kernel.org
Cc: Tejun Heo <tj@kernel.org>,
	Alexei Starovoitov <ast@kernel.org>,
	Andrii Nakryiko <andrii@kernel.org>,
	Daniel Borkmann <daniel@iogearbox.net>,
	Eduard Zingerman <eddyz87@gmail.com>,
	Emil Tsalapatis <emil@etsalapatis.com>,
	Ihor Solodrai <ihor.solodrai@linux.dev>,
	kkd@meta.com,
	kernel-team@meta.com
Subject: [PATCH bpf-next v1 73/73] sched_ext: Treat a cancelled program as a scheduler error
Date: Tue,  1 Dec 2026 05:39:40 +0100
Message-ID: <48315625f3762d677648ac0786736eec034c54c2.1796099738.git.memxor@gmail.com>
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
X-Developer-Signature: v=1; a=openpgp-sha256; l=3903; h=from:subject:message-id; bh=6gQ+PxzhB3IuVRhRMbQfBi8Jb1r+/mmc5SlO6uG52Zk=; b=owGbwMvMwCXmrmtenRyi38x4Wi2JIZvPb4kwv6Zt6MqXvY/ldK9UR6SecF6oZ3bAL/umjbboqZMW v3Z3lLIwiHExyIopspT838dkfKLyd6DtMm6YOaxMIEMYuDgFYCLzDzD8U7nEqv7k5LyybV932CzeUn f2wGX2r27NYsu1z90/OE0h6hsjw7anP75N3Gu+rWn6ZyUP11MbbwjO0tHdcOpORvqL+d3WQTwA
X-Developer-Key: i=memxor@gmail.com; a=openpgp; fpr=B34BD741DE8494B76E2F717880EF20021D46C59B
Content-Transfer-Encoding: 8bit

The kernel can now cancel a BPF program. It ends the program early at a
loop that runs out of time, at a fault in arena or at bpf_throw(). The
program returns a default value, which is 0 for a program of a scheduler,
and does not finish its work.

Currently sched_ext keeps calling a scheduler whose program was cancelled,
until the watchdog finds a task that has not run:

  void BPF_STRUCT_OPS(cs_enqueue, struct task_struct *p, u64 flags)
  {
          nr_enqueued++;          <- in arena, the page is gone
          scx_bpf_dsq_insert(p, SCX_DSQ_GLOBAL, slice, flags);
  }

ops.enqueue() is cancelled at the fault, and the task gets into no queue.
A cancelled ops.select_cpu() returns 0, which is a CPU, and a cancelled
ops.init_task() returns 0, which is success.

The BPF core calls ->cancelled() of struct bpf_struct_ops when a program of
the struct_ops was cancelled. Implement it for sched_ext_ops and
sched_ext_ops_cid. It finds the scheduler of the program with
scx_prog_sched() and calls scx_error() for it, so the error goes exactly
where scx_bpf_error() of that program would go. The first cancelled
program disables the scheduler, with a runtime error:

  program <name> (ops.<member>, id <id>) was unwound, see its stderr stream

The stderr stream of the program says why the kernel cancelled it.

->cancelled() runs in the context of the cancelled program. scx_error() is
safe there: it takes no lock and can be called under the rq lock, in a
timer callback and in NMI.

Two things stay as they are:

- The callbacks of the scheduler are still called until the disable path
  has finished, as after scx_bpf_error() today.
- A cancelled program for which scx_prog_sched() finds no scheduler is not
  reported.

Cc: Tejun Heo <tj@kernel.org>
Co-developed-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Alexei Starovoitov <ast@kernel.org>
Signed-off-by: Kumar Kartikeya Dwivedi <memxor@gmail.com>
---
 kernel/sched/ext/ext.c | 21 +++++++++++++++++++++
 1 file changed, 21 insertions(+)

diff --git a/kernel/sched/ext/ext.c b/kernel/sched/ext/ext.c
index efa1d01d03af..3a5928e1a500 100644
--- a/kernel/sched/ext/ext.c
+++ b/kernel/sched/ext/ext.c
@@ -9435,6 +9435,25 @@ static int bpf_scx_validate(void *kdata)
 	return 0;
 }
 
+/*
+ * @prog, an op of a scheduler or an async callback of one, was unwound.
+ * The op returns 0 without having computed it, which would be taken for a
+ * CPU or for success, so this is as fatal to the scheduler as scx_bpf_error().
+ * The rq lock of the op's caller may be held here. scx_error() only
+ * claims the exit and leaves the disabling to irq_work and the helper kthread.
+ */
+static void bpf_scx_cancelled(const struct bpf_prog *prog)
+{
+	struct scx_sched *sch;
+
+	guard(rcu)();
+
+	sch = scx_prog_sched(prog->aux);
+	if (sch)
+		scx_error(sch, "program %s (ops.%s, id %u) was unwound, see its stderr stream",
+			  prog->aux->name, prog->aux->attach_func_name, prog->aux->id);
+}
+
 static s32 sched_ext_ops__select_cpu(struct task_struct *p, s32 prev_cpu, u64 wake_flags) { return -EINVAL; }
 static void sched_ext_ops__enqueue(struct task_struct *p, u64 enq_flags) {}
 static void sched_ext_ops__dequeue(struct task_struct *p, u64 enq_flags) {}
@@ -9528,6 +9547,7 @@ static struct bpf_struct_ops bpf_sched_ext_ops = {
 	.init = bpf_scx_init,
 	.update = bpf_scx_update,
 	.validate = bpf_scx_validate,
+	.cancelled = bpf_scx_cancelled,
 	.name = "sched_ext_ops",
 	.owner = THIS_MODULE,
 	.cfi_stubs = &__bpf_ops_sched_ext_ops
@@ -9605,6 +9625,7 @@ static struct bpf_struct_ops bpf_sched_ext_ops_cid = {
 	.init = bpf_scx_init,
 	.update = bpf_scx_update,
 	.validate = bpf_scx_validate,
+	.cancelled = bpf_scx_cancelled,
 	.name = "sched_ext_ops_cid",
 	.owner = THIS_MODULE,
 	.cfi_stubs = &__bpf_ops_sched_ext_ops_cid
-- 
2.53.1-Meta

